# DoSync hub

English · **[Español](LEEME.md)**

A hub is a device that stays at home (an Android phone you no longer use, a Raspberry Pi, an old
computer) and controls your devices even when your phone isn't there. It is **optional**: without a hub, the phone is the
hub, as always.

With a hub:
- your devices keep responding when you leave home with your phone;
- the hub runs **the same engine as the app**: the same brands, catalog and infrared codes, so
  everything that works in the app works on the hub;
- it updates itself, always from this repository and only with releases signed by DoSync.

The hub is not on Google Play: you install it from here. The app (from Play or from this
repository) links to it in **Settings → DoSync hub**.

There are two ways to have a hub; pick whichever suits you:

| | An old phone | A Raspberry Pi or a computer |
|---|---|---|
| What you need | Android 8 or newer and its charger | a Linux device that stays on |
| How to install it | download the DoSync app and tap a button | one command in the terminal |
| Bluetooth and infrared | the phone's own, if it has them | through a Broadlink over Wi-Fi |
| Guide | [An old phone as a hub](#an-old-phone-as-a-hub) | [What you need](#what-you-need) onwards |

---

## An old phone as a hub

Got a phone sitting in a drawer since you bought a new one? Give it a second life: leave it at
home, plugged in and on Wi-Fi, and it becomes your DoSync hub. When you go out, your everyday phone
talks to that old phone, and it controls the devices in your home.

**Why it's worth it:**
- **You don't buy anything.** You use a phone you already have.
- **It installs like any app.** No terminal, no commands: download DoSync and tap a button.
- **It has more hardware than a Raspberry Pi.** It already has Wi-Fi and Bluetooth, and many
  phones (quite a few Xiaomi models, for example) have an infrared emitter for air conditioners
  and TVs. The hub uses all of it.
- **It has its own battery.** If the power goes out, it keeps working for a good while (as long as
  your router has power too).
- **It's the same hub.** It runs the same engine as the app, links the same way as the Raspberry Pi
  hub and answers from outside through the same encrypted relay.

**What you need:**
- A phone with **Android 8 or newer** (roughly, from 2017 onwards). A cracked screen or a worn
  battery is fine: it will always be plugged in.
- Its **charger**, in an outlet near the router or wherever the Wi-Fi reaches well.
- Your **home Wi-Fi**, the same one your devices use.
- No SIM card or phone line needed. Google Play needs a Google account; the APK from this
  repository doesn't even need that.

> Recommended: if the phone has your personal stuff on it, factory reset it before you start and
> use it only as a hub.

### 1. Install DoSync on the old phone

Pick either way (hub mode is in both, from version 0.3.1):

- **From Google Play** (it updates itself): on the old phone, with a Google account, follow the
  three steps under [Download](../README.md#download) and install DoSync.
- **From this repository** (no Google account needed):
  1. On the old phone, connected to your home Wi-Fi, open the browser and go to
     **https://github.com/giulianireg-spec/dosync-app-beta/releases/latest**.
  2. Tap **DoSync-…apk** to download it.
  3. Open it. Android will ask for permission to install apps from this source: tap **Settings**,
     turn on **Allow from this source** and go back. Tap **Install**.

> Your everyday phone can have either version: they link the same way.

### 2. Turn on hub mode

1. Open DoSync on the old phone and go to **Settings → This phone as a hub**.
2. Tap **Use as hub** and confirm.
3. If Android asks whether DoSync can **send notifications**, tap **Allow**. The ongoing "DoSync
   hub on" notification is what keeps the hub running.
   If it then asks about **nearby devices** (Bluetooth), tap **Allow** too: it's used for the
   Bluetooth devices you hand over.
4. The app opens Android's **battery** settings: find DoSync and set it to **Unrestricted** (or
   "Don't optimize"). Otherwise Android may put the hub to sleep to save battery and it would stop
   responding.
5. Depending on the phone's brand, there's one more permission. The app tells you which, but here
   they are:

| Brand | What to turn on |
|---|---|
| Xiaomi, Redmi, POCO | Settings → Apps → DoSync → **Autostart** on, and Battery saver → **No restrictions** |
| Samsung | Settings → Battery → Background usage limits → **Never sleeping apps** → add DoSync |
| Huawei, Honor | Settings → Battery → App launch → DoSync → **Manage manually**, everything on |
| OPPO, realme, OnePlus | Settings → Battery → DoSync → **Allow background activity** |
| vivo | Settings → Battery → Background power consumption → DoSync → **Allow** |
| Motorola, Lenovo | Settings → Battery → App battery usage → DoSync → **Unrestricted** |

On the **This phone as a hub** card you'll see:
- "On your home network: answering at 192.168.…": the hub already answers on your Wi-Fi.
- "Away from home: connected to the encrypted relay": it also answers from outside.
- A **QR code** and a 16-character code to link your everyday phone.

### 3. Link your everyday phone

With your everyday phone **on your home Wi-Fi**:

1. Open its **camera** and point it at the QR code on the old phone. Tap the link: DoSync opens and
   asks whether you want to link the hub. Tap **Link**.
2. If the camera doesn't open the app: in DoSync go to **Settings → DoSync hub → Link a hub** and
   type the code shown under the QR code.

Before showing the code, the old phone asks whether the phone you're about to link is an **owner's** or
a **member's** (since 0.6.9):
- **Owner**: chooses which devices the hub controls and who it answers to, hands it routines, and can
  open locks and gates. Usually yours.
- **Member**: uses the devices. To open a lock or a gate, or disarm the alarm, they need your
  permission, which you give on the old phone or on yours.

You can change it whenever you like with **Make owner** or **Make member**, under each phone.

When you link a member you choose **what they can control** (the whole home or only some rooms) and
**until when** (always, one day, one week or one month). Devices in the other rooms don't show up for
them, and when the time is up the hub unlinks them on its own. To change it: **What they control**, on
that phone's row. (Since 0.9.0.)

The code is valid **once, for 10 minutes**. To link another phone (your partner's, for example) or
if it expired, tap **Link another phone** on the old phone.

### 4. Hand your devices over

On your everyday phone, go to **Settings → DoSync hub → Choose which devices the hub controls**,
check the devices (or all of them) and tap **Save**. They travel encrypted, together with what the
hub needs to control them. This is for the ones you already had: what you add from then on goes to the
hub by itself (since 0.9.0). **Only the devices you hand over can be controlled from outside.** More
details in [Hand your devices over to the hub](#3-hand-your-devices-over-to-the-hub).

If you also added devices in DoSync **on the old phone itself**, share them from there: in
**Settings → DoSync hub → This phone as a hub**, tap **Share this phone's devices**, check them and tap
**Save**. The linked phones get them right away; uncheck one to stop sharing it. (Since 0.6.7.)

### 5. Leave it in place

- **Plug it in** and leave it where the Wi-Fi reaches well. If it can **limit charging to 80%**
  (Samsung: "Protect battery"; Xiaomi, Pixel and others have it under similar names), turn that
  on: sitting at 100% all the time wears the battery out.
- **Turn the screen off and forget about it.** You don't need to keep DoSync open or the screen
  on: the hub keeps answering with the screen off, the app closed and the phone idle, as long as
  the "DoSync hub on" notification is there.
- **If it restarts or the power goes out**, the hub comes back by itself when the phone turns on,
  with its linked phones and devices. One detail: if the phone has a **PIN, pattern or password**,
  Android doesn't let any app start until you unlock it once after it turns on. Since the old phone
  stays at home, the easiest is to set its screen lock to **None** or **Swipe** (Settings →
  Security → Screen lock). If you'd rather keep a PIN, unlock it once every time it restarts.
- To keep it quiet, turn the volume down or set it to "Do not disturb".

### Away from home

That's it: when you go out, open DoSync on your everyday phone and control your devices as usual.
The app talks to the old phone through the **DoSync encrypted relay**: it can't read the messages
and you don't need to open ports on your router. In **Settings → DoSync hub** you'll see "Away from
home: connected through the encrypted relay".

### Updates

The brand catalog and infrared codes update themselves. The app depends on where you installed
it from: **from Google Play** it updates itself like any app (keep automatic updates on); **from
this repository**, the old phone shows a notice and Android asks for a tap to install it, so it's
worth checking on it now and then.

### Stop using it as a hub

On the old phone: **Settings → This phone as a hub → Stop using as hub**.
- **Turn off** stops it and keeps the linked phones and devices, in case you turn it back on.
- **Turn off and erase everything** erases the linked phones' keys and the devices.

On your everyday phone, **Settings → DoSync hub → Unlink** brings the devices back to the phone.

### Troubleshooting an old phone

- **"Away from home: no connection to the relay"**: the old phone has no internet. Check that it's
  on Wi-Fi and that the Wi-Fi has internet.
- **It works for a while and then stops responding**: Android is putting it to sleep. Check step 2
  (battery **Unrestricted** and your brand's permission) and that the "DoSync hub on" notification
  is still there.
- **It restarted and doesn't respond**: if it has a PIN, pattern or password, unlock it once (see
  step 5).
- **"This phone as a hub" isn't in Settings**: that DoSync is older than 0.3.1. Update it (from
  Google Play or with the APK from this repository).

---

# Hub on a Raspberry Pi or a computer

## What you need

- **A device that stays on at home**, running Linux:
  - a **Raspberry Pi 3, 4 or 5** with **Raspberry Pi OS (64-bit)**; or
  - any computer or mini PC with Debian, Ubuntu or another Linux with systemd.
- It must be **on the same network** as your devices (Wi-Fi or cable).
- Internet during installation (to download the hub) and afterwards for updates.

It doesn't need Bluetooth, infrared or anything special. See [Hub hardware](#hub-hardware).

## 1. Install the hub

On the device that will be the hub, open a terminal (or connect over SSH) and paste:

```bash
curl -fsSL https://raw.githubusercontent.com/giulianireg-spec/dosync-app-beta/main/hub/install.sh | sudo sh
```

The installer does everything in a couple of minutes:
1. creates a dedicated user for the service, installs its own Node.js in `/opt/dosync-hub` (owned by root) and keeps the hub itself in `/var/lib/dosync-hub/app` (owned by that user, the only one that runs it: a compromised hub can't reach root). Re-running it on an older install moves the hub there;
2. installs the Node.js version the hub uses, just for the hub (the system's is left alone);
3. downloads the latest hub release from this repository and **checks its signature**: if it
   isn't signed by DoSync, it is not installed;
4. creates the `dosync-hub` service, which starts by itself every time the device boots.

When it finishes it shows a **QR code** and a 16-character code to link your phone.

> Already installed? Running the same command repairs or updates it, keeping linked phones and
> devices.

## 2. Link your phone

With the phone **on your home Wi-Fi**:

1. Open the phone's **camera** and point it at the QR code the installer showed. Tap the link:
   DoSync opens and asks whether to link the hub. Tap **Link**.
2. If the camera doesn't open the app: in DoSync go to **Settings → DoSync hub → Link a hub** and
   type the code shown under the QR code (for example `7K4M-Q9XP-2HDR-8WTF`). The app finds the
   hub on your network and links to it.

The code works **once, for 10 minutes**. To link another phone, or if it expired, ask the hub for a
new one:

```bash
sudo dosync-hub vincular
```

For safety, the code is only shown in the hub's terminal: the page at `http://localhost:47300` and
the hub's log never show it.

**Settings → DoSync hub** then shows "Connected", the hub version and how many devices it handles.

## 3. Hand your devices over to the hub

The hub controls **the devices you transfer** from your phone and, since 0.9.0, the ones you add after
linking it, which go there by themselves. What you had before doesn't move until you choose it, and you
can give any of them back to the phone from the same list. Devices that use the phone's Bluetooth or
infrared, and the ones the hub can't reach over the network, always stay on the phone.

In **Settings → DoSync hub → Choose which devices the hub controls**, check the devices (or all of
them) and tap **Save**. They travel over the encrypted channel together with what the hub needs to
control them: brand accounts, certificate fingerprints and custom adapters. The app keeps showing
them as before, with the note "Controlled by the DoSync hub", and their commands and scenes go
through the hub. Routines at a time of day, or when another device changes, whose devices are all on
the hub are **run by the hub itself**, even with the phone off ("when I arrive / leave" routines
stay on the phone, which is the one that knows where you are).

On a Raspberry Pi or a computer, the first phone you link is the hub's **owner** and the next ones are
**members**. On an old phone, you choose it each time you link one. Members use the devices, but only
an owner chooses what the hub controls, passes it routines and unlinks other phones. In
**Settings → DoSync hub** you can see the linked phones, make another one owner, and see who did what.

Every linked phone sees all the devices on the hub, including the ones another phone handed over,
and controls them through the hub (since 0.6.6). On that phone you can rename one or move it to
another room without changing it for the others.

To give a device back to the phone, uncheck it and save. If you unlink the hub, they all go back to
the phone.

> Android TVs, Fire TVs (ADB) and Bosch Smart Home are paired with a key the phone keeps in its
> secure chip and that never leaves it, so those devices stay on the phone.

### Matter devices

The hub is also a **Matter controller** over Wi-Fi (Matter over Thread isn't supported yet). In
**Settings → DoSync hub**, the owner taps **Add a Matter device** and types the device's 11-digit
pairing code (or the code under its QR). The hub joins it to its own Matter network and it shows up
in the app like any other device. Matter devices stay on the hub: they aren't handed back to the
phone, and they're removed if you unlink the hub.

### Zigbee devices

With a **USB Zigbee dongle** plugged into the hub (Sonoff ZBDongle-E or ZBDongle-P, Home Assistant
SkyConnect or Connect ZBT-1, ConBee II or III, and the others Zigbee2MQTT recognizes), the hub is the
coordinator of its own Zigbee network, with no Home Assistant or other app. It recognizes thousands
of models (the same catalog as Zigbee2MQTT), Tuya's Zigbee devices included.

1. In **Settings → DoSync hub**, the owner taps **Use the Zigbee dongle**. The hub sets up a new
   network on the dongle: **if the dongle already had one** (from Home Assistant, for example), **it
   gets erased** and its devices have to be added again.
2. Then **Add Zigbee devices** opens the network for 2 minutes: put the device in pairing mode
   (usually, hold its button for a few seconds, or turn it on and off three times).

Zigbee devices stay on the hub, like Matter ones. Sensors (door, motion, water) report instantly and
trigger routines without waiting. The Zigbee network keys are generated on the hub and never leave it.

A network coordinator (SLZB-06, or a dongle shared with ser2net) is used with
`DOSYNC_ZIGBEE=tcp://IP:PORT` and `DOSYNC_ZIGBEE_ADAPTER=zstack` (or `ember`, depending on its chip)
in the service. `DOSYNC_ZIGBEE=off` turns Zigbee off.

### Z-Wave devices

With a **USB Z-Wave stick** plugged into the hub (Zooz ZST10 or ZST39, Aeotec Z-Stick, Home Assistant
Connect ZWA-2 and the others zwave-js supports), the hub is the controller of its own Z-Wave network,
with no Home Assistant or other app: switches, dimmers, plugs, shades, locks, garage doors,
thermostats and sensors. The stick and the devices have to be from the same region (the frequency
differs between the Americas and Europe).

1. In **Settings → DoSync hub**, the owner taps **Use the Z-Wave stick**. Unlike Zigbee, the network
   lives on the stick and nothing is erased: if the stick already had devices (from another program),
   they show up on their own. The ones that were added with security need that program's keys: if one
   doesn't respond, remove it from the network (step 3) and add it again.
2. Then **Add Z-Wave devices** opens the network for 2 minutes: put the device in pairing mode
   (usually, press its button once or three times in a row). If the device has S2 security, the app
   asks for its PIN: the first 5 digits of the code on its label.
3. If none shows up, it's usually because the device is still in another Z-Wave network: tap
   **Remove it from its old network** and press its button as if to pair it. Then add it again.

Z-Wave devices stay on the hub, like Zigbee ones. The network keys are generated once on the hub (in
its data folder, readable only by its user) and never leave it. If you remove from DoSync a device
that no longer answers, it also leaves the network; if it answers, it stays in the network until you
remove it with its button.

If the hub doesn't recognize the stick by its name (some only say "CP2102N"), point to it with
`DOSYNC_ZWAVE=/dev/serial/by-id/...` in the service; a network one, with `DOSYNC_ZWAVE=tcp://IP:PORT`.
`DOSYNC_ZWAVE=off` turns Z-Wave off.

## 4. Away from home

Outside your Wi-Fi, the app talks to the hub through the **DoSync encrypted relay**. The hub and
your phone both open outgoing connections to the relay; the relay only passes messages along and
**cannot read them**, because they are end-to-end encrypted with the key the phone and hub agreed
on when linking. No router ports to open, nothing to set up.

### Alerts while you're away

A routine with **"Alert me with a sound"** (for example "if the freezer goes above −10°" or "if the
camera stops responding") runs on the hub. The hub keeps the alert and **every linked phone** picks it
up, **even away from home**, through the same encrypted relay: Alarm and Siren ones in about a
minute, the others in about two. Alerts can repeat every 5, 15, 30 or 60 minutes while the problem
lasts, and they're listed in History → Alerts.

Since 0.9.0 they also reach a phone with no routines of its own, with the app closed, and each phone
chooses which ones it doesn't want: open the alert (from the notification or from History) and tap
**"Don't alert me about this on this phone anymore"**. The routine keeps running and the others still
get it. Turn it back on in **Settings → DoSync hub**. On the phone that made the routine, manage it in
Routines.

In **Settings → DoSync hub** you can also turn on **"Alert me if contact with home is lost"**: if your
phone can't reach the hub (a power or internet outage at home), it warns you after 5, 15 or 30
minutes, and tells you when contact is back.

When a device stops responding, the alert says why if the hub can tell: only that device, a whole
room, the WiFi, the internet or the power. And if the hub was off for more than 10 minutes, it tells
you from when to when once it's back.

### Cameras: look at the photo before alerting

A routine can ask for **"only if the camera sees a person, an animal or a vehicle"**. When the camera
detects motion, the hub asks it for a photo and looks at it:

- with its **person detector**, which runs on the hub itself, with no internet. It comes with the hub:
  the first time it starts, it downloads it from this repository by itself (about 18 MB, signed) and,
  if there's no internet, tries again every hour;
- or with **AI**: the owner turns on **"Let the hub check camera photos with AI"** and passes it their
  phone's AI, kept encrypted on the hub. It has a daily photo limit (100, 300 or 1000).

With both, the detector looks first: if it's sure of what you were looking for, it alerts without
asking the AI; if it doesn't see it or isn't sure, the AI decides. Anything that already looked the
same in earlier photos (a mailbox, a plant that looks like a person) doesn't count. The daily limit only applies to the
AI: the detector keeps looking. If the photo comes out black or blank (a covered or turned camera), or
it can't tell what's there, the alert says so. The hub keeps only the photos of what it alerts about,
couldn't make out, or saw outside the zone: 7 days and 300 at most, in its data folder. The photo
shows in the phone's notification, and tapping it opens it with what the AI said: whoever looks at it
has the last word. It's also in **History → Alerts** and, for a routine that didn't alert, in the
hub's **Who did what**.

With **"Only in a zone of the picture"**, you tap each corner of the part that matters on a photo from
the camera (the sidewalk, the gate, the yard), and the routine alerts only if the person's feet (or the
vehicle's wheels) are inside it. The detector decides, with no AI request. If it isn't sure or sees
nobody, it asks the AI with the zone drawn on the photo; if the camera has turned since you marked it,
it sends two photos: the one with the zone and the one from now. That happens often with a camera that
follows what moves by itself: with its tracking turned off, the zone works better and costs less. If it
can't tell where they are (no AI, or it hit the limit), it alerts anyway.

The hub listens to the alerts of cameras with routines all the time (ONVIF, long polling), so the
photo is taken as soon as motion starts. If it comes out blurred (at night, a camera that turns by
itself to follow what moves), it waits a second and takes another, up to twice, and looks at the
sharpest. If a camera stops sending its alerts for more than 10
minutes (no user, ONVIF off, a changed password, a drifting clock), it tells you: its routines won't
run until it's back.

### Members and sensitive actions

Members use the devices but don't change what the hub manages. To unlock a lock, open a gate or disarm the alarm, a member needs the owner's permission: in
**Settings → DoSync hub**, the owner turns on **"Can unlock locks and gates and disarm the alarm"** for
that phone. Only the owner sees who did what.

### Which rooms each member controls

When linking a member, the owner picks **Whole home** or **These rooms**, and ticks which ones: someone
in the family with their room and the living room, a guest with the guest room. If you pick rooms, you
also pick **until when**: always, one day, one week or one month. At that time the hub unlinks them on
its own. You change it later with **What they control**, under each phone.

The hub doesn't show the member what's in the other rooms or let them control it, from outside the home
either. If you rename a room, it's still theirs. They get the alerts from their rooms and the ones about
the whole home (the power or internet went out, the hub was off). The devices' keys stay on the hub: so
link someone who only controls some rooms to the hub, without sending them an invitation, which carries
the keys to everything.

### How much the home uses

If you have at least one device that measures usage (a plug with metering, the home's meter, solar
panels), Home shows what's being used right now: "860 W now". Tapping it opens **Energy**: how much
you've used today against yesterday by the same time, the last 7 days and what used the most. Tap a
device to see what it used in each hour of today.

The hub reads the watts every minute and records what was used per hour, even while your phone is off.
It keeps the last 35 days on the hub itself. A member who controls some rooms only sees the usage of
theirs. Without a hub, the app shows only what's happening now.

---

## Updates

The hub checks for new versions every 6 hours, **only in this repository** (`hub-vX.Y.Z`
releases). Before installing one it checks the DoSync signature. If a new version doesn't start
properly, it rolls back to the previous one by itself.

To see the version: `sudo dosync-hub version`.

## Hub hardware

The hub has **every feature of the app**, whether or not it has the hardware. If something is
missing, the feature is still there and tells you what to add, just like a phone without an
infrared emitter:

| Feature | With its own hardware | If the device doesn't have it |
|---|---|---|
| Wi-Fi / home network | always | — |
| Infrared (ACs, TVs) | an infrared LED on the Raspberry Pi pins (LIRC) | a **Broadlink** RM4 over Wi-Fi |
| Radio frequency 433/315 MHz | — | a **Broadlink RM4 Pro** over Wi-Fi |
| Bluetooth | the device's Bluetooth | a device with a Wi-Fi bridge |
| Zigbee | a Zigbee USB dongle plugged into the hub (see [Zigbee devices](#zigbee-devices)) | the brand's bridge, or Zigbee2MQTT |
| Z-Wave | not yet | the brand's bridge |
| Sensors on the pins | Raspberry Pi GPIO | — |

## Useful commands

| Command | What it does |
|---|---|
| `sudo dosync-hub vincular` | shows a new QR code to link a phone |
| `sudo dosync-hub teléfonos` | lists the linked phones and which ones are owners |
| `sudo dosync-hub dueño 2` | makes phone number 2 an owner (if you lost the owner's phone) |
| `sudo dosync-hub volver` | lists the copies the hub keeps by itself (before each change, one a day) |
| `sudo dosync-hub volver 2` | goes back to copy number 2 (saving how it is now first) |
| `sudo dosync-hub estado` | tells whether the hub is running and its version |
| `sudo dosync-hub mcp` | serves an AI agent over MCP (see below) |
| `sudo dosync-hub version` | the installed version |
| `sudo systemctl restart dosync-hub` | restarts the hub |
| `journalctl -u dosync-hub -n 50` | the hub's latest log lines |

## Using it from an AI agent (MCP)

An AI agent that speaks MCP (Claude Desktop, for example) can see the hub's devices, read how they
are, control them and run the scenes of its routines. It doesn't do sensitive things (unlocking,
disarming, opening the gate): those wait, and you confirm them in the app, like what a routine
leaves waiting.

It opens no new port: the agent uses the `sudo dosync-hub mcp` command on the hub's computer. From
another computer, over SSH (with an SSH key, no password). In Claude Desktop, under
**Settings → Developer → Edit Config**:

```json
{
  "mcpServers": {
    "dosync-hub": { "command": "ssh", "args": ["pi@192.168.1.50", "sudo", "dosync-hub", "mcp"] }
  }
}
```

Replace `pi@192.168.1.50` with your hub's user and address. In the app's history, what the agent
did shows as "Agent (MCP)".

If `sudo` asks for your password over SSH (it does on Ubuntu; not on Raspberry Pi OS), the agent can't
type it. Allow only that command without a password, on the hub:

```sh
echo "$(whoami) ALL=(root) NOPASSWD: /usr/local/bin/dosync-hub mcp" | sudo tee /etc/sudoers.d/dosync-hub-mcp
sudo chmod 440 /etc/sudoers.d/dosync-hub-mcp && sudo visudo -cf /etc/sudoers.d/dosync-hub-mcp
```

## Security

- Only a phone that linked with a one-time code, read on the hub itself, can talk to it. Each
  phone has its own key, kept in the phone's secure storage.
- Everything is encrypted (Noise NNpsk0: X25519, ChaCha20-Poly1305, SHA-256), at home and through
  the relay.
- The hub only connects to devices on your local network, and to the internet only for the brand
  clouds you transferred, to check for updates in this repository, to download the person detector
  once and, if you gave it an AI for the cameras, to send it those photos.
- The hub's data lives in `/var/lib/dosync-hub`, readable only by the service user.
- Unlinking a phone (**Settings → DoSync hub → Unlink**) deletes its key from the hub.

## Uninstall

```bash
sudo systemctl disable --now dosync-hub
sudo rm -rf /opt/dosync-hub /var/lib/dosync-hub /etc/systemd/system/dosync-hub.service /usr/local/bin/dosync-hub
sudo userdel dosync-hub
```

## Troubleshooting

- **"I couldn't find a DoSync hub on this network"**: the phone must be on the same Wi-Fi as the
  hub. Check the hub is running with `sudo dosync-hub estado`.
- **"The hub isn't waiting to be linked"**: the code expired or was used. Get a new one with
  `sudo dosync-hub vincular`.
- **The installer says the device is 32-bit**: install Raspberry Pi OS (64-bit) (Raspberry Pi
  Imager → Raspberry Pi OS (64-bit)).
- **The hub doesn't start, or you installed it on or after 15 December 2026 and before version 0.4.0**:
  run the installer again (the same command as above). Versions 0.2.2 to 0.3.2 crashed at start and never got to update
  themselves. Your data stays as it was. If the installer says the hub didn't start, it leaves it
  turned off: see what happened with `journalctl -u dosync-hub -n 50`.

Another problem? Open an [issue](https://github.com/giulianireg-spec/dosync-app-beta/issues) or
write to rgiuliani@dosync.dev.
