#!/bin/sh
# Instalador del hub DoSync — https://github.com/giulianireg-spec/dosync-app-beta/tree/main/hub
#
#   curl -fsSL https://raw.githubusercontent.com/giulianireg-spec/dosync-app-beta/main/hub/install.sh | sudo sh
#
# Para Raspberry Pi OS, Debian, Ubuntu y cualquier Linux con systemd (64 bits, ARM o Intel/AMD).
# Instala su propio Node.js en /opt/dosync-hub (sin tocar el del sistema), el hub en
# /var/lib/dosync-hub/app, crea el servicio "dosync-hub", lo arranca y muestra el QR para vincular
# el celular. Volver a correrlo actualiza o repara la instalación sin perder lo vinculado.
#
# Quién es dueño de qué: /opt/dosync-hub (Node.js) es de root, porque root lo ejecuta (este
# instalador, "sudo dosync-hub …"). El hub se actualiza solo, así que sus versiones son del usuario
# dosync-hub, y solo ese usuario las ejecuta: un hub comprometido no puede llegar a root.
# Por lo mismo, root no escribe nunca dentro de /var/lib/dosync-hub (podría seguir un enlace que dejó
# un hub comprometido, hacia /etc): lo que va ahí lo copia el usuario del hub.
set -eu

REPO="giulianireg-spec/dosync-app-beta"
ROOT=/opt/dosync-hub
DATA=/var/lib/dosync-hub
APP=$DATA/app
NODE_VERSION=24.22.2
PUBKEY=86117a02ba966a63ef7934d4d29367d53782fd6a0eafbe8cb98bc049d8b5e5ee

cd /   # el usuario del hub no puede entrar a la carpeta de quien corre sudo (Node falla sin ella)
say() { printf '\n\033[1m%s\033[0m\n' "$*"; }
fail() { printf '\n\033[31mNo se pudo instalar: %s\033[0m\n' "$*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || fail "corre el instalador con sudo."
[ "$(uname -s)" = Linux ] || fail "el hub funciona en Linux (Raspberry Pi OS, Debian, Ubuntu…)."
command -v systemctl >/dev/null || fail "este sistema no tiene systemd."
case "$(uname -m)" in
  aarch64|arm64) ARCH=arm64 ;;
  x86_64|amd64) ARCH=x64 ;;
  armv7l) fail "este equipo es de 32 bits. En una Raspberry Pi 3, 4 o 5, instala Raspberry Pi OS de 64 bits." ;;
  *) fail "procesador no soportado ($(uname -m))." ;;
esac
for c in curl tar openssl; do command -v $c >/dev/null || { apt-get update -qq && apt-get install -y -qq curl tar xz-utils openssl >/dev/null; break; }; done

say "1/4  Preparando la carpeta del hub"
id dosync-hub >/dev/null 2>&1 || useradd --system --home "$DATA" --shell /usr/sbin/nologin dosync-hub
for g in gpio bluetooth dialout video; do getent group $g >/dev/null && usermod -aG $g dosync-hub || true; done
mkdir -p "$ROOT" "$DATA"
[ -L "$DATA" ] && fail "$DATA es un enlace; bórralo y vuelve a correr el instalador."
chown dosync-hub:dosync-hub "$DATA"; chmod 700 "$DATA"
# Lo de adentro de la carpeta del hub, como el usuario del hub (nunca como root). setsid: sin la
# terminal de root (TIOCSTI), aunque acá solo corran cp, ln y mkdir.
as_hub() { setsid -w runuser -u dosync-hub -- "$@"; }
# Un enlace donde va la carpeta del hub o sus versiones (lo pudo dejar un hub comprometido): se borra
# el enlace (no lo que apunta) y se vuelve a crear la carpeta. Así correr el instalador repara.
as_hub sh -c 'for p in "$1" "$1/versions"; do [ -L "$p" ] && rm -f "$p"; done; mkdir -p "$1/versions"' _ "$APP"
# Instalaciones de antes: las versiones estaban en /opt/dosync-hub, del usuario del hub (y root
# ejecutaba Node desde ahí). Se mudan a la carpeta del hub y /opt/dosync-hub vuelve a ser de root.
# La copia la hace el usuario del hub (sin seguir enlaces): son sus archivos y van a su carpeta.
if [ -d "$ROOT/versions" ]; then
  # Primero, que el hub viejo deje de poder tocar /opt/dosync-hub: sigue corriendo y la carpeta es
  # suya. Si no, entre borrar su Node.js y devolverle la carpeta a root, un hub comprometido ponía
  # otro "node" ahí y root lo ejecutaba unas líneas más abajo (al mirar su versión).
  systemctl stop dosync-hub 2>/dev/null || true
  pkill -KILL -u dosync-hub 2>/dev/null || true
  chown root:root "$ROOT"; chmod 755 "$ROOT"
  as_hub cp -a --no-dereference "$ROOT/versions/." "$APP/versions/" 2>/dev/null || true
  for l in current previous; do
    if [ -L "$ROOT/$l" ]; then v=$(basename "$(readlink "$ROOT/$l")"); case "$v" in *[!0-9.]*|'') continue ;; esac; as_hub sh -c '[ -d "$1/versions/$2" ] && ln -sfn "$1/versions/$2" "$1/$3"' _ "$APP" "$v" "$l" || true; fi
  done
  for f in pending failed; do [ -f "$ROOT/$f" ] && [ ! -L "$ROOT/$f" ] && as_hub cp --no-dereference "$ROOT/$f" "$APP/$f" 2>/dev/null || true; done
  rm -rf "$ROOT/versions" "$ROOT/current" "$ROOT/previous" "$ROOT/pending" "$ROOT/failed" "$ROOT"/.*.tmp
  # El usuario del hub podía cambiar lo que había en /opt/dosync-hub: el Node.js de ahí no se
  # ejecuta (ni para ver su versión). Se baja de nuevo y se verifica.
  rm -rf "$ROOT/node" "$ROOT/node.new"
