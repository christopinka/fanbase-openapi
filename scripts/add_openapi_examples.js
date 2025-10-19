#!/usr/bin/env node
const fs = require('fs');
const path = require('path');

const OPENAPI = path.resolve(__dirname, '..', 'openapi.json');
const STAR_NAMES = [
  'Sirius', 'Vega', 'Altair', 'Deneb', 'Rigel', 'Betelgeuse', 'Orion', 'Polaris'
];

function load() {
  return JSON.parse(fs.readFileSync(OPENAPI, 'utf8'));
}

function save(doc) {
  fs.writeFileSync(OPENAPI, JSON.stringify(doc, null, 2), 'utf8');
}

function getComponent(doc, name) {
  return doc.components && doc.components.schemas && doc.components.schemas[name];
}

function generateFromSchema(schema, doc, seed = 1) {
  if (!schema) return null;
  if (schema.example) return schema.example;
  if (schema.$ref) {
    const ref = schema.$ref.replace('#/components/schemas/', '');
    const comp = getComponent(doc, ref);
    if (comp) return generateFromSchema(comp, doc, seed);
    return {};
  }
  if (schema.type === 'array') {
    const item = generateFromSchema(schema.items, doc, seed);
    return Array.isArray(item) ? item : [Object.assign({}, item, { id: seed }), Object.assign({}, item, { id: seed + 1 })];
  }
  if (schema.type === 'object' || schema.properties) {
    const obj = {};
    const props = schema.properties || {};
    Object.keys(props).forEach((k) => {
      const p = props[k];
      if (p.example !== undefined) {
        obj[k] = p.example;
        return;
      }
      // prefer non-null union types (e.g., ["string","null"]) to avoid nulls in examples
      let pType = p.type;
      if (Array.isArray(pType)) {
        const nonNull = pType.find(t => t !== 'null');
        pType = nonNull || pType[0];
      }
      const t = pType || (p.$ref ? 'object' : 'string');
      if (t === 'integer' || t === 'number') {
        if (k === 'id') obj[k] = seed;
        else obj[k] = (p.default !== undefined && p.default !== null && !Number.isNaN(Number(p.default))) ? Number(p.default) : seed;
      } else if (t === 'string') {
        if (/date|time|created_at|updated_at/i.test(k)) obj[k] = '2025-10-19T00:00:00Z';
        else if (/email/i.test(k)) obj[k] = `${STAR_NAMES[seed % STAR_NAMES.length].toLowerCase()}@example.com`;
        else if (/url|image|banner|avatar/i.test(k)) obj[k] = `https://example.com/${STAR_NAMES[seed % STAR_NAMES.length].toLowerCase()}.jpg`;
        else if (/title|name|product|username|coupon|event|description|desc|message|domain|page|path/i.test(k)) {
          const name = STAR_NAMES[seed % STAR_NAMES.length];
          obj[k] = `${name} ${k.replace(/[_-]/g, ' ')}`.trim();
        } else {
          // avoid null defaults: if default is null-like, synthesize a value
          const def = (p.default === null || p.default === 'null') ? undefined : p.default;
          obj[k] = def !== undefined ? def : `${STAR_NAMES[seed % STAR_NAMES.length]}-${seed}`;
        }
      } else if (t === 'boolean') {
        obj[k] = p.default !== undefined ? Boolean(p.default) : true;
      } else {
        obj[k] = null;
      }
    });
    return obj;
  }
  // fallback
  if (schema.type === 'string') return `${STAR_NAMES[seed % STAR_NAMES.length]}-${seed}`;
  if (schema.type === 'integer' || schema.type === 'number') return seed;
  return null;
}

