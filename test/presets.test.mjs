import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';

test('Godot plugin.cfg contains required metadata', () => {
  const cfg = fs.readFileSync(new URL('../addons/veida_image_studio/plugin.cfg', import.meta.url), 'utf8');
  assert.match(cfg, /name="Veida AI Image Studio"/);
  assert.match(cfg, /script="veida_prompt_dock\.gd"/);
});

test('presets/prompts.json has valid 4-layer entries', () => {
  const presets = JSON.parse(fs.readFileSync(new URL('../presets/prompts.json', import.meta.url), 'utf8'));
  assert.ok(Array.isArray(presets) && presets.length >= 3);
  for (const p of presets) {
    assert.ok(p.id && p.aspect && p.subject && p.scene && p.lighting && p.constraints);
  }
});
