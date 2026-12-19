import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import { stripTypeScriptTypes } from 'node:module';

function loadBrandModule() {
  const full = path.resolve(process.cwd(), 'library/src/main/ets/BrandIcons.ets');
  const src = fs.readFileSync(full, 'utf8');
  let js = stripTypeScriptTypes(src, { mode: 'transform' });
  const exportedNames = [];
  js = js.replace(/export\s+(?:function|const|let)\s+([a-zA-Z0-9_]+)/g, (_m, name) => {
    exportedNames.push(name);
    return _m.replace(/^export\s+/, '');
  });
  js = js.replace(/export\s+interface[\s\S]*?\n\}/g, '');
  js = js.replace(/export\s+type\s+[^;]+;/g, '');
  js += `\nmodule.exports = { ${exportedNames.join(', ')} };`;
  const mod = { exports: {} };
  vm.runInNewContext(js, { module: mod, exports: mod.exports, $r: (id) => id });
  return mod.exports;
}

test('Every SVG resource exists, uses pure fill="#000000", and has zero stroke attributes', () => {
  const mod = loadBrandModule();
  assert.equal(mod.BRAND_ICONS.length, 34);
  const mediaDir = path.resolve(process.cwd(), 'library/src/main/resources/base/media');
  for (const item of mod.BRAND_ICONS) {
    const m = /^app\.media\.(brand_[a-z0-9_]+)$/.exec(item.res);
    assert.ok(m, `Invalid resource name: ${item.res}`);
    const svgPath = path.join(mediaDir, `${m[1]}.svg`);
    assert.ok(fs.existsSync(svgPath), `Missing SVG: ${svgPath}`);
    const content = fs.readFileSync(svgPath, 'utf8');
    assert.ok(content.includes('fill="#000000"'), `Missing fill="#000000" in ${svgPath}`);
    assert.ok(!content.includes('stroke='), `Disallowed stroke attribute in ${svgPath}`);
  }
});

test('Group filtering, exact lookup, and keyword matching work across AI & global brands', () => {
  const mod = loadBrandModule();
  assert.equal(mod.getBrandIconsByGroup('ai').length, 12);
  assert.equal(mod.getBrandIconsByGroup('brand').length, 22);
  assert.equal(mod.findBrandIcon('claude').brandColor, '#D97757');
  assert.equal(mod.matchBrandIconByName('ChatGPT Plus').id, 'openai');
  assert.equal(mod.matchBrandIconByName('DeepSeek V3').id, 'deepseek');
  assert.equal(mod.matchBrandIconByName('GitHub Copilot').id, 'copilot');
  assert.equal(mod.matchBrandIconByName('GitHub Pro').id, 'github');
  assert.equal(mod.matchBrandIconByName('微信自动续费').id, 'wechat');
  assert.equal(mod.matchBrandIconByName('unknown-random-service'), null);
});
