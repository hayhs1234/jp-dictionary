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
      /add_header Permissions-Policy "geolocation=\(\), microphone=\(self\), camera=\(\)" always;/
    );

    const cspMatch = nginxConf.match(/add_header Content-Security-Policy "([^"]+)" always;/);
    assert.ok(cspMatch, 'Expected Content-Security-Policy header in nginx.conf');

    const directives = new Map();
    for (const part of cspMatch[1].split(';')) {
      const tokens = part.trim().split(/\s+/).filter(Boolean);
      if (tokens.length > 0) {
        const [name, ...values] = tokens;
        directives.set(name, values);
      }
    }

    assert.deepEqual(directives.get('default-src'), ["'self'"]);
    assert.deepEqual(directives.get('script-src'), [
      "'self'",
      'https://www.youtube.com',
      'https://s.ytimg.com',
    ]);
    assert.deepEqual(directives.get('style-src'), [
      "'self'",
      "'unsafe-inline'",
      'https://fonts.googleapis.com',
    ]);
    assert.deepEqual(directives.get('font-src'), ["'self'", 'https://fonts.gstatic.com']);
    assert.deepEqual(directives.get('img-src'), [
      "'self'",
      'data:',
      'blob:',
      'https://i.ytimg.com',
    ]);
    assert.deepEqual(directives.get('media-src'), ["'self'", 'blob:']);
    assert.deepEqual(directives.get('connect-src'), [
      "'self'",
      'https://raw.githubusercontent.com',
      'https://cdn.jsdelivr.net',
    ]);
    assert.deepEqual(directives.get('frame-src'), ['https://www.youtube.com']);
    assert.deepEqual(directives.get('object-src'), ["'none'"]);
    assert.deepEqual(directives.get('base-uri'), ["'self'"]);
    assert.deepEqual(directives.get('frame-ancestors'), ["'none'"]);
    assert.deepEqual(directives.get('form-action'), ["'self'"]);

    for (const token of directives.get('script-src')) {
      assert.equal(["'unsafe-inline'", "'unsafe-eval'", '*'].includes(token), false);
    }
    for (const name of ['frame-src', 'img-src', 'media-src']) {
      assert.equal(directives.get(name).includes('*'), false);
    }

    const addHeaderCount = (nginxConf.match(/^\s*add_header\s+/gm) || []).length;
    assert.equal(addHeaderCount, 5);
  });

  test('nginx.conf proxies /api/ to backend without stripping /api prefix', () => {
    const nginxConf = fs.readFileSync(path.join(frontendRoot, 'nginx.conf'), 'utf8');
    const assertSecureProxyBlock = (block, label) => {
      assert.match(block, /^\s*proxy_pass\s+http:\/\/backend:8080;\s*$/m, label);
      assert.equal(/proxy_pass\s+http:\/\/backend:8080\/;/.test(block), false, label);
      assert.match(block, /^\s*proxy_set_header\s+Host\s+\$host;\s*$/m, label);
      assert.match(block, /^\s*proxy_set_header\s+X-Real-IP\s+\$remote_addr;\s*$/m, label);
      assert.match(
        block,
        /^\s*proxy_set_header\s+X-Forwarded-For\s+\$remote_addr;\s*$/m,
        label
      );
      assert.equal(/\$proxy_add_x_forwarded_for/.test(block), false, label);
      assert.match(block, /^\s*proxy_set_header\s+X-Forwarded-Proto\s+\$scheme;\s*$/m, label);
      assert.equal(/^\s*add_header\s+/m.test(block), false, `${label} must not override add_header`);
    };

    const uploadLocationMatch = nginxConf.match(
      /location\s+=\s+\/api\/shadowing\/videos\/import-file\s*\{([\s\S]*?)\n\s*\}/
    );
    assert.ok(uploadLocationMatch, 'Expected exact location block for subtitle upload');
    assertSecureProxyBlock(uploadLocationMatch[1], 'upload location');
    assert.match(uploadLocationMatch[1], /^\s*client_max_body_size\s+3m;\s*$/m);

    const longRunningLocationMatch = nginxConf.match(
      /location\s+~\s+\^\/api\/shadowing\/videos\/\(\?:import\|\[0-9\]\+\/translate\)\$\s*\{([\s\S]*?)\n\s*\}/
    );
    assert.ok(
      longRunningLocationMatch,
      'Expected regex location block for shadowing import/translate'
    );
    assertSecureProxyBlock(longRunningLocationMatch[1], 'long-running location');
    assert.match(longRunningLocationMatch[1], /^\s*proxy_read_timeout\s+180s;\s*$/m);
    assert.match(longRunningLocationMatch[1], /^\s*proxy_send_timeout\s+180s;\s*$/m);
    assert.equal(/client_max_body_size/.test(longRunningLocationMatch[1]), false);

    const apiLocationMatch = nginxConf.match(/location\s+\/api\/\s*\{([\s\S]*?)\n\s*\}/);
    assert.ok(apiLocationMatch, 'Expected location /api/ block in nginx.conf');

    const apiBlock = apiLocationMatch[1];
    assertSecureProxyBlock(apiBlock, 'default /api/ location');
    assert.equal(/client_max_body_size/.test(apiBlock), false);
    assert.equal(/proxy_read_timeout/.test(apiBlock), false);
  });

  test('.gitignore excludes .env and .env.* files while preserving .env.example (P3.2)', () => {
    const gitignore = fs.readFileSync(path.join(frontendRoot, '.gitignore'), 'utf8');
    const lines = gitignore.split(/\r?\n/).map((line) => line.trim());
    assert.equal(lines.includes('.env'), true);
    assert.equal(lines.includes('.env.*'), true);
    assert.equal(lines.includes('!.env.example'), true);
  });

  test('.dockerignore excludes node_modules, dist, .env files, and .git', () => {
    const dockerignorePath = path.join(frontendRoot, '.dockerignore');
    assert.equal(fs.existsSync(dockerignorePath), true, 'frontend/.dockerignore must exist');
    const lines = fs
      .readFileSync(dockerignorePath, 'utf8')
      .split(/\r?\n/)
      .map((line) => line.trim());
    assert.equal(lines.includes('node_modules/'), true);
    assert.equal(lines.includes('dist/'), true);
    assert.equal(lines.includes('.env'), true);
    assert.equal(lines.includes('.env.*'), true);
    assert.equal(lines.includes('.git/'), true);
  });
});

