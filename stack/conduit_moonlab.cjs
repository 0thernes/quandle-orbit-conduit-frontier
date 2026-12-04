// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Classical 6-Qubit Moonlab WASM State-Vector Simulation of Quandle Yang-Baxter Braiding
// for Q_3 (4-state conduit algebra) and Height-3 Orbit-Series Twins (Q6A vs Q6B).
//
// HONEST LABELLING:
//   * Runs unmodified vendored tsotchke/moonlab v1.2.1 WASM (MIT) as a CLASSICAL CPU
//     state-vector simulator under Node.js. NO quantum hardware is used; strictly
//     OUTSIDE the Lean 4.35.0 formal proof trust base ("numerical_approximation").
//   * Deterministic state seeds use verbatim 64-bit integer mixers from tsotchke/quantum_rng
//     (NOT quantum randomness).
//
// Run: node stack/conduit_moonlab.cjs
'use strict';

const path = require('node:path');
const fs = require('node:fs');

const ROOT = path.join(__dirname, '..');
const MOONLAB_JS = path.join(ROOT, 'third_party', 'moonlab', 'moonlab.js');
const OUT_JSON = path.join(ROOT, 'results', 'moonlab_conduit_report.json');
const TOL = 1e-12;
const N_STATES = 500;

// Verbatim MIT Tsotchke deterministic 64-bit integer mixer (twin of stack/conduit_qrng.c)
const MASK = (1n << 64n) - 1n;
const QRNG_FINE_STRUCTURE = 0x7297352743776A1Bn;
const QRNG_PLANCK = 0x6955927086495225n;
const QRNG_GOLDEN_RATIO = 0x9E3779B97F4A7C15n;
const QRNG_SQRT2 = 0x6A09E667F3BCC908n;
const QRNG_HEISENBERG = 0xC13FA9A902A6328Fn;
const QRNG_SCHRODINGER = 0x91E10DA5C79E7B1Dn;
const QRNG_PAULI_X = 0x4C957F2D8A1E6B3Cn;
const QRNG_PAULI_Y = 0xD3E99E3B6C1A4F78n;
const QRNG_PAULI_Z = 0x8F142FC07892A5B6n;

function splitmix64(x) {
  x ^= x >> 30n;
  x = (x * 0xbf58476d1ce4e5b9n) & MASK;
  x ^= x >> 27n;
  x = (x * 0x94d049bb133111ebn) & MASK;
  x ^= x >> 31n;
  x = (x * QRNG_HEISENBERG) & MASK;
  x ^= x >> 29n;
  return x;
}
function hadamardMix(x) {
  x = splitmix64(x);
  x ^= (QRNG_PAULI_X * (x >> 12n)) & MASK;
  x = (x * QRNG_FINE_STRUCTURE) & MASK;
  x ^= (QRNG_PAULI_Y * (x >> 25n)) & MASK;
  x = (x * QRNG_PLANCK) & MASK;
  x ^= (QRNG_PAULI_Z * (x >> 27n)) & MASK;
  x = (x * QRNG_SCHRODINGER) & MASK;
  x ^= x >> 13n;
  return x;
}
function absorbSeed(bytes) {
  const len = BigInt(bytes.length);
  let h = QRNG_SQRT2 ^ splitmix64((len + QRNG_GOLDEN_RATIO) & MASK);
  for (const b of bytes) {
    h ^= (BigInt(b) + QRNG_GOLDEN_RATIO + ((h << 6n) & MASK) + (h >> 2n)) & MASK;
    h = hadamardMix(h);
  }
  return h ^ splitmix64(len);
}
function le64(seed) {
  const out = [];
  let s = BigInt(seed) & MASK;
  for (let i = 0; i < 8; i++) { out.push(Number(s & 0xFFn)); s >>= 8n; }
  return out;
}
class CounterStream {
  constructor(seed) { this.S = absorbSeed(le64(seed)); this.i = 0n; }
  next() {
    this.i += 1n;
    return hadamardMix((this.S + this.i * QRNG_GOLDEN_RATIO) & MASK);
  }
  unit() { return Number(this.next() >> 11n) / 9007199254740992; }
  signed() { return 2 * this.unit() - 1; }
}
const hex16 = (x) => x.toString(16).padStart(16, '0');

