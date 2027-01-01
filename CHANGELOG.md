# Novedades · Changelog

## 0.9.0 · hub 0.5.0

- Los avisos de las cámaras traen la foto que se miró: se ve en la notificación, se abre al tocarla y queda en Historial. · Camera alerts bring the photo that was checked: it shows in the notification, opens with a tap and stays in History.
- "Solo en una zona de la foto": marcas sobre la foto la parte que te importa y avisa solo si alguien pisa ahí, no por quien pasa por la calle. Sirve con cualquier cámara. · "Only in a zone of the picture": you mark the part that matters on the camera's photo, and it alerts only if someone steps in it, not for people passing on the street. It works with any camera.
- Menos avisos falsos con un hub: si la foto sale movida saca otra, y lo que ya estaba ahí (un buzón, una maceta, un auto estacionado) no cuenta como alguien que llega. El detector de personas viene con el hub, sin instalar nada. · Fewer false alerts with a hub: a blurred photo is taken again, and something that was already there (a mailbox, a plant, a parked car) doesn't count as someone arriving. The person detector comes with the hub, with nothing to install.
- Los avisos con sonido Alarma o Sirena suben de volumen hasta que los atiendes, con Ver y Silenciar en la notificación. Al abrirlos puedes marcar una falsa alarma, llamar a emergencias o hacer sonar una sirena. · Alerts with the Alarm or Siren sound get louder until you attend to them, with View and Silence on the notification. Opening one lets you mark a false alarm, call emergency services or sound a siren.
- Sirena por el parlante de la cámara, por la red de tu casa, si la cámara lo permite. · A siren through the camera's speaker, over your home network, if the camera allows it.
- Favoritos en Casa: se arma solo con lo que más usas, y puedes fijar u ocultar lo que quieras. · Favorites on Home: it fills itself with what you use the most, and you can pin or hide anything.
- Energía: cuánto consume la casa ahora y, con un hub, hoy contra ayer, los últimos 7 días y qué gastó más. Aparece solo si algún aparato mide su consumo. · Energy: how much the home is using now and, with a hub, today against yesterday, the last 7 days and what used the most. It shows only if a device measures its usage.
- Con un hub, cada miembro puede manejar toda la casa o solo algunos cuartos, y el acceso de un invitado se termina solo. · With a hub, each member can control the whole home or only some rooms, and a guest's access ends on its own.
- Los avisos del hub llegan a todos los teléfonos vinculados, aunque estén dormidos, con la app cerrada y sin rutinas propias. Cada teléfono puede apagar los que no quiera, sin cambiar la rutina. · The hub's alerts reach every linked phone, even asleep, with the app closed and no routines of its own. Each phone can turn off the ones it doesn't want, without changing the routine.
- Lo que agregas cuando ya tienes un hub pasa al hub solo. · What you add once you have a hub goes to the hub by itself.
- Z-Wave en el hub DoSync con un adaptador USB, sin Home Assistant ni Z-Wave JS UI. Probado con un controlador simulado, todavía no con uno de verdad: si lo pruebas, cuéntame cómo te fue. · Z-Wave on the DoSync hub with a USB stick, without Home Assistant or Z-Wave JS UI. Tested with a simulated controller, not with a real stick yet: if you try it, tell me how it went.
- "Apaga las luces de la casa" alcanza a todas, en los seis idiomas, también si un cuarto se llama "Casa" o un aparato "Luces". · "Turn off the lights of the house" reaches all of them, in the six languages, also when a room is called "House" or a device "Lights".
- Ayuda y soporte en Ajustes: guías con buscador, cómo escribirme y las licencias de terceros. · Help and support in Settings: guides with a search box, how to write to me and the third-party licenses.

## hub 0.4.2

- Los aparatos WiZ, LIFX, Gree, Xiaomi y Broadlink (también sus controles infrarrojos), y las luces Govee por WiFi, ahora le responden a un hub en una computadora o una Raspberry Pi: les mandaba mensajes vacíos. Se actualiza solo; la app sigue siendo la 0.8.0 · WiZ, LIFX, Gree, Xiaomi and Broadlink devices (its infrared remotes too), and Govee lights over WiFi, now answer a hub on a computer or a Raspberry Pi: it was sending them empty messages. It updates itself; the app is still 0.8.0.

## hub 0.4.1

- El hub ya no incluye zigbee-on-host, una librería con licencia GPL-3.0. Todo funciona igual y se actualiza solo; la app sigue siendo la 0.8.0 · The hub no longer includes zigbee-on-host, a library under the GPL-3.0 license. Everything works the same and it updates itself; the app is still 0.8.0.

