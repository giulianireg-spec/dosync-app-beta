<a id="english"></a>

# DoSync App

**English** · [Español](#espanol)

> The app works in real homes. Some brands are tested with the real device and
> others only against simulators: [here's which is which](https://github.com/giulianireg-spec/dosync-adapters/blob/main/COBERTURA.md).
> **Your feedback helps a lot**: what worked, what didn't, and what you'd like it to do.

DoSync is a free Android app that runs your home in your own words: *"turn off all
the lights"*, *"set the bedroom AC to 24"*, *"put the latest video from that channel
on the TV"*. **Your phone is the hub**: no extra device to buy, no account of ours.

**New here? [Quick start](docs/QUICKSTART.md)**: from installing it to your first scene, in five steps.

<p>
<img src="capturas/01-inicio.png" width="200" alt="Home: type or say a command">
<img src="capturas/04-dispositivos.png" width="200" alt="Devices found on the Wi-Fi">
<img src="capturas/03-controles.png" width="200" alt="Controls for a device">
<img src="capturas/02-rutinas.png" width="200" alt="Routines">
<img src="capturas/05-noche.png" width="200" alt="Night mode">
</p>

## Download

**[Get it on Google Play](https://play.google.com/store/apps/details?id=dev.dosync.app&referrer=utm_source%3Dgithub%26utm_medium%3Dweb%26utm_campaign%3Dreadme)** — free, Android 8.0 or newer, and it updates itself.

Or, without Google Play: download `DoSync-x.y.z.apk` from the [latest version ↓](../../releases/latest)
and open it on your phone. The app tells you when a new version is out.

The two are signed differently and don't update each other: to switch, make a backup in
Settings and uninstall the other one first.

## DoSync hub (optional)

If you want your home to keep responding when you leave with your phone, set up a **DoSync hub**:
- **on an Android phone you no longer use**: install DoSync on it (Google Play or the APK) and turn on
  **Settings → This phone as a hub**. It stays at home, plugged in and on Wi-Fi;
- **or on a Raspberry Pi or an old computer**, with one command.

Either way it runs the same engine as the app, and your everyday phone reaches it from outside
through an encrypted relay. On a Raspberry Pi or a computer, with a USB Zigbee or Z-Wave stick, it
also runs your Zigbee and Z-Wave devices, without Home Assistant. See [the hub guide](hub/README.md), step by step.

## What it does

- **Finds** what's on your Wi-Fi and Bluetooth and adds it with one tap.
- **Understands commands in 6 languages** (English, Spanish, Portuguese, French,
  German and Italian) on the phone, free, without AI.
- **With AI (optional)**, your own (Claude, Gemini or ChatGPT) or on-device Gemini
  Nano: searches the web, chains steps, schedules timers and rules, creates scenes.
- **Or free AI on your own computer**, with [Ollama](https://ollama.com) or LM Studio:
  no key, no cost, and your commands never leave your home. The app finds it on your
  Wi-Fi and picks the model (recommended: `qwen3`). In Ollama, turn on
  *Settings → Expose Ollama to the network*. While the computer is on, everything
  works except web search.
- **Several homes** (yours, the beach house) and **family invited** with a one-time, encrypted code.
- **Scenes and routines** that run with the app closed: at a time, at sunrise or sunset, when you
  arrive or leave, or when a device changes (a temperature range, a door left open). They can **alert
  you with their own sound**, and with a hub the alert reaches every linked phone, even away from home.
- **Camera alerts with the photo**: with a hub, a routine can check that there's a person, an animal or a vehicle,
  and only in the part of the picture you mark. Alarm and Siren alerts get louder until you attend to them.
- **Favorites** with what you use the most, and **how much energy** the home is using, if a device measures it.
- **The whole home or only some rooms** for each person linked to your hub, also for a limited time.
- **Infrared control** with the phone's IR blaster or a Broadlink, and **radio remotes** (433 or
  315 MHz) for gates and blinds with a Broadlink RM Pro or RM4 Pro.
- **Sensitive actions wait for your confirmation**: unlocking a door, opening a
  gate, turning on an oven.

Works with 80+ brands, and more keep coming: Philips Hue and WiZ, TP-Link, Shelly, Tuya, IKEA, Samsung,
LG, Android TV, Fire TV, Roku, Sonos, tado°, Nest, Netatmo, Bosch, Homematic, Miele,
Home Connect, Nuki, Somfy, Home Assistant and many more.

## Feedback

[Share your experience](../../issues/new?template=opinion.yml) ·
[Report a bug](../../issues/new?template=error.yml) ·
[Request a brand](../../issues/new?template=marca.yml) · rgiuliani@dosync.dev

## Privacy

Your data stays on your phone: DoSync has no servers that receive it.
[Privacy policy](https://giulianireg-spec.github.io/dosync-adapters/privacy/).

## Research paper

The protocol behind this app is described in a peer-reviewed paper:
**"DoSync: Governing AI-Agent Intents over Heterogeneous IoT Devices"**, Rodrigo Giuliani.
It was accepted for the IIWOT workshop at IEEE CCNC 2027; the author withdrew it before the
conference because he could not travel to present it, so it does not appear in the proceedings.
[Read the paper (PDF)](paper/DoSync-IIWOT2027.pdf). Preprint on Zenodo: [doi.org/10.5281/zenodo.25617779](https://doi.org/10.5281/zenodo.25617779).

## About this repository

This repository hosts the downloadable versions, release notes and feedback. The
app's source code is not public. DoSync App is built on the
[open DoSync protocol](https://dosync.dev).

Free to use under the [license](LICENSE). © 2026 Rodrigo Giuliani.
Third-party libraries and their licenses: [app](licenses/app.txt), [hub](licenses/hub.txt).

---

<a id="espanol"></a>

# DoSync App

**Español** · [English](#english)

> La app funciona en casas reales. Algunas marcas están probadas con el aparato
> real y otras solo con simuladores: [aquí está cuál es cuál](https://github.com/giulianireg-spec/dosync-adapters/blob/main/COBERTURA.md).
> **Tu opinión nos ayuda muchísimo**: lo que funcionó, lo que no y lo que te gustaría que haga.

DoSync es una app gratis para Android que maneja tu casa con tus propias
palabras: *"apaga todas las luces"*, *"pon el aire del cuarto en 24"*,
*"pon en la tele el último video de Luisito Comunica"*. **El teléfono es el hub**:
no hace falta comprar otro aparato ni crear una cuenta nuestra.

**¿Recién empiezas? [Inicio rápido](docs/INICIO-RAPIDO.md)**: de instalarla a tu primera escena, en cinco pasos.

## Descargar

**[Descárgala en Google Play](https://play.google.com/store/apps/details?id=dev.dosync.app&referrer=utm_source%3Dgithub%26utm_medium%3Dweb%26utm_campaign%3Dreadme)** — gratis, para Android 8.0 o más nuevo, y se actualiza sola.

O, sin Google Play: baja `DoSync-x.y.z.apk` de la [última versión ↓](../../releases/latest) y
ábrelo en tu teléfono. La app te avisa cuando hay una versión nueva.

Están firmadas distinto y no se actualizan una a la otra: para pasar de una a otra, haz un
respaldo en Ajustes y desinstala antes la anterior.

## Hub DoSync (opcional)

Si quieres que tu casa siga respondiendo cuando sales con el teléfono, arma un **hub DoSync**:
- **en un teléfono Android que ya no usas**: instálale DoSync (de Google Play o el APK) y prende
  **Ajustes → Este teléfono como hub**. Queda en casa, enchufado y en el WiFi;
- **o en una Raspberry Pi o una computadora vieja**, con un solo comando.

En los dos casos corre el mismo motor que la app, y tu teléfono de siempre lo alcanza desde afuera
por un relevo cifrado. En una Raspberry Pi o una computadora, con un adaptador USB Zigbee o Z-Wave,
también maneja tus aparatos Zigbee y Z-Wave, sin Home Assistant. Ver [la guía del hub](hub/LEEME.md), paso a paso.

## Qué hace

- **Encuentra sola** lo que hay en tu WiFi y por Bluetooth, y lo agrega con un toque.
- **Entiende órdenes en 6 idiomas** (español, inglés, portugués, francés, alemán e
  italiano) sin IA y gratis, directamente en el teléfono.
- **Con IA (opcional)**, la tuya (Claude, Gemini o ChatGPT) o Gemini Nano en el
  teléfono: busca en internet, encadena pasos, programa temporizadores y reglas
  ("si el cuarto pasa de 28°, prende el aire"), crea escenas.
- **O IA gratis en tu computadora**, con [Ollama](https://ollama.com) o LM Studio:
  sin clave ni pagos, y tus órdenes no salen de tu casa. La app la encuentra sola
  en el WiFi y elige el modelo (recomendado: `qwen3`). En Ollama activa
  *Settings → Expose Ollama to the network*. Mientras la computadora esté prendida,
  todo funciona salvo buscar en internet.
- **Varios hogares** (tu casa, la de la playa) y **la familia invitada** con un código de un solo uso, cifrado.
- **Escenas y rutinas** que funcionan con la app cerrada: a una hora, al amanecer o al
  atardecer, al llegar o irte de casa, o cuando un aparato cambia (un rango de temperatura, una
  puerta que quedó abierta). Pueden **avisarte con su propio sonido**, y con un hub el aviso le
  llega a todos los teléfonos vinculados, aunque estén fuera de casa.
- **Avisos de las cámaras con la foto**: con un hub, una rutina puede comprobar que haya una persona, un animal o
  un vehículo, y solo en la parte de la foto que marcas. Los de Alarma o Sirena suben de volumen hasta que los atiendes.
- **Favoritos** con lo que más usas, y **cuánta energía** consume la casa, si algún aparato la mide.
- **Toda la casa o solo algunos cuartos** para cada persona vinculada a tu hub, también por un tiempo.
- **Control infrarrojo** con el emisor del teléfono o un Broadlink: biblioteca de
  cientos de aires, teles y equipos. Y **controles de radio** (433 o 315 MHz) de portones
  y persianas, con un Broadlink RM Pro o RM4 Pro.
- **Lo delicado espera tu confirmación**: abrir una cerradura o un portón, prender
  un horno.

## Marcas

Funciona con más de 80 marcas, y sumamos más todo el tiempo. Algunas por tu WiFi, sin internet; otras con la
cuenta de la marca.

- **Luces y enchufes:** Philips Hue y WiZ, TP-Link Kasa y Tapo, Shelly, Sonoff,
  Tasmota, Yeelight, Govee, LIFX, Nanoleaf, Smart Life / Tuya (Positivo, Steren,
  Nexxt, Lidl…), Belkin Wemo, IKEA DIRIGERA, deCONZ.
- **Teles y audio:** Samsung, LG, Philips, Android TV / Google TV, Fire TV, Roku,
  Vizio, Chromecast, Sonos, Denon / Marantz, Yamaha, Onkyo.
- **Clima:** aires con control remoto, Gree, Daikin, tado°, Netatmo, Google Nest,
  Bosch Smart Home, Homematic, FRITZ!DECT.
- **Electrodomésticos:** Bosch / Siemens (Home Connect), Electrolux / AEG, Miele,
  LG ThinQ, Samsung SmartThings, robots Roomba y Xiaomi.
- **Puertas y persianas:** Nuki, Tedee, Somfy TaHoma, Hunter Douglas PowerView,
  Legrand / BTicino.
- **Zigbee y Z-Wave:** directo con el [hub DoSync](hub/) y un adaptador USB, sin Home Assistant. (Z-Wave,
  probado con un controlador simulado, todavía no con uno de verdad.)
- **Y todo lo que tengas en** Home Assistant, Zigbee2MQTT o SmartThings.

Lo que no tiene WiFi, Bluetooth ni control remoto no se puede manejar desde ningún
teléfono: la app te lo explica y te sugiere un enchufe inteligente.

## Opiniones y errores

- **[Contar cómo te fue](../../issues/new?template=opinion.yml)**: lo que te gustó, lo que no, ideas.
- **[Avisar de un error](../../issues/new?template=error.yml)**.
- **[Pedir una marca o un aparato](../../issues/new?template=marca.yml)**.
- O escribe a **rgiuliani@dosync.dev**.

Desde la app también puedes reportar una respuesta rara de la IA (Ajustes).

## Privacidad

Tus datos quedan en tu teléfono: DoSync no tiene servidores que los reciban.
[Política de privacidad](https://giulianireg-spec.github.io/dosync-adapters/privacidad/).

## Artículo de investigación

El protocolo en el que se basa esta app está descrito en un artículo revisado por pares:
**"DoSync: Governing AI-Agent Intents over Heterogeneous IoT Devices"**, Rodrigo Giuliani.
Fue aceptado en el workshop IIWOT de IEEE CCNC 2027; el autor lo retiró antes de la conferencia
porque no podía viajar a presentarlo, así que no figura en las actas.
[Leer el artículo (PDF, en inglés)](paper/DoSync-IIWOT2027.pdf). Preprint en Zenodo: [doi.org/10.5281/zenodo.25617779](https://doi.org/10.5281/zenodo.25617779).

## Sobre este repositorio

Acá se publican las versiones para descargar, las novedades y las opiniones. El
código de la app no es público. DoSync App usa el
[protocolo abierto DoSync](https://dosync.dev), y el catálogo de adaptadores es
público en [dosync-adapters](https://github.com/giulianireg-spec/dosync-adapters).

Uso gratis según la [licencia](LICENSE). © 2026 Rodrigo Giuliani.
Librerías de terceros y sus licencias: [app](licenses/app.txt), [hub](licenses/hub.txt).