// Exact Lean-verified right-quandle tables
const Q3 = [
  [0, 0, 1, 1],
  [1, 1, 0, 0],
  [3, 3, 2, 2],
  [2, 2, 3, 3],
];
const Q3_TAMPERED = [
  [0, 0, 0, 1], // breaks right self-distributivity
  [1, 1, 0, 0],
  [3, 3, 2, 2],
  [2, 2, 3, 3],
];
const Q6A = [
  [0, 0, 1, 1, 2, 3],
  [1, 1, 0, 0, 3, 2],
  [3, 3, 2, 2, 0, 1],
  [2, 2, 3, 3, 1, 0],
  [5, 5, 5, 5, 4, 4],
  [4, 4, 4, 4, 5, 5],
];
const Q6B = [
  [0, 0, 1, 1, 2, 3],
  [1, 1, 0, 0, 3, 2],
  [3, 3, 2, 2, 1, 0],
  [2, 2, 3, 3, 0, 1],
  [5, 5, 5, 5, 4, 4],
  [4, 4, 4, 4, 5, 5],
];

// Right-quandle Yang-Baxter braid operator: R|x, y> = |y, x * y>
function applyR12_4(tbl, ampsIn) {
  const out = Array.from({ length: 64 }, () => [0.0, 0.0]);
  for (let x = 0; x < 4; x++) {
    for (let y = 0; y < 4; y++) {
      const nx = y, ny = tbl[x][y];
      for (let z = 0; z < 4; z++) {
        const src = (x << 4) | (y << 2) | z;
        const dst = (nx << 4) | (ny << 2) | z;
        out[dst][0] += ampsIn[src][0];
        out[dst][1] += ampsIn[src][1];
      }
    }
  }
  return out;
}
function applyR23_4(tbl, ampsIn) {
  const out = Array.from({ length: 64 }, () => [0.0, 0.0]);
  for (let x = 0; x < 4; x++) {
    for (let y = 0; y < 4; y++) {
      for (let z = 0; z < 4; z++) {
        const ny = z, nz = tbl[y][z];
        const src = (x << 4) | (y << 2) | z;
        const dst = (x << 4) | (ny << 2) | nz;
        out[dst][0] += ampsIn[src][0];
        out[dst][1] += ampsIn[src][1];
      }
    }
  }
  return out;
}

// Controlled braid gate U_Q |x, y> = |x * y, y> on 6x6 = 36-dim subspace of 6-qubit C^64
function applyControlled6(tbl, ampsIn) {
  const out = Array.from({ length: 64 }, () => [0.0, 0.0]);
  for (let x = 0; x < 6; x++) {
    for (let y = 0; y < 6; y++) {
      const src = x * 6 + y;
      const dst = tbl[x][y] * 6 + y;
      out[dst][0] += ampsIn[src][0];
      out[dst][1] += ampsIn[src][1];
    }
  }
  for (let k = 36; k < 64; k++) {
    out[k][0] = ampsIn[k][0];
    out[k][1] = ampsIn[k][1];
  }
  return out;
}