fi
chown -R root:root "$ROOT"; chmod 755 "$ROOT"

say "2/4  Instalando Node.js $NODE_VERSION (solo para el hub)"
if [ ! -x "$ROOT/node/bin/node" ] || [ "$("$ROOT/node/bin/node" --version)" != "v$NODE_VERSION" ]; then
  TMP=$(mktemp -d)
  F="node-v$NODE_VERSION-linux-$ARCH.tar.xz"
  curl -fsSL "https://nodejs.org/dist/v$NODE_VERSION/$F" -o "$TMP/$F"
  curl -fsSL "https://nodejs.org/dist/v$NODE_VERSION/SHASUMS256.txt" -o "$TMP/SUMS"
  (cd "$TMP" && grep " $F\$" SUMS | sha256sum -c - >/dev/null) || fail "la descarga de Node.js no coincide con su suma de control."
  rm -rf "$ROOT/node.new" && mkdir -p "$ROOT/node.new"
  # Sin conservar el dueño del archivo (uid 1001 en el tar de Node.js): si en el equipo hay un usuario
  # con ese número, podría cambiar el Node.js que ejecuta root.
  tar -xJf "$TMP/$F" -C "$ROOT/node.new" --strip-components=1 --no-same-owner
  chown -R root:root "$ROOT/node.new"
  rm -rf "$ROOT/node" && mv "$ROOT/node.new" "$ROOT/node"
  rm -rf "$TMP"
fi
chown -R root:root "$ROOT/node"
NODE="$ROOT/node/bin/node"

say "3/4  Descargando el hub DoSync (versión firmada del repositorio)"
TMP=$(mktemp -d)
if [ -n "${DOSYNC_HUB_FILE:-}" ]; then           # para probar una versión local: archivo + .sig al lado
  cp "$DOSYNC_HUB_FILE" "$TMP/dosync-hub.js"; cp "$DOSYNC_HUB_FILE.sig" "$TMP/dosync-hub.js.sig"
  # Todavía sin verificar: la versión la dice el usuario del hub, no root.
  chmod 755 "$TMP"; chmod 644 "$TMP/dosync-hub.js"
  VERSION=$(as_hub "$NODE" "$TMP/dosync-hub.js" version)
  case "$VERSION" in *[!0-9.]*|'') fail "el archivo no dice su versión." ;; esac
else
  # La última versión la dice hub/latest.json del repositorio (sin el límite de la API de GitHub).
  VERSION=$(curl -fsSL "https://raw.githubusercontent.com/$REPO/main/hub/latest.json" | sed -n 's/.*"version" *: *"\([0-9]*\.[0-9]*\.[0-9]*\)".*/\1/p')
  [ -n "$VERSION" ] || fail "no encontré ninguna versión del hub publicada."
  TAG="hub-v$VERSION"
  curl -fsSL "https://github.com/$REPO/releases/download/$TAG/dosync-hub.js" -o "$TMP/dosync-hub.js"
  curl -fsSL "https://github.com/$REPO/releases/download/$TAG/dosync-hub.js.sig" -o "$TMP/dosync-hub.js.sig"