function generateMinimal(schema, doc, seed = 1) {
  if (!schema) return null;
  // resolve $ref
  if (schema.$ref) {
    const refName = schema.$ref.replace('#/components/schemas/', '');
    const comp = getComponent(doc, refName);
    if (comp) return generateMinimal(comp, doc, seed);
  }
  if (schema.type === 'array') {
    const item = generateMinimal(schema.items, doc, seed) || generateFromSchema(schema.items, doc, seed);
    return item ? [item] : [];
  }
  const target = schema.properties ? schema : (schema.$ref ? getComponent(doc, schema.$ref.replace('#/components/schemas/', '')) : schema);
  const result = {};
  const required = (target && target.required) || [];
  const props = (target && target.properties) || {};
  if (required.length === 0) {
    // fallback: pick first property
    const first = Object.keys(props)[0];
    if (first) result[first] = generateFromSchema(props[first], doc, seed);
    return result;
  }
  required.forEach((k) => {
    const p = props[k];
    if (!p) return;
    result[k] = generateFromSchema(p, doc, seed);
  });
  return result;
}

          
function main() {
  const doc = load();
  // cleanup old example keys that we no longer use
  const removedKeys = ['starry-minimal', 'starry-example'];
  Object.keys(doc.paths || {}).forEach((pp) => {
    Object.keys(doc.paths[pp] || {}).forEach((mm) => {
      const op = doc.paths[pp][mm];
      if (!op.responses) return;
      Object.keys(op.responses).forEach((status) => {
        const resp = op.responses[status];
        if (!resp || !resp.content) return;
        const appJson = resp.content['application/json'];
        if (!appJson || !appJson.examples) return;
        removedKeys.forEach((k) => delete appJson.examples[k]);
      });
    });
  });
  const paths = doc.paths || {};
  let seq = 1;
  Object.keys(paths).forEach((p) => {
    const methods = paths[p];
    Object.keys(methods).forEach((m) => {
      const op = methods[m];
      if (!op.responses) return;
      Object.keys(op.responses).forEach((status) => {
        const resp = op.responses[status];
        if (!resp || !resp.content) return;
        const appJson = resp.content['application/json'];
        if (!appJson || !appJson.schema) return;
        const schema = appJson.schema;
        // Determine if array or single
        let exampleValue;
        if (schema.type === 'array' || (schema.items && schema.items.$ref)) {
          // prefer items $ref example
          const items = schema.items || {};
          let itemExample = null;
          if (items.$ref) {
            const refName = items.$ref.replace('#/components/schemas/', '');
            const comp = getComponent(doc, refName);
            if (comp && comp.example) itemExample = comp.example;
            else itemExample = generateFromSchema(items, doc, seq);
          } else {
            itemExample = generateFromSchema(items, doc, seq);
          }
          exampleValue = [ itemExample, (typeof itemExample === 'object') ? Object.assign({}, itemExample, { id: (itemExample.id ? itemExample.id + 1 : seq + 1) }) : itemExample ];
        } else if (schema.$ref) {
          const refName = schema.$ref.replace('#/components/schemas/', '');
          const comp = getComponent(doc, refName);
          if (comp && comp.example) exampleValue = comp.example;
          else exampleValue = generateFromSchema(schema, doc, seq);
        } else {
          exampleValue = generateFromSchema(schema, doc, seq);
        }

        // Attach examples under content
        appJson.examples = appJson.examples || {};
        // Only keep starry-full and starry-empty
        appJson.examples['starry-full'] = { value: exampleValue };
        appJson.examples['starry-empty'] = { value: (schema.type === 'array' ? [] : null) };

        // If this response is an error (4xx or 5xx), attach multiple starry error example variants
        const statusCode = Number(status);
        if (statusCode >= 400) {
          appJson.examples['starry-error-not-found'] = appJson.examples['starry-error-not-found'] || {
            summary: 'Not Found (starry)',
            description: 'A resource could not be found (star-themed message).',
            value: {
              error: { code: 404, message: 'Starry not found', detail: `The requested resource at ${p} was not found.` },
              timestamp: new Date().toISOString()
            }
          };
          appJson.examples['starry-error-validation'] = appJson.examples['starry-error-validation'] || {
            summary: 'Validation Error (starry)',
            description: 'Validation failed for the input payload.',
            value: {
              error: { code: 422, message: 'Starry validation error', detail: 'One or more fields failed validation.' },
              errors: [ { field: 'title', message: 'Title must not be empty' } ],
              timestamp: new Date().toISOString()
            }
          };
          appJson.examples['starry-error-server'] = appJson.examples['starry-error-server'] || {
            summary: 'Server Error (starry)',
            description: 'An unexpected server error occurred.',
            value: {
              error: { code: 500, message: 'Starry internal server error', detail: `A server-side issue occurred while processing ${p} ${m.toUpperCase()}` },
              timestamp: new Date().toISOString()
            }
          };
        }

        seq += 1;
      });
      // Ensure any 4xx/5xx responses have application/json content with a starry-error example
      Object.keys(op.responses).forEach((status) => {
        const statusCode = Number(status);
        if (statusCode >= 400) {
          const resp = op.responses[status] || {};
          resp.content = resp.content || {};
          resp.content['application/json'] = resp.content['application/json'] || { examples: {} };
          resp.content['application/json'].examples = resp.content['application/json'].examples || {};
          // add a simple generic error example
          if (!resp.content['application/json'].examples['starry-error']) {
            resp.content['application/json'].examples['starry-error'] = {
              value: {
                error: {
                  code: statusCode,
                  message: `Starry error (${statusCode})`,
                  detail: `A cosmic error occurred while accessing ${p} ${m.toUpperCase()}`
                },
                timestamp: new Date().toISOString()
              }
            };
          }

          // add multiple more specific error variants
          resp.content['application/json'].examples['starry-error-not-found'] = resp.content['application/json'].examples['starry-error-not-found'] || {
            summary: 'Not Found (starry)',
            description: 'The requested resource was not found.',
            value: {
              error: { code: 404, message: 'Starry not found', detail: `The requested resource at ${p} was not found.` },
              timestamp: new Date().toISOString()
            }
          };

          resp.content['application/json'].examples['starry-error-validation'] = resp.content['application/json'].examples['starry-error-validation'] || {
            summary: 'Validation Error (starry)',
            description: 'Input validation failed for the request.',
            value: {
              error: { code: 422, message: 'Starry validation error', detail: 'One or more fields failed validation.' },
              errors: [ { field: 'title', message: 'Title must not be empty' } ],
              timestamp: new Date().toISOString()
            }
          };

          resp.content['application/json'].examples['starry-error-server'] = resp.content['application/json'].examples['starry-error-server'] || {
            summary: 'Server Error (starry)',
            description: 'Unexpected server-side error.',
            value: {
              error: { code: 500, message: 'Starry internal server error', detail: `A server-side issue occurred while processing ${p} ${m.toUpperCase()}` },
              timestamp: new Date().toISOString()
            }
          };
          // assign back in case op.responses[status] was undefined object reference
          op.responses[status] = resp;
        }
      });
    });
  });
  save(doc);
  console.log('openapi.json updated with path response examples.');
}

main();