// Full 3-strand QYBE check on 6-level qudit (6^3 = 216 states, exact complex L2 check)
function verifyQ6Qybe(tbl, seed) {
  const rng = new CounterStream(seed);
  let maxErr = 0.0;
  const apply12 = (st) => {
    const o = Array.from({ length: 216 }, () => [0.0, 0.0]);
    for (let x = 0; x < 6; x++) for (let y = 0; y < 6; y++) {
      const nx = y, ny = tbl[x][y];
      for (let z = 0; z < 6; z++) {
        const s = (x * 6 + y) * 6 + z;
        const d = (nx * 6 + ny) * 6 + z;
        o[d][0] += st[s][0]; o[d][1] += st[s][1];
      }
    }
    return o;
  };
  const apply23 = (st) => {
    const o = Array.from({ length: 216 }, () => [0.0, 0.0]);
    for (let x = 0; x < 6; x++) for (let y = 0; y < 6; y++) for (let z = 0; z < 6; z++) {
      const ny = z, nz = tbl[y][z];
      const s = (x * 6 + y) * 6 + z;
      const d = (x * 6 + ny) * 6 + nz;
      o[d][0] += st[s][0]; o[d][1] += st[s][1];
    }
    return o;
  };
  for (let t = 0; t < 100; t++) {
    const st = Array.from({ length: 216 }, () => [rng.signed(), rng.signed()]);
    let n2 = 0.0;
    for (const [r, i] of st) n2 += r * r + i * i;
    const inv = 1.0 / Math.sqrt(n2);
    for (const v of st) { v[0] *= inv; v[1] *= inv; }
    const lhs = apply12(apply23(apply12(st)));
    const rhs = apply23(apply12(apply23(st)));
    let d2 = 0.0;
    for (let k = 0; k < 216; k++) {
      const dr = lhs[k][0] - rhs[k][0], di = lhs[k][1] - rhs[k][1];
      d2 += dr * dr + di * di;
    }
    maxErr = Math.max(maxErr, Math.sqrt(d2));
  }
  return maxErr;
}

// Compute bipartite purity Tr(rho_A^2) of register A (dim 6) in C^6 (x) C^6 embedded in 64-dim state
function purity6(amps) {
  let p = 0.0;
  for (let a = 0; a < 6; a++) {
    for (let b = 0; b < 6; b++) {
      let re = 0.0, im = 0.0;
      for (let y = 0; y < 6; y++) {
        const va = amps[a * 6 + y];
        const vb = amps[b * 6 + y];
        re += va[0] * vb[0] + va[1] * vb[1];
        im += va[1] * vb[0] - va[0] * vb[1];
      }
      p += re * re + im * im;
    }
  }
  return p;
}

