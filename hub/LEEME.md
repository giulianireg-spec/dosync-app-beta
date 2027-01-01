# Hub DoSync

**[English](README.md)** · Español

Un hub es un equipo que queda en tu casa (un teléfono Android que ya no usas, una Raspberry Pi,
una computadora vieja) y maneja tus aparatos aunque el teléfono no esté. Es **opcional**: sin hub, el teléfono hace de hub,
como siempre.

Con un hub:
- tus aparatos siguen respondiendo cuando sales de casa con el teléfono;
- el hub corre **el mismo motor que la app**: las mismas marcas, el mismo catálogo y los mismos
  códigos infrarrojos, así que todo lo que funciona en la app funciona en el hub;
- se actualiza solo, siempre desde este repositorio y solo con versiones firmadas por DoSync.

El hub no está en Google Play: se instala desde aquí. La app (de Play o de este repositorio) se
vincula con él desde **Ajustes → Hub DoSync**.

Hay dos formas de tener un hub; elige la que te quede más cómoda:

| | Un teléfono viejo | Una Raspberry Pi o una computadora |
|---|---|---|
| Qué necesitas | un Android 8 o más nuevo y su cargador | un equipo con Linux siempre encendido |
| Cómo se instala | bajas la app DoSync y tocas un botón | un comando en la terminal |
| Bluetooth e infrarrojo | los del teléfono, si los tiene | con un Broadlink por WiFi |
| Guía | [Un teléfono viejo como hub](#un-teléfono-viejo-como-hub) | [Qué necesitas](#qué-necesitas) y siguientes |

---

## Un teléfono viejo como hub

¿Te quedó un teléfono en un cajón cuando compraste uno nuevo? Dale una segunda vida: déjalo en
casa, enchufado y en el WiFi, y será tu hub DoSync. Cuando salgas, tu teléfono de siempre le
habla a ese teléfono viejo y él maneja los aparatos de tu casa.

**Por qué conviene:**
- **No compras nada.** Usas un teléfono que ya tienes.
- **Se instala como cualquier app.** Sin terminal ni comandos: bajas DoSync y tocas un botón.
- **Trae más hardware que una Raspberry.** Ya tiene WiFi y Bluetooth, y muchos (por ejemplo,
  bastantes Xiaomi) traen emisor infrarrojo para aires y teles. Todo eso lo usa el hub.
- **Tiene su propia batería.** Si se corta la luz, sigue funcionando un buen rato (mientras el
  router también tenga energía).
- **Es el mismo hub.** Corre el mismo motor que la app, se vincula igual que el de Raspberry y
  responde fuera de casa por el mismo relevo cifrado.

**Qué necesitas:**
- Un teléfono **Android 8 o más nuevo** (más o menos, de 2017 en adelante). Puede tener la
  pantalla rajada o la batería gastada: va a estar siempre enchufado.
- Su **cargador**, en un enchufe cerca del router o donde el WiFi llegue bien.
- El **WiFi de tu casa**, el mismo de tus aparatos.
- No hace falta chip ni línea. Desde Google Play hace falta una cuenta de Google; con el APK de
  este repositorio, ni eso.

> Recomendado: si el teléfono tiene cosas tuyas, restablécelo de fábrica antes de empezar y úsalo
> solo como hub.

### 1. Instalar DoSync en el teléfono viejo

Elige una de las dos formas (el modo hub está en las dos, desde la versión 0.3.1):

- **Desde Google Play** (se actualiza sola): en el teléfono viejo, con una cuenta de Google, sigue
  los tres pasos de [Descargar](../LEEME.md#descargar) e instala DoSync.
- **Desde este repositorio** (sin cuenta de Google):
  1. En el teléfono viejo, conectado al WiFi de tu casa, abre el navegador y entra a
     **https://github.com/giulianireg-spec/dosync-app-beta/releases/latest**.
  2. Toca **DoSync-…apk** para bajarlo.
  3. Ábrelo. Android va a pedir permiso para instalar apps de esta fuente: toca **Configuración**,
     activa **Permitir de esta fuente** y vuelve. Toca **Instalar**.

> Tu teléfono de siempre puede tener cualquiera de las dos versiones: se vinculan igual.

### 2. Prenderle el modo hub

1. Abre DoSync en el teléfono viejo y ve a **Ajustes → Este teléfono como hub**.
2. Toca **Usar como hub** y confirma.
3. Si Android pregunta si DoSync puede **mostrar notificaciones**, toca **Permitir**. La
   notificación fija "Hub DoSync activo" es la que mantiene al hub funcionando.
   Si después pregunta por **dispositivos cercanos** (Bluetooth), toca **Permitir** también: lo
   usa para los aparatos Bluetooth que le pases.
4. La app abre los ajustes de **batería**: busca DoSync y déjalo **Sin restricciones** (o "No
   optimizar"). Si no, Android puede dormir al hub para ahorrar batería y dejaría de responder.
5. Según la marca del teléfono, hay un permiso más. La app te dice cuál, pero son estos:

| Marca | Qué activar |
|---|---|
| Xiaomi, Redmi, POCO | Ajustes → Apps → DoSync → **Autoinicio** activado, y Ahorro de batería → **Sin restricciones** |
| Samsung | Ajustes → Batería → Límites de uso en segundo plano → **Apps que nunca se suspenden** → agregar DoSync |
| Huawei, Honor | Ajustes → Batería → Inicio de aplicaciones → DoSync → **Gestionar manualmente**, con todo activado |
| OPPO, realme, OnePlus | Ajustes → Batería → DoSync → **Permitir actividad en segundo plano** |
| vivo | Ajustes → Batería → Consumo en segundo plano → DoSync → **Permitir** |
| Motorola, Lenovo | Ajustes → Batería → Uso de batería de apps → DoSync → **Sin restricciones** |

En la tarjeta **Este teléfono como hub** vas a ver:
- "En la red de la casa: atiende en 192.168.…": el hub ya responde en tu WiFi.
- "Fuera de casa: conectado al relevo cifrado": ya responde también desde afuera.
- Un **código QR** y un código de 16 letras para vincular tu teléfono de siempre.

### 3. Vincular tu teléfono de siempre

Con tu teléfono de siempre **en el WiFi de tu casa**:

1. Abre su **cámara** y apunta al QR que muestra el teléfono viejo. Toca el enlace: se abre DoSync
   y pregunta si quieres vincular el hub. Toca **Vincular**.
2. Si la cámara no abre la app: en DoSync ve a **Ajustes → Hub DoSync → Vincular un hub** y
   escribe el código que aparece debajo del QR.

Antes de mostrar el código, el teléfono viejo te pregunta si el que vas a vincular es de un **dueño** o
de un **miembro** (desde la 0.6.9):
- **Dueño**: elige qué aparatos maneja el hub y a quién atiende, le pasa rutinas y puede abrir
  cerraduras y portones. El tuyo, normalmente.
- **Miembro**: usa los aparatos. Para abrir una cerradura o un portón, o desarmar la alarma, necesita
  tu permiso, que le das en el teléfono viejo o en el tuyo.

Puedes cambiarlo cuando quieras con **Hacer dueño** o **Hacer miembro**, debajo de cada teléfono.

Al vincular a un miembro eliges **qué puede manejar** (toda la casa o solo algunos cuartos) y **hasta
cuándo** (siempre, un día, una semana o un mes). Lo de los demás cuartos no le aparece, y al vencer el
plazo el hub lo desvincula solo. Para cambiarlo: **Qué maneja**, en la fila de ese teléfono. (Desde la
0.9.0.)

El código vale **una sola vez y por 10 minutos**. Para vincular otro teléfono (el de tu pareja,
por ejemplo) o si se venció, toca **Vincular otro teléfono** en el teléfono viejo.

### 4. Pasarle tus aparatos

En tu teléfono de siempre, ve a **Ajustes → Hub DoSync → Elegir qué aparatos maneja el hub**,
marca los aparatos (o todos) y toca **Guardar**. Viajan cifrados, junto con lo que el hub necesita
para manejarlos. Esto es para los que ya tenías: lo que agregues desde entonces pasa solo al hub (desde
la 0.9.0). **Solo los aparatos que le pasas se pueden manejar desde afuera.** Más detalles en
[Pasarle tus aparatos al hub](#3-pasarle-tus-aparatos-al-hub).

Si también agregaste aparatos en DoSync **en el teléfono viejo**, compártelos desde ahí: en
**Ajustes → Hub DoSync → Este teléfono como hub**, toca **Compartir aparatos de este teléfono**,
márcalos y toca **Guardar**. Los teléfonos vinculados los reciben al instante; desmarca uno para dejar
de compartirlo. (Desde la 0.6.7.)

### 5. Dejarlo en su lugar

- **Enchúfalo** y déjalo donde el WiFi llegue bien. Si tiene la opción de **cargar solo hasta el
  80 %** (Samsung: "Proteger batería"; Xiaomi, Pixel y otros la tienen con nombres parecidos),
  actívala: estar siempre al 100 % gasta la batería.
- **Apaga la pantalla y olvídate.** No hace falta dejar DoSync abierto ni la pantalla encendida:
  el hub sigue respondiendo con la pantalla apagada, la app cerrada y el teléfono en reposo,
  mientras se vea la notificación "Hub DoSync activo".
- **Si se reinicia o se corta la luz**, el hub vuelve solo al encender el teléfono, con los
  teléfonos vinculados y los aparatos. Un detalle: si el teléfono tiene **PIN, patrón o
  contraseña**, Android no deja arrancar ninguna app hasta que lo desbloqueas la primera vez
  después de encenderlo. Como el teléfono viejo queda en casa, lo más cómodo es ponerle bloqueo de
  pantalla **Ninguno** o **Deslizar** (Ajustes → Seguridad → Bloqueo de pantalla). Si prefieres
  dejarle un PIN, desbloquéalo una vez cada vez que se reinicie.
- Para que no moleste, puedes bajarle el volumen o ponerlo en "No molestar".

### Fuera de casa

Listo: cuando salgas, abre DoSync en tu teléfono de siempre y maneja tus aparatos como siempre.
La app le habla al teléfono viejo a través del **relevo cifrado de DoSync**: no puede leer los
mensajes y no hay que abrir puertos en el router. En **Ajustes → Hub DoSync** vas a ver "Fuera de
casa: conectado por el relevo cifrado".

### Actualizaciones

El catálogo de marcas y los códigos infrarrojos se actualizan solos. La app, según de dónde la
instalaste: **desde Google Play** se actualiza sola, como cualquier app (deja activadas las
actualizaciones automáticas); **desde este repositorio**, el teléfono viejo muestra un aviso y
Android pide un toque para instalarla, así que conviene mirarlo de vez en cuando.

### Dejar de usarlo como hub

En el teléfono viejo: **Ajustes → Este teléfono como hub → Dejar de usar como hub**.
- **Apagar** lo detiene y guarda los teléfonos vinculados y los aparatos, por si lo vuelves a
  prender.
- **Apagar y borrar todo** borra las claves de los teléfonos vinculados y los aparatos.

En tu teléfono de siempre, **Ajustes → Hub DoSync → Desvincular** devuelve los aparatos al teléfono.

### Problemas comunes con un teléfono viejo

- **"Fuera de casa: sin conexión con el relevo"**: el teléfono viejo no tiene internet. Revisa
  que esté en el WiFi y que el WiFi tenga internet.
- **Funciona un rato y después deja de responder**: Android lo está durmiendo. Revisa el paso 2
  (batería **Sin restricciones** y el permiso de tu marca) y que la notificación "Hub DoSync
  activo" siga ahí.
- **Se reinició y no responde**: si tiene PIN, patrón o contraseña, desbloquéalo una vez (ver el
  paso 5).
- **No aparece "Este teléfono como hub" en Ajustes**: esa versión de DoSync es anterior a la 0.3.1.
  Actualízala (desde Google Play o con el APK de este repositorio).

---

# Hub en una Raspberry Pi o una computadora

## Qué necesitas

- **Un equipo que quede siempre encendido en tu casa**, con Linux:
  - una **Raspberry Pi 3, 4 o 5** con **Raspberry Pi OS de 64 bits**; o
  - cualquier computadora o mini PC con Debian, Ubuntu u otro Linux con systemd.
- Que esté **en la misma red WiFi** que tus aparatos (por cable o WiFi).
- Internet durante la instalación (para bajar el hub) y después para actualizarse.

No hace falta que tenga Bluetooth, infrarrojo ni nada especial. Ver
[Hardware del hub](#hardware-del-hub).

## 1. Instalar el hub

En el equipo que va a hacer de hub, abre una terminal (o conéctate por SSH) y pega:

```bash
curl -fsSL https://raw.githubusercontent.com/giulianireg-spec/dosync-app-beta/main/hub/install.sh | sudo sh
```

El instalador hace todo solo, en un par de minutos:
1. crea un usuario propio para el servicio, instala su Node.js en `/opt/dosync-hub` (de root) y deja el hub en `/var/lib/dosync-hub/app` (de ese usuario, el único que lo ejecuta: un hub comprometido no llega a root). Si lo corres sobre una instalación de antes, la muda ahí;
2. instala la versión de Node.js que usa el hub, solo para él (no toca la del sistema);
3. baja la última versión del hub de este repositorio y **comprueba su firma**: si la firma no es
   de DoSync, no la instala;
4. crea el servicio `dosync-hub`, que arranca solo cada vez que se enciende el equipo.

Al terminar muestra un **código QR** y un código de 16 letras para vincular el teléfono.

> ¿Ya lo tenías instalado? Correr el mismo comando lo repara o lo pone al día, sin perder los
> teléfonos vinculados ni los aparatos.

## 2. Vincular el teléfono

Con el teléfono **conectado al WiFi de tu casa**:

1. Abre la **cámara** del teléfono y apunta al QR que mostró el instalador. Toca el enlace: se
   abre DoSync y pregunta si quieres vincular el hub. Toca **Vincular**.
2. Si la cámara no abre la app: en DoSync ve a **Ajustes → Hub DoSync → Vincular un hub** y
   escribe el código que aparece debajo del QR (por ejemplo `7K4M-Q9XP-2HDR-8WTF`). La app busca
   el hub en tu red y se vincula.

El código vale **una sola vez y por 10 minutos**. Para vincular otro teléfono, o si se venció,
pide uno nuevo en el equipo del hub:

```bash
sudo dosync-hub vincular
```

Por seguridad, el código solo se ve en la terminal del hub: ni la página `http://localhost:47300`
ni el registro del hub lo muestran.

En **Ajustes → Hub DoSync** vas a ver "Conectado", la versión del hub y cuántos aparatos maneja.

## 3. Pasarle tus aparatos al hub

El hub maneja **los aparatos que le transfieres** desde el teléfono y, desde la 0.9.0, los que agregas
después de vincularlo, que pasan solos. Lo que ya tenías antes no se mueve hasta que lo eliges, y
puedes devolverle cualquiera al teléfono desde la misma lista. Quedan siempre en el teléfono los que
usan su Bluetooth o su infrarrojo, y los que el hub no alcanza por la red.

En **Ajustes → Hub DoSync → Elegir qué aparatos maneja el hub**, marca los aparatos (o todos) y
toca **Guardar**. Viajan por el canal cifrado junto con lo que el hub necesita para manejarlos: las
cuentas de las marcas, las huellas de los certificados y los adaptadores propios. La app los sigue
mostrando como siempre, con la nota "Lo maneja el hub DoSync", y sus órdenes y escenas van a través
del hub. Las rutinas por horario, o de "cuando otro aparato cambia", con todos sus aparatos en el hub,
**las corre el hub solo**, aunque el teléfono esté apagado (las de "al llegar / al irme" siguen en el
teléfono, que es el que sabe dónde estás).

En una Raspberry Pi o una computadora, el primer teléfono que vinculas es el **dueño** del hub; los que
siguen, **miembros**. En un teléfono viejo, lo eliges al vincular cada uno. Los miembros usan los
aparatos, pero solo un dueño elige qué maneja el hub, le pasa rutinas y desvincula a otros teléfonos.
En **Ajustes → Hub DoSync** ves los teléfonos vinculados, puedes hacer dueño a otro y ver quién hizo qué.

Cada teléfono vinculado ve todos los aparatos del hub, también los que le pasó otro teléfono, y los
maneja a través del hub (desde la 0.6.6). En ese teléfono puedes renombrar uno o cambiarlo de cuarto
sin cambiarlo para los demás.

Para devolver un aparato al teléfono, desmárcalo y guarda. Si desvinculas el hub, todos vuelven al
teléfono.

> Las teles Android TV, los Fire TV (ADB) y Bosch Smart Home se emparejan con una clave que el
> teléfono guarda en su chip seguro y que nunca sale de él; por eso esos aparatos quedan en el
> teléfono.

### Aparatos Matter

El hub también es un **controlador Matter** por WiFi (Matter por Thread todavía no). En **Ajustes →
Hub DoSync**, el dueño toca **Agregar un aparato Matter** y escribe el código de 11 dígitos del aparato
(o el que está debajo de su QR). El hub lo suma a su propia red Matter y aparece en la app como
cualquier otro aparato. Los aparatos Matter quedan en el hub: no se devuelven al teléfono, y se
quitan si desvinculas el hub.

### Aparatos Zigbee

Con un **dongle Zigbee USB** enchufado al hub (Sonoff ZBDongle-E o ZBDongle-P, Home Assistant
SkyConnect o Connect ZBT-1, ConBee II o III, y los demás que reconoce Zigbee2MQTT), el hub es el
coordinador de su propia red Zigbee, sin Home Assistant ni otra app. Reconoce miles de modelos (el
mismo catálogo que Zigbee2MQTT), también los Zigbee de Tuya.

1. En **Ajustes → Hub DoSync**, el dueño toca **Usar el dongle Zigbee**. El hub arma una red nueva en
   el dongle: **si el dongle ya tenía una** (de Home Assistant, por ejemplo), **se borra** y sus
   aparatos hay que volver a sumarlos.
2. Después, **Sumar aparatos Zigbee** abre la red 2 minutos: pon el aparato en modo de emparejamiento
   (casi siempre, mantener apretado su botón unos segundos, o prenderlo y apagarlo tres veces).

Los aparatos Zigbee quedan en el hub, como los Matter. Los sensores (puerta, movimiento, agua) avisan
al instante y disparan las rutinas sin esperar. Las claves de la red Zigbee se generan en el hub y
no salen de él.

Un coordinador por red (SLZB-06 o un dongle compartido con ser2net) se usa con
`DOSYNC_ZIGBEE=tcp://IP:PUERTO` y `DOSYNC_ZIGBEE_ADAPTER=zstack` (o `ember`, según su chip) en el
servicio. `DOSYNC_ZIGBEE=off` apaga Zigbee.

### Aparatos Z-Wave

Con un **stick Z-Wave USB** enchufado al hub (Zooz ZST10 o ZST39, Aeotec Z-Stick, Home Assistant
Connect ZWA-2 y los demás que maneja zwave-js), el hub es el controlador de su propia red Z-Wave, sin
Home Assistant ni otra app: llaves, dimmers, enchufes, persianas, cerraduras, portones, termostatos y
sensores. El stick y los aparatos tienen que ser de la misma región (la frecuencia cambia entre
América y Europa).

1. En **Ajustes → Hub DoSync**, el dueño toca **Usar el stick Z-Wave**. A diferencia de Zigbee, la red
   vive en el stick y no se borra nada: si el stick ya tenía aparatos (de otro programa), aparecen
   solos. Los que se habían sumado con seguridad necesitan las claves de ese programa: si alguno no
   responde, sácalo de la red (paso 3) y vuelve a sumarlo.
2. Después, **Sumar aparatos Z-Wave** abre la red 2 minutos: pon el aparato en modo de emparejamiento
   (casi siempre, apretar su botón una vez o tres veces seguidas). Si el aparato trae seguridad S2,
   la app pide su PIN: los 5 primeros números del código de su etiqueta.
3. Si no aparece ninguno, suele ser porque el aparato todavía está en otra red Z-Wave: toca **Sacarlo
   de su red anterior** y aprieta su botón como para emparejarlo. Después, súmalo de nuevo.

Los aparatos Z-Wave quedan en el hub, como los Zigbee. Las claves de la red se generan una vez en el
hub (en su carpeta de datos, solo para su usuario) y no salen de él. Si sacas de DoSync un aparato
que ya no contesta, sale también de la red; si contesta, queda en la red hasta que lo saques con su
botón.

Si el hub no reconoce el stick por su nombre (algunos solo dicen "CP2102N"), indícalo con
`DOSYNC_ZWAVE=/dev/serial/by-id/...` en el servicio; uno por red, con `DOSYNC_ZWAVE=tcp://IP:PUERTO`.
`DOSYNC_ZWAVE=off` apaga Z-Wave.

## 4. Fuera de casa

Fuera de tu WiFi, la app le habla al hub a través del **relevo cifrado de DoSync**. El hub abre
una conexión de salida hacia el relevo y tu teléfono también; el relevo solo pasa los mensajes y
**no puede leerlos**, porque van cifrados de punta a punta con la clave que acordaron el teléfono y
el hub al vincularse. No hace falta abrir puertos en el router ni configurar nada.

### Avisos estando afuera

Una rutina con **"Avisarme con un sonido"** (por ejemplo "si el freezer pasa de −10°" o "si la cámara
deja de responder") la corre el hub. El hub guarda el aviso y **todos los teléfonos vinculados** lo
recogen, **aunque estén fuera de casa**, por el mismo relevo cifrado: los de Alarma o Sirena en un
minuto, más o menos; los demás, en unos dos. Los avisos se pueden repetir cada 5, 15, 30 o 60 minutos
mientras siga pasando, y quedan en Historial → Avisos.

Desde la 0.9.0 llegan también a un teléfono sin rutinas propias, con la app cerrada, y cada uno elige
cuáles no recibir: abre el aviso (desde la notificación o desde Historial) y toca **"No avisarme más
de esto en este teléfono"**. La rutina sigue corriendo y a los demás les sigue llegando. Se vuelve a
prender en **Ajustes → Hub DoSync**. En el teléfono que creó la rutina, se maneja en Rutinas.

En **Ajustes → Hub DoSync** también puedes prender **"Avisarme si se pierde contacto con la casa"**:
si tu teléfono no puede llegar al hub (un corte de luz o de internet en casa), te avisa a los 5, 15 o
30 minutos, y te dice cuando vuelve el contacto.

Cuando un aparato deja de responder, el aviso dice por qué si el hub puede saberlo: solo ese aparato,
todo un ambiente, el WiFi, internet o la luz. Y si el hub estuvo apagado más de 10 minutos, al volver
te cuenta de qué hora a qué hora.

### Cámaras: mirar la foto antes de avisar

Una rutina puede pedir **"solo si la cámara ve una persona, un animal o un vehículo"**. Cuando la
cámara detecta movimiento, el hub le pide una foto y la mira:

- con su **detector de personas**, que corre en el mismo hub, sin internet. Viene con el hub: la
  primera vez que arranca lo baja solo de este repositorio (unos 18 MB, firmados) y, si no hay
  internet, vuelve a probar cada hora;
- o con **IA**: el dueño prende **"Que el hub mire las fotos de las cámaras con IA"** y le pasa la IA
  de su teléfono, guardada cifrada en el hub. Tiene un tope de fotos por día (100, 300 o 1000).

Con los dos, el detector mira primero: si está seguro de lo que buscabas, avisa sin preguntarle a la
IA; si no lo ve o duda, decide la IA. Lo que ya estaba igual en las fotos de antes (un buzón, una
maceta que parece una persona) no cuenta. El tope del día es solo de la IA: el detector sigue mirando. Si
la foto sale negra o pareja (una cámara tapada o girada), o no se puede saber qué hay, el aviso lo
dice. El hub guarda solo las fotos de lo que avisa, de lo que no pudo saber y de lo que vio fuera de
la zona: 7 días y como mucho 300, en la carpeta de datos. La foto se ve en la notificación del teléfono, y
al tocarla se abre con lo que dijo la IA: la última palabra es de quien la mira. También está en
**Historial → Avisos** y, la de una rutina que no avisó, en **Quién hizo qué** del hub.

Con **"Solo en una zona de la foto"**, se toca cada esquina de la parte que importa sobre una foto de la
cámara (la vereda, el portón, el patio) y la rutina avisa solo si los pies de la persona (o las ruedas
del vehículo) quedan adentro. Lo decide el detector, sin gastar en la IA. Si duda o no ve a nadie, le
pregunta a la IA con la zona dibujada; si la cámara giró desde que se marcó, le manda dos fotos: la de
la zona y la de ahora. Con una cámara que sigue sola lo que se mueve pasa seguido: si le apagas el
seguimiento, la zona funciona mejor y gasta menos. Si no puede saber dónde está (sin IA, o llegó al
tope), avisa igual.

El hub escucha los avisos de las cámaras con rutinas todo el tiempo (ONVIF, con espera larga), así que
la foto sale apenas empieza el movimiento. Si sale movida (de noche, una cámara que gira sola para
seguir lo que se mueve), espera un segundo y saca otra, hasta dos veces, y mira la más nítida. Si una cámara deja de mandar sus avisos por más de 10
minutos (sin usuario, ONVIF apagado, contraseña cambiada, reloj corrido), te avisa: sus rutinas no van
a saltar hasta que vuelva.

### Miembros y acciones delicadas

Los miembros usan los aparatos, pero no cambian qué maneja el hub. Para destrabar una cerradura, abrir un portón o desarmar la alarma, un miembro necesita
permiso del dueño: en **Ajustes → Hub DoSync**, el dueño prende **"Puede abrir cerraduras, portones y
desarmar la alarma"** para ese teléfono. Solo el dueño ve quién hizo qué.

### Qué cuartos maneja cada miembro

Al vincular a un miembro, el dueño elige **Toda la casa** o **Estos cuartos**, y marca cuáles: alguien
de la familia con su cuarto y el living, un invitado con el cuarto de huéspedes. Si eliges cuartos,
también eliges **hasta cuándo**: siempre, un día, una semana o un mes. A esa hora el hub lo desvincula
solo. Se cambia después con **Qué maneja**, debajo de cada teléfono.

El hub no le muestra al miembro lo de los demás cuartos ni le deja manejarlo, tampoco desde fuera de
casa. Si le cambias el nombre a un cuarto, sigue siendo suyo. Recibe los avisos de sus cuartos y los de
la casa entera (se cortó la luz o internet, el hub estuvo apagado). Las claves de los aparatos quedan en
el hub: por eso, a alguien que solo maneja algunos cuartos vincúlalo al hub, sin mandarle una
invitación, que lleva las claves de todo.

### Cuánto gasta la casa

Si tienes al menos un aparato que mide consumo (un enchufe con medición, el medidor de la casa, los
paneles solares), en Casa aparece lo que se está gastando ahora: "860 W ahora". Al tocarlo se abre
**Energía**: cuánto llevas hoy contra ayer a la misma hora, los últimos 7 días y qué gastó más. Tocando
un aparato, ves lo que gastó en cada hora de hoy.

El hub lee los vatios cada minuto y anota lo gastado por hora, aunque el teléfono esté apagado. Guarda
los últimos 35 días en el propio hub. Un miembro que maneja algunos cuartos ve solo el consumo de los
suyos. Sin hub, la app muestra solo lo de ahora.

---

## Actualizaciones

El hub busca versiones nuevas cada 6 horas, **solo en este repositorio** (versiones `hub-vX.Y.Z`).
Antes de instalar una comprueba que esté firmada por DoSync. Si una versión nueva no arranca bien,
vuelve sola a la anterior.

Para ver la versión: `sudo dosync-hub version`.

## Hardware del hub

El hub tiene **todas las funciones de la app**, tenga o no el hardware. Si le falta algo, la
función sigue disponible y te dice qué sumar, como pasa en un teléfono sin emisor infrarrojo:

| Función | Con hardware propio | Si el equipo no lo tiene |
|---|---|---|
| WiFi / red de la casa | siempre | — |
| Infrarrojo (aires, teles) | un LED infrarrojo en los pines de la Raspberry (LIRC) | un **Broadlink** RM4 por WiFi |
| Radiofrecuencia 433/315 MHz | — | un **Broadlink RM4 Pro** por WiFi |
| Bluetooth | el Bluetooth del equipo | un aparato con puente WiFi |
| Zigbee | un dongle Zigbee USB enchufado al hub (ver [Aparatos Zigbee](#aparatos-zigbee)) | el puente de la marca, o Zigbee2MQTT |
| Z-Wave | todavía no | el puente de la marca |
| Sensores en los pines | GPIO de la Raspberry | — |

## Comandos útiles

| Comando | Qué hace |
|---|---|
| `sudo dosync-hub vincular` | muestra un QR nuevo para vincular un teléfono |
| `sudo dosync-hub teléfonos` | lista los teléfonos vinculados y cuáles son dueños |
| `sudo dosync-hub dueño 2` | hace dueño al teléfono número 2 (si perdiste el teléfono dueño) |
| `sudo dosync-hub volver` | lista las copias que el hub guarda solo (antes de cada cambio, una por día) |
| `sudo dosync-hub volver 2` | vuelve a la copia número 2 (antes guarda cómo está ahora) |
| `sudo dosync-hub estado` | dice si el hub está funcionando y qué versión tiene |
| `sudo dosync-hub mcp` | atiende a un agente de IA por MCP (ver abajo) |
| `sudo dosync-hub version` | la versión instalada |
| `sudo systemctl restart dosync-hub` | reinicia el hub |
| `journalctl -u dosync-hub -n 50` | las últimas líneas del registro del hub |

## Usarlo desde un agente de IA (MCP)

Un agente de IA que entiende MCP (Claude Desktop, por ejemplo) puede ver los aparatos del hub,
leer cómo están, manejarlos y correr las escenas de sus rutinas. Lo delicado (destrabar, desarmar,
abrir el portón) no lo hace: queda esperando y lo confirmas en la app, como lo que deja una rutina.

No abre ningún puerto nuevo: el agente usa el comando `sudo dosync-hub mcp` del equipo del hub.
Desde otra computadora, por SSH (con una clave SSH, sin contraseña). En Claude Desktop, en
**Configuración → Desarrollador → Editar configuración**:

```json
{
  "mcpServers": {
    "dosync-hub": { "command": "ssh", "args": ["pi@192.168.1.50", "sudo", "dosync-hub", "mcp"] }
  }
}
```

Cambia `pi@192.168.1.50` por el usuario y la dirección de tu hub. En el historial de la app, lo que
hizo el agente aparece como "Agente (MCP)".

Si `sudo` te pide la contraseña por SSH (en Ubuntu pasa; en Raspberry Pi OS, no), el agente no puede
escribirla. Permite solo ese comando sin contraseña, en el hub:

```sh
echo "$(whoami) ALL=(root) NOPASSWD: /usr/local/bin/dosync-hub mcp" | sudo tee /etc/sudoers.d/dosync-hub-mcp
sudo chmod 440 /etc/sudoers.d/dosync-hub-mcp && sudo visudo -cf /etc/sudoers.d/dosync-hub-mcp
```

## Seguridad

- Solo un teléfono que se vinculó con un código de un solo uso, leído en el propio hub, puede
  hablarle. Cada teléfono tiene su propia clave, guardada en el almacenamiento seguro del teléfono.
- Todo viaja cifrado (Noise NNpsk0: X25519, ChaCha20-Poly1305, SHA-256), en casa y por el relevo.
- El hub solo se conecta a aparatos de la red local, y a internet solo para las nubes de las
  marcas que transferiste, para buscar actualizaciones en este repositorio, para bajar el detector
  de personas una vez y, si le pasaste una IA para las cámaras, para mandarle esas fotos.
- Los datos del hub quedan en `/var/lib/dosync-hub`, que solo puede leer el usuario del servicio.
- Desvincular un teléfono (en **Ajustes → Hub DoSync → Desvincular**) borra su clave del hub.

## Desinstalar

```bash
sudo systemctl disable --now dosync-hub
sudo rm -rf /opt/dosync-hub /var/lib/dosync-hub /etc/systemd/system/dosync-hub.service /usr/local/bin/dosync-hub
sudo userdel dosync-hub
```

## Problemas comunes

- **"No encontré ningún hub DoSync en esta red"**: el teléfono tiene que estar en el mismo WiFi que
  el hub. Comprueba que el hub funciona con `sudo dosync-hub estado`.
- **"El hub no está esperando una vinculación"**: el código venció o ya se usó. Pide uno nuevo con
  `sudo dosync-hub vincular`.
- **El instalador dice que el equipo es de 32 bits**: instala Raspberry Pi OS de 64 bits (Raspberry
  Pi Imager → Raspberry Pi OS (64-bit)).
- **El hub no arranca, o lo instalaste desde el 15 de diciembre de 2026 y antes de la versión 0.4.0**:
  vuelve a correr el instalador (el mismo comando de arriba). Las versiones 0.2.2 a 0.3.2 se caían al arrancar y no llegaban a
  actualizarse solas. Tus datos quedan como estaban. Si el instalador dice que el hub no arrancó, lo
  deja apagado: mira qué pasó con `journalctl -u dosync-hub -n 50`.

¿Otro problema? Abre un [issue](https://github.com/giulianireg-spec/dosync-app-beta/issues) o
escribe a rgiuliani@dosync.dev.