## 0.8.0 · hub 0.4.0

- Para más tarde, sin IA: "apaga las luces en 20 minutos", "prende el aire a las 7", "cancela el temporizador" · Later, without AI: "turn off the lights in 20 minutes", "turn on the AC at 7am", "cancel the timer".
- Decir algo en un parlante con Chromecast integrado, ahora o a una hora; lo que va entre comillas nunca se toma como una orden · Say something on a speaker with Chromecast built in, now or at a set time; what's inside the quotes is never taken as an order.
- Portones y persianas con control remoto de radio (433 o 315 MHz), con un Broadlink RM Pro o RM4 Pro · Gates and blinds with a radio remote (433 or 315 MHz), through a Broadlink RM Pro or RM4 Pro.
- Zigbee en el hub DoSync con un adaptador USB, sin Home Assistant ni Zigbee2MQTT · Zigbee on the DoSync hub with a USB dongle, without Home Assistant or Zigbee2MQTT.
- Copias automáticas en el teléfono y en el hub: "Volver a como estaba" · Automatic copies on the phone and on the hub: "Go back to how it was".
- "¿La pruebo ahora?" cuando la IA arma una rutina, y rutinas "Solo si no fue DoSync" · "Shall I try it now?" when the AI makes a routine, and "Only if it wasn't DoSync" routines.
- "Apaga la luz" sin decir dónde pregunta cuál; un número que no tiene ningún aparato ("light 2") ya no prende todas las luces · "Turn off the light" without saying where asks which one; a number no device has ("light 2") no longer turns on every light.
- Tuya se vuelve a encontrar si cambia de dirección y ya no pide la región; más aparatos andan bien (Tuya, Shelly, Hue, Zigbee, ESPHome) · Tuya is found again when it changes address and no longer asks for the region; more devices work right (Tuya, Shelly, Hue, Zigbee, ESPHome).
- Hub: un servidor MCP para agentes de IA, y vincular otro teléfono desde un teléfono dueño · Hub: an MCP server for AI agents, and linking another phone from an owner phone.
- Si instalaste el hub desde el 15 de diciembre, vuelve a correr el instalador: las versiones 0.2.2 a 0.3.2 se caían al arrancar · If you installed the hub on or after December 15, run the installer again: versions 0.2.2 to 0.3.2 crashed on start.

## 0.7.2 · hub 0.3.2

- Una orden nunca llega a lo que no nombraste: "Light 2" ya no apaga todas las luces y un lugar numerado sin nada ya no alcanza a otros; además, cada orden se compara con lo que dijiste antes de mover nada · An order never reaches what you didn't name: "Light 2" no longer turns off every light and an empty numbered room no longer reaches others; every order is also checked against what you said before anything moves.
- Lugares numerados en los seis idiomas y órdenes en alemán con varios lugares · Numbered rooms in all six languages, and German orders with several places.
- Las cámaras conservan sus avisos después de un corte de luz, y con WiFi flojo reintentan a los 2 minutos · Cameras keep their alerts after a power cut, and retry within 2 minutes on weak WiFi.
- "Cuando se corte internet" sin avisos falsos: primero pregunta a DNS públicos y espera dos fallas seguidas · "When the internet goes down" without false alerts: it asks public DNS first and waits for two failed checks in a row.
- Tus datos de acceso no viajan sin cifrar por internet (Home Assistant, MQTT, Homematic, Tedee, Nuki) · Your logins don't travel in the clear over the internet (Home Assistant, MQTT, Homematic, Tedee, Nuki).
- Primeros pasos más fáciles: qué hacer si la búsqueda no encuentra nada, ejemplos de rutinas y un enlace para avisar si un aparato no anda · Easier first steps: what to do when the search finds nothing, routine examples, and a link to tell us when a device isn't working.

## 0.7.1 · hub 0.3.1

- El teléfono como hub ahora reconoce personas: su detector siempre respondía "nada" · The phone as the hub now recognizes people: its detector always answered "nothing".
- Una cámara desenchufada se nota: "cuando deja de responder" avisa, también en el hub · An unplugged camera is noticed: "when it stops responding" alerts, on the hub too.
- El teléfono que hace de hub corre completas sus propias rutinas (la luz, el router, la foto de la cámara) · The phone that is the hub runs its own routines fully (power, the router, the camera photo).

## 0.7.0 · hub 0.3.0

