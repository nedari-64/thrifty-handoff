# Thrifty Handoff

A Claude Code skill that writes a short handoff note and moves the work to a fresh session, plus a `UserPromptSubmit` hook that warns when the context grows.

The instructions are in English because Claude reads them; **Claude talks to you and writes the note in your own language.**

## Türkçe özet
Sohbet uzayınca bağlam büyür ve her mesaj daha pahalı olur. Bu beceri, işin durumunu kısa bir devir notuna yazar ve yeni, boş bir sohbette kaldığı yerden sürdürür.
- Uyarı 100 bin belirteçte gelir; Claude taşımadan önce size sorar.
- Notta şunlar olur: ilk denetim, amaç, son isteğiniz, bitenler, denenip olmayanlar, kararlar, sıradaki işler.
- Parola yazılmaz; yayın, silme, gönderme onayları yeni sohbete taşınmaz.
- Talimatlar İngilizcedir; Claude sizinle Türkçe konuşur ve notu Türkçe yazar. Kurulum adımları aşağıdadır.

## Install (Windows, PowerShell 7)
1. Copy `skills\thrifty-handoff` into `%USERPROFILE%\.claude\skills\`.
2. Copy `hooks\thrifty-handoff.ps1` into `%USERPROFILE%\.claude\hooks\`.
3. Add this to `%USERPROFILE%\.claude\settings.json` (if the file already has settings, merge only the `hooks` part):

```json
{
  "hooks": {
    "UserPromptSubmit": [
      { "hooks": [ { "type": "command", "timeout": 15,
        "command": "pwsh -NoProfile -File \"C:/Users/YOUR_NAME/.claude/hooks/thrifty-handoff.ps1\"" } ] }
    ]
  }
}
```

## Settings
Change `$Threshold` (first warning) and `$Step` (reminder spacing) at the top of the script.

## Limits
- The hook was tested with fake transcript data; long-term real use has not been measured.
- How much quota it saves has not been measured.
- Tested on Windows only.

## Inspiration
[REMvisual/claude-handoff](https://github.com/REMvisual/claude-handoff), [alexknowshtml/claude-auto-handoff](https://github.com/alexknowshtml/claude-auto-handoff). No text was copied from them.
