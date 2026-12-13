---
id: contract-048f625c-bn254-dispute-key-proof
format: 2
title: This dispute contract opens complaints by a BN254 key's scalar
status: candidate
severity: LOW
justification: Dormant (no order exists); the complaint opens for a scalar matching its BN254 key; what that allows is open.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0x048f625cd6823ca979ea4c889b7927b6b3341690"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x048f625cd6823ca979ea4c889b7927b6b3341690#code
  proxy_of: "0xd2184b50c627b860feb21d1319be26b6bbe84c0b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Upgrade the dispute contract to seal answers with a key exchange that does not rest on BN254 discrete logs.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2184b50c627b860feb21d1319be26b6bbe84c0b'
  says: 'the proxy''s EIP-1967 slot names the dispute implementation 0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  for: [what]
- id: admin-slot
  storage: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: 'the proxy''s admin slot names 0x42166ee1, which can upgrade it'
  for: [action]
- id: sel-open-seat
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '639a0ce382'
  says: the dispatcher carries 0x9a0ce382, the entry a seat opens its own answered complaint with
  for: [what, evidence-2]
- id: sel-open-anyone
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '63afd86264'
  says: 'the dispatcher carries 0xafd86264, the entry anyone opens a named seat''s answered complaint with'
  for: [what, evidence-2]
- id: sel-answer
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '6365cb256c'
  says: 'the dispatcher carries 0x65cb256c, the buyer''s direct answer'
  for: [what]
- id: sel-complain
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '6331987ee3'
  says: 'the dispatcher carries 0x31987ee3, a seat''s direct complaint'
  for: [what]
- id: sel-complain-sig
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '634ca3b384'
  says: 'the dispatcher carries 0x4ca3b384, a seat''s signed complaint'
  for: [notes]
- id: sel-answer-sig
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '630d16f18d'
  says: 'the dispatcher carries 0x0d16f18d, the buyer''s signed answer'
  for: [notes]
- id: complaint-log
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '6044358252606435602083015260018060a01b0316917ff1110075fd9e7cbfd09a146381dcf81dcdd08f9a0dc3da3be5413e9210388559604060043593a4'
  says: a complaint logs the two coordinates of its key from calldata, so the key is public
  for: [what, notes]
- id: ecmul-g1
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '60018252602082019260028452604083015260408260608160075afa'
  says: multiplies the generator (1, 2) by a scalar with the ecMul precompile 0x07
  for: [what, evidence-1]
- id: ecmul-point
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '60405192835260208301938452604083015260408260608160075afa'
  says: a second ecMul call multiplies a given point by a scalar
  for: [what, evidence-1]
- id: unseal
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '5190201860405160208101907fca0b0a075c15d57c641be2c68c56d1134d6ebdc25219a4ac5e0f7e2a07a5aece'
  says: 'hashes the product point, XORs the hash with the answer''s word, and hashes the result under a fixed tag'
  for: [what, evidence-1]
- id: curve-eq
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '7f30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47600381838181819609090891800914'
  says: tests y*y = x*x*x + 3 modulo the BN254 field prime (MULMOD, ADDMOD), the on-curve test of a key
  for: [notes]
- id: no-pairing
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '60085afa'
  absent: true
  says: no call to the pairing precompile 0x08 appears (the ecMul calls are built as 60075afa)
  for: [notes]
- id: rev-ecmul
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '466c6f6f724b6579733a2065634d756c206661696c6564'
  says: 'the ecMul failure revert reads FloorKeys: ecMul failed'
  for: [evidence-1]
- id: rev-keys
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '466c6f6f723a206e6f742074686520636f6d706c61696e742773206b657973'
  says: 'the mismatch revert reads Floor: not the complaint''''s keys'
  for: [evidence-2]
- id: rev-secret
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '74119b1bdbdc8e881b9bdd081149dcc81cd958dc995d'
  says: 'the derived-key revert reads Floor: not E''''s secret'
  for: [evidence-2]
- id: rev-curve
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: '466c6f6f723a206e6f742061206b6579206f6e20746865206375727665'
  says: keys that fail the on-curve test are refused
  for: [notes]
- id: open-anyone
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  data: '0xafd86264000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005ea17c139df0efee0f766bc0204762b774362e4ded88953a39ce849a8a7fa163fa901e0559bacb160664764a357af8a9fe70baa9258e0b959273ffc5718c6d4cc7c17072b2ed3bb8d759a5325f477629386cb6fc6ecb801bd76983a6b86abffe078168ada6cd130dd52017bb54bfa19377aadfe3bf05d18f41b77809f7f60d4af9ec5cd0f1ba88bef5135a038e08efa20a2656d19fda1c7261779ed8aab8ec2f9e30000000000000000000000000000000000000000000000000000000000000005'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d": {"code": "0x5f3560e01c63035cbc7914601a5761014060425f396101405ff35b7f035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc795f5260205ffd00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f443ff17a07b853f0e6768a647c58e36bf04821ab7c244a41cc5ca632ca6c2080000000000000000000000000000000000000000000000000000000000000000"}, "0x048f625cd6823ca979ea4c889b7927b6b3341690": {"stateDiff": {"0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d8": "0x00000000000000000000000000000000000000006c000000000000006bffff00", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d9": "0xaab0deb25ec376ed221831305414fcf77cf52e61a272b9aaa03c458ed18027de", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7da": "0x245e9f65fec563db74859274ca4e9f83fdacf71e141d6654032dc54834e91f52"}}}
  is: '0x'
  says: an unrelated caller who shows the scalar of the complaints key opens it; a matching answer ends without a call to the book
  for: [what, evidence-2, justification, notes]
