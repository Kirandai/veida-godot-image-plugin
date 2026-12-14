# veida-godot-image-plugin

Unlimited free AI image generator. Sign in with Google to make pictures and edit your own photos on Veida AI Image v1 with no limit and no card.

Godot 4.x editor dock plugin and verified 4-layer game art prompt preset pack built for [Veida AI](https://veida.ai/).

## Что внутри (Русский обзор / English Overview)

- **`addons/veida_image_studio/`**: нативная панель для Godot 4 (`EditorPlugin`), собирающая 4-слойные промпты для игровых ассетов, иконок и обложек и открывающая [Veida AI](https://veida.ai/) одним кликом.
- **`presets/prompts.json`**: проверенные пресеты (изометрические пропы `1:1`, иконки `1:1`, широкоформатный кей-арт `16:9`).
- **Удалённый MCP-сервер**: готовый конфиг Streamable HTTP для агентов и IDE:

```json
{
  "mcpServers": {
    "veida-ai": {
      "url": "https://veida.ai/api/mcp"
    }
  }
}
```

## Установка в Godot 4

1. Скопируйте папку `addons/veida_image_studio` в каталог `addons/` вашего проекта Godot 4.
2. Откройте **Project → Project Settings → Plugins** и включите **Veida AI Image Studio**.
3. Проверьте целостность пресетов и манифеста локально: `node --test test/presets.test.mjs`.

## Полезные ссылки и маршруты (RU / MCP)

- [Veida AI](https://veida.ai/)
- https://veida.ai/ru
- https://veida.ai/ru/image
- https://veida.ai/ru/image/free-ai-photo-editor
- https://veida.ai/ru/image/gpt-image-2-5
- https://veida.ai/ru/image/nano-banana-2-1
- https://veida.ai/ru/pricing
- https://veida.ai/api/mcp
- https://veida.ai/llms.txt
- Interactive Russian Studio: https://kirandai.github.io/veida-godot-image-plugin/

## License

MIT