fi
# La firma Ed25519 cubre "dosync-hub <versión>\n" + el archivo. Sin firma válida no se instala.
"$NODE" -e '
const fs=require("fs"),c=require("crypto");
const [v,f,s,k]=process.argv.slice(1);
const key=c.createPublicKey({key:Buffer.concat([Buffer.from("302a300506032b6570032100","hex"),Buffer.from(k,"hex")]),format:"der",type:"spki"});
const msg=Buffer.concat([Buffer.from("dosync-hub "+v+"\n"),fs.readFileSync(f)]);
process.exit(c.verify(null,msg,key,Buffer.from(fs.readFileSync(s,"utf8").trim(),"hex"))?0:1);
' "$VERSION" "$TMP/dosync-hub.js" "$TMP/dosync-hub.js.sig" "$PUBKEY" || fail "la descarga no tiene la firma de DoSync."
# La copia la escribe el usuario del hub (root solo le pasa el contenido): sus versiones y "current"
# son suyos, y solo él los ejecuta.
as_hub mkdir -p "$APP/versions/$VERSION"
as_hub sh -c 'rm -f "$1.tmp" && cat > "$1.tmp" && mv -f "$1.tmp" "$1"' _ "$APP/versions/$VERSION/dosync-hub.js" < "$TMP/dosync-hub.js"
rm -rf "$TMP"
as_hub ln -sfn "$APP/versions/$VERSION" "$APP/current"
as_hub rm -f "$APP/pending"

# El comando: siempre como el usuario del hub (aunque se lo llame con sudo), nunca como root.
cat > /usr/local/bin/dosync-hub <<SH
#!/bin/sh
cd / 2>/dev/null || true   # el usuario del hub no puede entrar a la carpeta de quien llama
if [ "\$(id -u)" -eq 0 ]; then
  # setsid: el hub corre sin la terminal de root. Con ella, un hub comprometido podía escribir
  # órdenes en esa terminal (TIOCSTI) y root las ejecutaba al terminar.
  exec setsid -w runuser -u dosync-hub -- env DOSYNC_HUB_DATA=$DATA DOSYNC_HUB_ROOT=$APP "$NODE" "$APP/current/dosync-hub.js" "\$@"
fi
[ "\$(id -un)" = dosync-hub ] || { echo "Usa: sudo dosync-hub \$*" >&2; exit 1; }
exec env DOSYNC_HUB_DATA=$DATA DOSYNC_HUB_ROOT=$APP "$NODE" "$APP/current/dosync-hub.js" "\$@"
SH
chmod 755 /usr/local/bin/dosync-hub

say "4/4  Creando el servicio"
cat > /etc/systemd/system/dosync-hub.service <<UNIT
[Unit]
Description=Hub DoSync
After=network-online.target
Wants=network-online.target

[Service]
User=dosync-hub
Environment=DOSYNC_HUB_DATA=$DATA
Environment=DOSYNC_HUB_ROOT=$APP
ExecStart=$NODE $APP/current/dosync-hub.js
Restart=always
RestartSec=3
# Puede usar la red de la casa (incluido el broadcast para encontrar aparatos), nada más. Sin CAP_NET_RAW:
# el hub no usa sockets crudos (auditoría del 27/12, SEG-6).
AmbientCapabilities=CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ProtectSystem=full
ProtectHome=true
PrivateTmp=true
ReadWritePaths=$DATA

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable dosync-hub >/dev/null 2>&1
systemctl restart dosync-hub

# Si no arranca, se apaga: antes quedaba prendido y cayéndose una y otra vez (auditoría del 27/12, SIS-2).
i=0; until dosync-hub estado >/dev/null 2>&1; do
  i=$((i+1))
  if [ $i -gt 30 ]; then
    systemctl disable --now dosync-hub >/dev/null 2>&1 || true
    fail "el hub no arrancó y lo dejé apagado. Revisa: journalctl -u dosync-hub -n 50 (y vuelve a correr este instalador)"
  fi
  sleep 1
done

say "Listo: el hub DoSync $VERSION está funcionando y se va a actualizar solo."
dosync-hub vincular