- id: open-wrong-secret
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  data: '0xafd86264000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005ea17c139df0efee0f766bc0204762b774362e4ded88953a39ce849a8a7fa163fa901e0559bacb160664764a357af8a9fe70baa9258e0b959273ffc5718c6d4cc7c17072b2ed3bb8d759a5325f477629386cb6fc6ecb801bd76983a6b86abffe078168ada6cd130dd52017bb54bfa19377aadfe3bf05d18f41b77809f7f60d4af9ec5cd0f1ba88bef5135a038e08efa20a2656d19fda1c7261779ed8aab8ec2f9e30000000000000000000000000000000000000000000000000000000000000006'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d": {"code": "0x5f3560e01c63035cbc7914601a5761014060425f396101405ff35b7f035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc795f5260205ffd00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f443ff17a07b853f0e6768a647c58e36bf04821ab7c244a41cc5ca632ca6c2080000000000000000000000000000000000000000000000000000000000000000"}, "0x048f625cd6823ca979ea4c889b7927b6b3341690": {"stateDiff": {"0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d8": "0x00000000000000000000000000000000000000006c000000000000006bffff00", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d9": "0xaab0deb25ec376ed221831305414fcf77cf52e61a272b9aaa03c458ed18027de", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7da": "0x245e9f65fec563db74859274ca4e9f83fdacf71e141d6654032dc54834e91f52"}}}
  reverts_with: 'Floor: not E'
  says: 'any other scalar is refused, so only the one scalar behind the complaint''s key opens it'
  for: [what, evidence-2, justification]
- id: answer-not-buyer
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  data: '0x65cb256c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005ea17072b2ed3bb8d759a5325f477629386cb6fc6ecb801bd76983a6b86abffe078168ada6cd130dd52017bb54bfa19377aadfe3bf05d18f41b77809f7f60d4af9ec5cd0f1ba88bef5135a038e08efa20a2656d19fda1c7261779ed8aab8ec2f9e3'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d": {"code": "0x5f3560e01c63035cbc7914601a5761014060425f396101405ff35b7f035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc795f5260205ffd00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f443ff17a07b853f0e6768a647c58e36bf04821ab7c244a41cc5ca632ca6c2080000000000000000000000000000000000000000000000000000000000000000"}, "0x048f625cd6823ca979ea4c889b7927b6b3341690": {"stateDiff": {"0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d8": "0x000000000000000000000000000000000000000000000000000000006bffff00", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d9": "0xaab0deb25ec376ed221831305414fcf77cf52e61a272b9aaa03c458ed18027de", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7da": "0x245e9f65fec563db74859274ca4e9f83fdacf71e141d6654032dc54834e91f52"}}}
  is: '0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d'
  reverts_with: 'Floor: not the buyer'
  says: '0x65cb256c, which stores the answer''s point and word, takes only the order''s buyer as caller'
  for: [what, notes]
- id: lapse
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  data: '0x182d5116000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005ea'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d": {"code": "0x5f3560e01c63035cbc7914601a5761014060425f396101405ff35b7f035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc795f5260205ffd00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f443ff17a07b853f0e6768a647c58e36bf04821ab7c244a41cc5ca632ca6c2080000000000000000000000000000000000000000000000000000000000000000"}, "0x048f625cd6823ca979ea4c889b7927b6b3341690": {"stateDiff": {"0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d8": "0x000000000000000000000000000000000000000000000000000000006b18caaf", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7d9": "0xaab0deb25ec376ed221831305414fcf77cf52e61a272b9aaa03c458ed18027de", "0xb8e70a64d72108fbce4f41350ffc3f0b7895fc75c61a02a80e394d0704ccc7da": "0x245e9f65fec563db74859274ca4e9f83fdacf71e141d6654032dc54834e91f52"}}}
  is: '0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d'
  reverts_with: '0x035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79035cbc79'
  says: 0x182d5116 reports a complaint left unanswered once its window lapses, to the same book entry, for any caller
  for: [notes]
- id: floor
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  fn: floor()(address)
  is: '0x00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d'
  says: the dispute contract serves the order book 0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d
  for: [what, evidence-3]
- id: orders
  call: '0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d'
  fn: orderCount()(uint256)
  is: '0'
  says: that book holds no order, so nothing can be disputed yet
  for: [what, evidence-3, notes, justification]