- Las cámaras con ONVIF disparan rutinas: movimiento, y personas si la cámara las distingue · Cameras with ONVIF set off routines: motion, and people if the camera tells them apart.
- "Solo si la cámara ve una persona, un animal o un vehículo": con un hub, mira la foto (con su detector, sin internet, o con IA) antes de avisar · "Only if the camera sees a person, an animal or a vehicle": with a hub, it looks at the photo (with its detector, offline, or with AI) before alerting.
- Si una cámara deja de mandar sus avisos, el hub te avisa · If a camera stops sending its alerts, the hub tells you.
- Video en vivo que arranca en más redes; las cámaras ONVIF, probadas con una cámara real · Live video that starts on more networks; ONVIF cameras tested with a real camera.
- Usuario y contraseña (y el emparejamiento de teles, Xiaomi, Tapo, ESPHome, Roomba y cuentas) se prueban al guardarlos y se pueden cambiar después · Logins (and pairing for TVs, Xiaomi, Tapo, ESPHome, Roomba and accounts) are tested when saved and can be changed later.
- Rutinas combinadas: varios "solo si", horario (también de 23 a 7), si hay gente, varios aparatos y cambios que duran · Combined routines: several "only if", a time window (also 23 to 7), whether someone is there, several devices and changes that last.
- La luz, internet y el WiFi en las rutinas; cuando algo deja de responder, el aviso dice por qué · Power, internet and WiFi in routines; when something stops responding, the alert says why.
- Órdenes más precisas y avisos privados en la pantalla bloqueada · More precise orders and private alerts on the lock screen.
- Hub: antes de pasar a una versión nueva comprueba que arranca · Hub: it checks that a new version starts before switching to it.

## 0.6.10 · hub 0.2.3

- Los lugares numerados ("Living 1", "Living 2") reciben solo su orden, también en preguntas · Numbered rooms ("Living 1", "Living 2") get only their own order, in questions too.
- "Ponlas al 30%" se queda en el lugar que acabas de nombrar; si nombras algo que no tienes, lo dice en vez de hacer otra cosa · "Set them to 30%" stays in the room you just named; naming something you don't have gets a reply instead of a different action.
- "Apaga todo en el dormitorio" apaga lo que hay ahí y se puede guardar como escena · "Turn off everything in the bedroom" turns off what's there and can be saved as a scene.
- Las preguntas dictadas sin signos se entienden en los seis idiomas · Dictated questions without a question mark are understood in all six languages.
- Portones y hornos en un relé piden confirmación con más nombres ("Portón2", "garage_door", "Horno1") · Gates and ovens on a relay ask for confirmation under more names.
- Las teles dicen si de verdad pusieron lo que pediste; agregar por IP para cualquier marca · TVs tell you if they really played what you asked; add by IP for any brand.
- Hub: desvincular un teléfono lo deja afuera en el momento · Hub: unlinking a phone cuts it off right away.

## 0.6.9 · hub 0.2.2

- La búsqueda encuentra las luces WiFi (sobre todo WiZ) a la primera · The search finds WiFi lights (WiZ above all) the first time.
- Las escenas y las rutinas se pueden editar · Scenes and routines can be edited.
- Las órdenes con hora ya no se hacen en el momento · Orders with a time are no longer done right away.
- Teléfono como hub: al vincular, eliges si el teléfono es de un dueño o de un miembro · Phone as a hub: when linking, you choose whether the phone is an owner's or a member's.
- Los respaldos y las invitaciones llevan la hora de la casa · Backups and invitations carry the home's time.
- Hub: arreglos de seguridad, se da cuenta si se cayó la conexión con el relevo y avisa si no puede guardar · Hub: security fixes, notices a dead relay connection and says when it can't save.

## 0.6.8

- Termostatos y aires que solo aceptan temperatura en las escenas hechas tocando · Temperature-only thermostats and ACs in scenes made by tapping.
- Una rutina sin escena lo avisa arriba de Guardar · A routine without a scene says so above Save.
- Los cambios de nombre y lugar del teléfono hub llegan a los vinculados · The hub phone's name and room edits reach the linked phones.

## 0.6.7

- El teléfono que hace de hub puede compartir con los teléfonos vinculados los aparatos de su propia app · The phone that is the hub can share its own app's devices with the linked phones.

## 0.6.6

- Un teléfono vinculado a un hub ve y maneja todos sus aparatos, también los que pasó otro teléfono · A phone linked to a hub sees and controls all its devices, including the ones another phone handed over.

## 0.6.5