(async () => {
  let failures = 0;
  const check = (name, ok, detail) => {
    if (!ok) failures++;
    console.log(`[moonlab] ${ok ? 'PASS' : 'FAIL'}  ${name}${detail ? ' (' + detail + ')' : ''}`);
  };

  console.log('[moonlab] Classical 6-qubit Moonlab WASM simulation (NO quantum hardware; numerical_approximation).');

  const katStream = new CounterStream(2026);
  const first5 = Array.from({ length: 5 }, () => hex16(katStream.next()));

  const factory = require(MOONLAB_JS);
  const M = await factory({});
  const STATE_BYTES = 256;

  function newState6() {
    const p = M._malloc(STATE_BYTES);
    M.HEAPU8.fill(0, p, p + STATE_BYTES);
    const rc = M._quantum_state_init(p, 6);
    if (rc !== 0) throw new Error('quantum_state_init(6) rc=' + rc);
    return p;
  }
  const dimOf = (p) => M.HEAPU32[(p + 4) >> 2];
  const ampPtr = (p) => M.HEAPU32[(p + 8) >> 2];

  function writeAmps64(p, amps) {
    const a = ampPtr(p) >> 3;
    for (let k = 0; k < 64; k++) {
      M.HEAPF64[a + 2 * k] = amps[k][0];
      M.HEAPF64[a + 2 * k + 1] = amps[k][1];
    }
  }
  function readAmps64(p) {
    const a = ampPtr(p) >> 3;
    const out = new Array(64);
    for (let k = 0; k < 64; k++) {
      out[k] = [M.HEAPF64[a + 2 * k], M.HEAPF64[a + 2 * k + 1]];
    }
    return out;
  }
  function l2Dist(pa, pb) {
    const a = ampPtr(pa) >> 3, b = ampPtr(pb) >> 3;
    let s = 0.0;
    for (let k = 0; k < 64; k++) {
      const dr = M.HEAPF64[a + 2 * k] - M.HEAPF64[b + 2 * k];
      const di = M.HEAPF64[a + 2 * k + 1] - M.HEAPF64[b + 2 * k + 1];
      s += dr * dr + di * di;
    }
    return Math.sqrt(s);
  }
  function fidelity(pa, pb) {
    const a = ampPtr(pa) >> 3, b = ampPtr(pb) >> 3;
    let re = 0.0, im = 0.0;
    for (let k = 0; k < 64; k++) {
      const ar = M.HEAPF64[a + 2 * k], ai = M.HEAPF64[a + 2 * k + 1];
      const br = M.HEAPF64[b + 2 * k], bi = M.HEAPF64[b + 2 * k + 1];
      re += ar * br + ai * bi;
      im += ar * bi - ai * br;
    }
    return re * re + im * im;
  }

  const pIn = newState6();
  const pLhs = newState6();
  const pRhs = newState6();
  check('Moonlab 6-qubit state dimension == 64', dimOf(pIn) === 64);

  // 1. Q_3 full 64-dim QYBE verification across 500 states + tampered negative control
  const rng = new CounterStream(2026);
  let maxQybeQ3 = 0.0;
  let maxTamperQ3 = 0.0;
  for (let s = 0; s < N_STATES; s++) {
    const raw = Array.from({ length: 64 }, () => [rng.signed(), rng.signed()]);
    writeAmps64(pIn, raw);
    M._quantum_state_normalize(pIn);
    const psi = readAmps64(pIn);

    writeAmps64(pLhs, applyR12_4(Q3, applyR23_4(Q3, applyR12_4(Q3, psi))));
    writeAmps64(pRhs, applyR23_4(Q3, applyR12_4(Q3, applyR23_4(Q3, psi))));
    maxQybeQ3 = Math.max(maxQybeQ3, l2Dist(pLhs, pRhs));

    if (s < 20) {
      writeAmps64(pLhs, applyR12_4(Q3_TAMPERED, applyR23_4(Q3_TAMPERED, applyR12_4(Q3_TAMPERED, psi))));
      writeAmps64(pRhs, applyR23_4(Q3_TAMPERED, applyR12_4(Q3_TAMPERED, applyR23_4(Q3_TAMPERED, psi))));
      maxTamperQ3 = Math.max(maxTamperQ3, l2Dist(pLhs, pRhs));
    }
  }
  check(`Q_3 6-qubit QYBE error < 1e-12 (${N_STATES} states)`, maxQybeQ3 < TOL, `max=${maxQybeQ3.toExponential(2)}`);
  check('Tampered non-quandle breaks QYBE strictly (> 0.1)', maxTamperQ3 > 0.1, `max=${maxTamperQ3.toFixed(4)}`);

  // 2. Q6A and Q6B full 216-dim 3-strand QYBE checks
  const q6aQybeErr = verifyQ6Qybe(Q6A, 3001);
  const q6bQybeErr = verifyQ6Qybe(Q6B, 3002);
  check('Q6A 3-strand QYBE error < 1e-12', q6aQybeErr < TOL, `max=${q6aQybeErr.toExponential(2)}`);
  check('Q6B 3-strand QYBE error < 1e-12', q6bQybeErr < TOL, `max=${q6bQybeErr.toExponential(2)}`);

  // 3. Pre-Registered H2: Moonlab 6-qubit separation of height-3 twins Q6A vs Q6B
  //    (a) Exact 2-step braid return fidelity F_2(Q) = |<psi | U_Q^2 | psi>|^2 on |0,4>
  //    (b) 64-seed random product-state ensemble (seeds 1000..1063) measuring U_Q^2 return
  //        fidelity and bipartite entanglement purity Tr(rho_A^2) after U_Q^2!
  const basis04 = Array.from({ length: 64 }, () => [0.0, 0.0]);
  basis04[0 * 6 + 4] = [1.0, 0.0];
  writeAmps64(pIn, basis04);
  writeAmps64(pLhs, applyControlled6(Q6A, applyControlled6(Q6A, basis04)));
  writeAmps64(pRhs, applyControlled6(Q6B, applyControlled6(Q6B, basis04)));
  const fidA04 = fidelity(pIn, pLhs);
  const fidB04 = fidelity(pIn, pRhs);
  check('H2 basis |0,4>: U_Q6A^2 return fidelity == 1.0', Math.abs(fidA04 - 1.0) < TOL, `F_A=${fidA04.toFixed(6)}`);
  check('H2 basis |0,4>: U_Q6B^2 return fidelity == 0.0 (orthogonal separation!)', Math.abs(fidB04) < TOL, `F_B=${fidB04.toFixed(6)}`);

  const seedResults = [];
  for (let seed = 1000; seed < 1064; seed++) {
    const srng = new CounterStream(seed);
    // Random separable 2-qudit state |a> (x) |b> in C^6 (x) C^6
    const va = Array.from({ length: 6 }, () => [srng.signed(), srng.signed()]);
    const vb = Array.from({ length: 6 }, () => [srng.signed(), srng.signed()]);
    const sep = Array.from({ length: 64 }, () => [0.0, 0.0]);
    for (let x = 0; x < 6; x++) {
      for (let y = 0; y < 6; y++) {
        sep[x * 6 + y] = [
          va[x][0] * vb[y][0] - va[x][1] * vb[y][1],
          va[x][0] * vb[y][1] + va[x][1] * vb[y][0],
        ];
      }
    }
    writeAmps64(pIn, sep);
    M._quantum_state_normalize(pIn);
    const psi = readAmps64(pIn);

    const a2 = applyControlled6(Q6A, applyControlled6(Q6A, psi));
    const b2 = applyControlled6(Q6B, applyControlled6(Q6B, psi));
    writeAmps64(pLhs, a2);
    writeAmps64(pRhs, b2);
    const fa = fidelity(pIn, pLhs);
    const fb = fidelity(pIn, pRhs);
    const pa = purity6(a2);
    const pb = purity6(b2);
    seedResults.push({ seed, fid_q6a: fa, fid_q6b: fb, purity_q6a: pa, purity_q6b: pb });
  }

  const meanFidA = seedResults.reduce((s, r) => s + r.fid_q6a, 0) / seedResults.length;
  const meanFidB = seedResults.reduce((s, r) => s + r.fid_q6b, 0) / seedResults.length;
  const meanPurA = seedResults.reduce((s, r) => s + r.purity_q6a, 0) / seedResults.length;
  const meanPurB = seedResults.reduce((s, r) => s + r.purity_q6b, 0) / seedResults.length;

  check('H2 64-seed ensemble: Q6A stays separable (purity=1.0) while Q6B entangles (purity < 0.90)',
    Math.abs(meanPurA - 1.0) < TOL && meanPurB < 0.90,
    `purA=${meanPurA.toFixed(6)}, purB=${meanPurB.toFixed(6)}, fidA=${meanFidA.toFixed(6)}, fidB=${meanFidB.toFixed(6)}`);

  const report = {
    engine: 'moonlab-wasm-v1.2.1',
    classification: 'numerical_approximation',
    honest_label: 'Classical 6-qubit CPU state-vector simulation (NO quantum hardware; outside Lean trust base)',
    qubits: 6,
    dimension: 64,
    q3_states_tested: N_STATES,
    q3_max_qybe_l2_err: maxQybeQ3,
    q3_tampered_max_l2_err: maxTamperQ3,
    q6a_qybe_l2_err: q6aQybeErr,
    q6b_qybe_l2_err: q6bQybeErr,
    h2_basis04_fid_q6a: fidA04,
    h2_basis04_fid_q6b: fidB04,
    h2_ensemble_seeds: 64,
    h2_mean_fid_q6a: meanFidA,
    h2_mean_fid_q6b: meanFidB,
    h2_mean_purity_q6a: meanPurA,
    h2_mean_purity_q6b: meanPurB,
    h2_per_seed: seedResults,
    mixer_seed: 2026,
    mixer_first5: first5,
    all_passed: failures === 0,
  };
  fs.mkdirSync(path.dirname(OUT_JSON), { recursive: true });
  fs.writeFileSync(OUT_JSON, JSON.stringify(report, null, 2) + '\n', 'utf8');
  console.log(`[moonlab] Wrote ${OUT_JSON} (all_passed=${failures === 0})`);
  process.exit(failures === 0 ? 0 : 1);
})();
