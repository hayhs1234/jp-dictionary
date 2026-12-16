import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const utilsDir = path.dirname(fileURLToPath(import.meta.url));
const frontendRoot = path.resolve(utilsDir, '../..');

describe('Frontend & Nginx Security Configuration (P2.4)', () => {
  test('index.html does not load unpinned Tailwind CDN or inline tailwind-config script', () => {
    const html = fs.readFileSync(path.join(frontendRoot, 'index.html'), 'utf8');
    assert.equal(html.includes('cdn.tailwindcss.com'), false);
    assert.equal(html.includes('id="tailwind-config"'), false);
    assert.match(html, /<script type="module" src="\/src\/main\.jsx"><\/script>/);
  });

  test('src/styles/index.css enables compiled Tailwind layers', () => {
    const css = fs.readFileSync(path.join(frontendRoot, 'src/styles/index.css'), 'utf8');
    assert.match(css, /@tailwind base;/);
    assert.match(css, /@tailwind components;/);
    assert.match(css, /@tailwind utilities;/);
  });

  test('tailwind.config.js preserves custom theme tokens and dark mode class', async () => {
    const configPath = path.join(frontendRoot, 'tailwind.config.js');
    assert.equal(fs.existsSync(configPath), true);
    const { default: config } = await import(new URL('../../tailwind.config.js', import.meta.url).href);
    assert.equal(config.darkMode, 'class');
    assert.equal(config.theme.extend.colors.primary, '#990f12');
    assert.equal(config.theme.extend.colors['surface-container-low'], '#f0f5f0');
    assert.equal(config.theme.extend.colors.brand['500'], '#990f12');
    assert.ok(config.theme.extend.fontSize['kanji-headline']);
    assert.ok(Array.isArray(config.plugins) && config.plugins.length >= 2);
  });

  test('nginx.conf enforces security headers and CSP at server level', () => {
    const nginxConf = fs.readFileSync(path.join(frontendRoot, 'nginx.conf'), 'utf8');
    assert.match(nginxConf, /server_tokens off;/);
    assert.match(nginxConf, /add_header X-Content-Type-Options "nosniff" always;/);
    assert.match(nginxConf, /add_header X-Frame-Options "DENY" always;/);
    assert.match(nginxConf, /add_header Referrer-Policy "strict-origin-when-cross-origin" always;/);
    assert.match(
      nginxConf,
      /add_header Permissions-Policy "geolocation=\(\), microphone=\(\), camera=\(\)" always;/
    );
    assert.match(nginxConf, /add_header Content-Security-Policy "[^"]*script-src 'self'/);
    assert.match(nginxConf, /https:\/\/fonts\.googleapis\.com/);
    assert.match(nginxConf, /https:\/\/fonts\.gstatic\.com/);
    assert.match(nginxConf, /https:\/\/raw\.githubusercontent\.com/);
    assert.match(nginxConf, /https:\/\/cdn\.jsdelivr\.net/);

    const addHeaderCount = (nginxConf.match(/^\s*add_header\s+/gm) || []).length;
    assert.equal(addHeaderCount, 5);
  });

  test('.gitignore excludes .env and .env.* files while preserving .env.example (P3.2)', () => {
    const gitignore = fs.readFileSync(path.join(frontendRoot, '.gitignore'), 'utf8');
    const lines = gitignore.split(/\r?\n/).map((line) => line.trim());
    assert.equal(lines.includes('.env'), true);
    assert.equal(lines.includes('.env.*'), true);
    assert.equal(lines.includes('!.env.example'), true);
  });
});