- id: open-today
  call: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  data: '0xafd86264000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x00000000000000000000000006ab0e5c05144e0695204891bbffdf87bebaf4da'
  reverts_with: 'Floor: not in a run'
  says: on the real state an open is refused, since no order is in a run; the path is dormant
  for: [what, evidence-3, notes, justification]
- id: admin-key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: 'the admin contract''s key is 0x594aa03b'
  for: [action, notes]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [notes]
- id: admin-ended
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: ended()(bool)
  is: false
  says: 'the admin contract''s upgrade right has not ended'
  for: [action, notes]
- id: delay
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced upgrade waits 12 hours
  for: [notes]
sources:
- who: "skylenet:T-01a26a7b-7671-71b0-b089-03d463e89393"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every stated sentence copies a check's says; dormancy read: orderCount 0 (orders) and open-today reverts 'Floor: not in a run'; open-wrong-secret reverts 'not E's secret'."
  claims: "bfc3eaec8f8916cf97d0bdb4150933067cfb9fbbba412d07cc394cb95210bd9e"
related: [contract-048f625c-ecdsa-only-dispute-signature]
---

## What happens

An unrelated caller who shows the scalar of the complaint's key opens it; any other scalar is refused. The order book holds no order, so nothing can be disputed yet.

## Evidence

- [The implementation](https://etherscan.io/address/0xd2184b50c627b860feb21d1319be26b6bbe84c0b#code) multiplies the generator, then a given point, by a scalar with the ecMul precompile; hashes the product, XORs it with the answer's word, and hashes the result under a fixed tag.
- [The same code](https://etherscan.io/address/0xd2184b50c627b860feb21d1319be26b6bbe84c0b#code) an unrelated caller who shows the scalar of the complaint's key opens it; any other scalar is refused, so only that one scalar opens it.
- [The order book](https://etherscan.io/address/0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d#code) that this contract serves holds no order, so nothing can be disputed yet; an open on the real state is refused, since no order is in a run.

## Reviewer notes

### Mechanism

Unverified; read from the runtime bytecode of 0xd2184b50.

1. A seat complains (0x31987ee3, sel-complain; or 0x4ca3b384 signed) with a BN254 point E, tested on the curve (curve-eq, rev-curve); its coordinates are logged (complaint-log).
2. The buyer answers within a window (0x65cb256c, sel-answer; or 0x0d16f18d signed) with a point B and a word c; only the buyer may call the direct entry (answer-not-buyer).
3. The seat (0x9a0ce382, sel-open-seat) or anyone naming it (0xafd86264, sel-open-anyone) opens with a scalar: e·G=E is required (ecmul-g1); a wrong scalar or point mismatch reverts (open-wrong-secret, rev-secret, rev-keys). A second ecMul call runs (ecmul-point), then a hash chain under a fixed tag produces k (unseal). The complaint's own scalar opens without calling the book (open-anyone); an unanswered complaint, once its window lapses, calls the book (lapse). No pairing call appears (no-pairing).

What k is compared against is not read by any check (see Questions).

Dormant: orderCount() is 0 (orders); an open reverts (open-today), no order in a run. Admin 0x42166ee1 (key 0x594aa03b, no code; 12h delay) can upgrade it (admin-slot, admin-key, admin-ended, key-eoa, delay).

### Checks

- The override checks run the open path (open-anyone, open-wrong-secret, lapse): a stub book reverts on 0x035cbc79, else answers with one order.
- open-anyone: a call from 0xdead with a matching scalar passes; open-wrong-secret: another scalar reverts with 'Floor: not E'.

### Questions

What is k compared against, and what does opening it reveal or let someone do? Whether recovering e from E (a discrete log on BN254) is what produces a matching scalar is also not read by any check. `impact` stays empty; LOW rests on the dormant ground alone until this is answered.

### History

- 2026-12-12: scaffolded and judged from bytecode/override runs at block 26,610,000 (task #2117).
- 2026-12-12: #2164: re-read; dropped a byte-identity claim; added pairing/admin-delay checks.
- 2026-12-12: #2164 r2-r3: scrubbed unproven project names; dropped unchecked mapping-slot/order-word/book-call claims.
- 2026-12-12: #2164 r4-r5: removed "cannot change verdict"/"nothing taken"/"about 100 bits"/"k already revealed"; softened "600 seconds".
- 2026-12-12: #2164 r6: restated thesis to what differential checks read; removed "discrete log of E or B"; moved to Questions.
- 2026-12-12: #2164 r7: replaced "neither entry recovers a signature" with open-anyone/open-wrong-secret's own text; cited checks throughout.
- 2026-12-12: #2164 r8: deleted "e=5, B=7·G, k=0x11…11" (not in the override stateDiff); now says "a matching scalar".
- 2026-12-12: #2164 r9: dropped "multiplies the buyer's point"/"multiplies B by e": ecmul-point matches only a generic pattern.
- 2026-12-12: #2164 r10: rewrote What happens/Evidence to copy checks' own `says` text; dropped "verdict is reported to", "twice", "stored" (all unchecked).