- Un toque en un aparato abre sus controles; mantener apretado lo prende o apaga · Tapping a device opens its controls; press and hold turns it on or off.
- Los termostatos muestran en grande la temperatura del cuarto, prendidos o apagados · Thermostats show the room temperature in big numbers, on or off.

## 0.6.4

- Agrega por su ID un aparato Tuya que está en Smart Life pero no aparece · Add a Tuya device by its ID when it's in Smart Life but doesn't show up.
- Más seguro: desarmar una alarma Smart Life, las puertas de calle, reanudar un horno y desconectar una cuenta piden confirmación · Safer: disarming a Smart Life alarm, street doors, resuming an oven and disconnecting an account ask first.
- "Apaga todo menos la cocina" con errores de tipeo ya no apaga solo la cocina · "Turn off everything except the kitchen" with typos no longer turns off only the kitchen.
- °F y reloj de 12 horas también en las rutinas con la app cerrada · °F and 12-hour clock in routines with the app closed too.

## 0.6.3

- "Buscar aparatos nuevos" nombra los aparatos de la nube que DoSync todavía no sabe manejar, con el detalle en Historial · "Find new devices" names the cloud devices DoSync can't control yet, with the details in History.

## 0.6.2

- Termostatos Tuya detrás de un gateway Zigbee: ahora aparecen y se controlan · Tuya thermostats behind a Zigbee gateway now show up and can be controlled.
- Nuevo botón "Buscar aparatos nuevos" en las cuentas de la nube, sin desconectarlas · New "Find new devices" button on cloud accounts, no need to disconnect them.
- Los ajustes de aparatos Tuya ya no aparecen con nombres en chino · Tuya device settings no longer show up with Chinese names.
- La temperatura se redondea al paso que acepta cada termostato · The temperature is rounded to the step each thermostat accepts.

## 0.6.1 · hub 0.2.1

- Mucha menos batería: con la app cerrada, DoSync ya no trabaja entre una revisión y otra, y las escenas liberan el teléfono en segundos · Much less battery: with the app closed, DoSync no longer works between checks, and scenes free the phone within seconds.
- Las rutinas que guardas poco antes de su hora corren a tiempo · Routines saved shortly before their time run on time.
- Válvulas de radiador Tuya: temperatura correcta y controles de calefacción · Tuya radiator valves: correct temperature and heating controls.
- "Apaga todo en el living" apaga solo el living, "desarma todo" ya no apaga las luces, y más errores de tipeo · "Turn everything off in the living room" turns off only that room, "disarm everything" no longer turns off the lights, and more typos understood.
- Más seguro: el micrófono del widget respeta el bloqueo de la app, y una función que el aparato no declara pide confirmación · Safer: the widget microphone follows the app lock, and a function the device doesn't declare asks for confirmation.
- MQTT por la conexión en vivo y sin cientos de conexiones a un broker caído; el hub muestra el código de vinculación solo en su terminal · MQTT over the live connection and no flood of connections to a broker that's down; the hub shows the linking code only on its terminal.

## 0.6.0 · hub 0.2.0

- Tecla de micrófono en el widget: pedís con la voz sin abrir la app · Microphone key on the widget: ask by voice without opening the app.
- Sensores MQTT en vivo, al instante, que disparan sus rutinas · Live MQTT sensors that trigger their routines instantly.
- Errores de tipeo, "apagá todo" y "cerrá todo" sin IA · Typos, "turn everything off" and "close everything" without AI.
- Portones, porteros y cerraduras siempre piden confirmación; "abrí el portón" funciona en un relé · Gates, door openers and locks always ask; "open the gate" works on a relay.
- Con hub: Matter por WiFi, lo delicado de sus rutinas llega al teléfono, y un hub más seguro (volvé a correr el instalador una vez) · With a hub: Matter over Wi-Fi, sensitive routine steps reach your phone, and a safer hub (run the installer once more).
- Arreglos: la aspiradora vuelve a la base, hogares nuevos sin rutinas ajenas, temperaturas absurdas, confirmaciones repetidas, italiano · Fixes: the vacuum goes home, new homes start clean, absurd temperatures, repeated confirmations, Italian.

## 0.5.0 · hub 0.1.9

