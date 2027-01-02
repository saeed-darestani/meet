'use strict';

// Clients may have no internet: css, js, fonts and models must come from public/vendor, never from a CDN.
// Fails when an upstream merge brings a CDN link back: add the file to scripts/download-vendor.sh.

const assert = require('assert');
const fs = require('fs');
const path = require('path');

const PUBLIC = path.join(__dirname, '../public');
const VENDOR = path.join(PUBLIC, 'vendor');

const sources = fs
    .readdirSync(PUBLIC, { recursive: true })
    .filter((file) => /\.(html|css|js)$/.test(file) && !file.startsWith('vendor' + path.sep))
    // Demo page for other sites: loads the API from the public MiroTalk server on purpose
    .filter((file) => file !== path.join('views', 'iframe.html'))
    .map((file) => ({ file, text: fs.readFileSync(path.join(PUBLIC, file), 'utf8') }));

const findAll = (regex) => sources.flatMap(({ file, text }) => (text.match(regex) || []).map((m) => `${file}: ${m}`));

describe('test-LocalVendor', () => {
    it('loads no script, stylesheet, font or model from a CDN', () => {
        const cdn =
            /https?:\/\/(cdn\.jsdelivr\.net|unpkg\.com|cdnjs\.cloudflare\.com|esm\.sh|fonts\.g\w+\.com|storage\.googleapis\.com|buttons\.github\.io)\/[^\s"'`]+/g;
        const tags =
            /<script[^>]*\ssrc="https?:[^"]+|<link[^>]*rel="stylesheet"[^>]*href="https?:[^"]+|@import url\('https?:[^']+/g;
        assert.deepStrictEqual([...findAll(cdn), ...findAll(tags)], []);
    });

    it('has every referenced vendor file', () => {
        // An upstream upgrade of a `const SOME_VERSION` needs its files too: put the constants in the paths
        const refs = sources.flatMap(({ text }) => {
            const constants = Object.fromEntries(
                [...text.matchAll(/const (\w+_VERSION) = '([^']+)'/g)].map((m) => [m[1], m[2]])
            );
            return [...text.matchAll(/["'`](?:\.\.)?\/vendor\/([^"'`]+)["'`]/g)]
                .map((m) => m[1].replace(/\$\{(\w+)\}/g, (match, name) => constants[name] || match))
                .map((ref) => ref.replace('/${file}', ''))
                .filter((ref) => !ref.includes('${'));
        });
        assert.ok(refs.length > 50);
        assert.deepStrictEqual(
            refs.filter((ref) => !fs.existsSync(path.join(VENDOR, ref))),
            []
        );
    });
});