- Con un hub, los avisos de tus rutinas te llegan aunque estés fuera de casa, y DoSync puede avisarte si pierde contacto con tu casa; los avisos se pueden repetir y hay historial · With a hub, your routines' alerts reach you even away from home, and DoSync can warn you if it loses contact with your home; alerts can repeat and there's a history.
- Rutinas por rango de temperatura y al amanecer o atardecer (calculado para tu casa sin usar tu ubicación); la hora de tu casa queda fija aunque viajes · Routines for a temperature range and at sunrise or sunset (worked out for your home without your location); your home's time stays fixed while you travel.
- °F de punta a punta, también con Home Assistant, Hubitat y SmartThings · °F all the way through, including Home Assistant, Hubitat and SmartThings.
- Más seguro: invitaciones que no pisan tus cuentas, permiso del dueño para destrabar, respaldos más fuertes, rutinas de la IA en pausa hasta revisarlas, y el hub no recibe contraseñas con cada orden · Safer: invitations that don't overwrite your accounts, owner permission to unlock, stronger backups, AI routines paused until you check them, and the hub doesn't receive passwords with each command.
- Apagar el WiFi en casa ya no cuenta como irte, un temporizador perdido no corre al día siguiente, decimales, órdenes cortas como "luces apagadas" en todos los idiomas, y mejoras en WiZ, Daikin y Lutron · Turning the Wi-Fi off at home no longer counts as leaving, a missed timer doesn't run the next day, decimals, short commands like "lights off" in every language, and fixes for WiZ, Daikin and Lutron.

## 0.4.0

- Más firme: si algo falla en una pantalla, la app no se cierra y "Reportar un problema" incluye qué falló (queda en tu teléfono hasta que lo mandas) · Sturdier: if something fails on a screen, the app doesn't close and "Report a problem" includes what failed (it stays on your phone until you send it).
- Un dato guardado dañado ya no te deja sin rutinas, y el servicio en segundo plano vuelve a intentar solo si no puede arrancar · A damaged saved entry no longer leaves you without routines, and the background service retries by itself if it can't start.

## 0.3.3 · hub 0.1.8

- Portones, puertas y alarmas conectados por un relé piden confirmación; cada aparato tiene "Pedir confirmación", "Es una luz" y "No apagar en grupo" · Gates, doors and alarms on a relay ask for confirmation; each device has "Ask for confirmation", "It's a light" and "Don't turn off with groups".
- Shelly y Tasmota con contraseña; aviso de los Smart Life sin cuenta; Hue avisa una lámpara sin luz · Shelly and Tasmota with a password; Smart Life devices without an account are reported; Hue reports a lamp without power.
- El hub: rutinas a la hora de tu casa con los nombres de hoy, más seguro, y el dueño se recupera con `dosync-hub dueño` · The hub: routines at your home's time with today's names, safer, and the owner can be recovered with `dosync-hub dueño`.

## 0.3.2 · hub 0.1.7

- Bloqueo opcional de la app (huella, rostro o PIN) y Ajustes en secciones · Optional app lock (fingerprint, face or PIN) and Settings in sections.
- El hub corre las rutinas solo, con dueños y miembros; rutinas más confiables · The hub runs routines by itself, with owners and members; more reliable routines.

## 0.3.1

- Un teléfono viejo como hub: pantalla apagada, app cerrada, y vuelve solo tras un reinicio · An old phone as your hub: screen off, app closed, and it comes back by itself after a restart.

## 0.3.0

- Hub DoSync opcional (Raspberry Pi o computadora vieja), con relevo cifrado para fuera de casa y actualizaciones firmadas · Optional DoSync hub (Raspberry Pi or old computer), with an encrypted relay for when you're away and signed updates.

## 0.2.1 a 0.2.9 · 0.2.1 to 0.2.9

- Detalle de cada una en [Releases](https://github.com/giulianireg-spec/dosync-app-beta/releases) · Details of each one in [Releases](https://github.com/giulianireg-spec/dosync-app-beta/releases).

## 0.2.0

- IA gratis en tu computadora con Ollama o LM Studio: sin clave, y las órdenes no salen de tu casa. La app la busca sola en el WiFi · Free AI on your own computer with Ollama or LM Studio: no key, and commands stay at home. The app finds it on your Wi-Fi.
- Diseño nuevo, de día y de noche, con el logo nuevo · New design for day and night, with the new logo.

## 0.1.0 — beta abierta · open beta

Primera versión pública. · First public version.

- Órdenes en 6 idiomas, sin IA y gratis · Commands in 6 languages, free, without AI.
- Asistente con IA opcional: busca en internet, encadena pasos, programa temporizadores y reglas · Optional AI assistant.
- Más de 80 marcas por WiFi, Bluetooth, infrarrojo o la cuenta de la marca · 80+ brands.
- Escenas y rutinas con la app cerrada · Scenes and routines with the app closed.
- Lo delicado (cerraduras, portones, hornos) espera tu confirmación · Sensitive actions wait for confirmation.
