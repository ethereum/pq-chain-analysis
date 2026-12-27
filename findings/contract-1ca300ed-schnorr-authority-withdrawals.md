---
id: contract-1ca300ed-schnorr-authority-withdrawals
format: 2
title: A quantum computer could forge the keys this bridge vault trusts
status: confirmed
severity: CRITICAL
justification: "Two forgeable keys release every deposit; nobody can change the check, and deposits are open."
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take no deposits here; deploy a vault that checks post-quantum signatures and send users to it."
evidence_level: bytecode
checks:
- id: gx
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: order
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "7ffffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141"
  says: and the curve's order
  for: [what, evidence-1]
- id: ecrecover-call
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "600060018260001b601c"
  says: it calls ecrecover (address 1) with v = 28 after two products modulo the order, the shape of a Schnorr check through ecrecover
  for: [what, evidence-1]
- id: key-1
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: P()(uint256)
  is: "90841977081004710034242444071925075027860271726372431089536700057693345318756"
  says: it stores a public key's x-coordinate
  for: [what]
- id: key-2
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: G()(uint256)
  is: "23386960097686450990394661619982951474388828715514709110266339361199229105542"
  says: and a second one
  for: [what]
- id: operator-signature
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c6964207369676e6174757265"
  says: 'the code rejects a batch with "Vault: invalid signature"'
  for: [what, evidence-1, justification]
- id: guardian-signature
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c696420677561726469616e207369676e61747572"
  says: 'and with "Vault: invalid guardian signature", a second key'
  for: [what, evidence-1, justification]
- id: batch-sequence
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a2077726f6e672062617463682073657175656e6365"
  says: withdrawals come in numbered batches
  for: [what]
- id: key-handover
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c6964207075626c6963206b6579"
  says: keys are replaced by signed handovers whose public keys are checked
  for: [notes]
- id: batch-size
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "MAX_WITHDRAWALS_PER_BATCH()(uint256)"
  is: "64"
  says: a batch releases up to 64 withdrawals
  for: [evidence-2]
- id: chain
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "dexChainId()(uint256)"
  is: "51025"
  says: the vault serves chain 51025
  for: [what, evidence-2]
- id: legacy
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "legacyVault()(address)"
  is: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  says: its predecessor vault is 0x6f55d4fc
  for: [evidence-2, notes]
- id: no-proxy
  storage: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner
  for: [notes]
- id: verify-own
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  data: "0x3cdb2d6df01d6b9018ab421dd410404cb869072065522bf85734008f105cf385a023a80f72c2ddddb892de3f82c0306e1356721b420d13ed8dc5843f18130e2846cb9fbde90307065da09b57da2093dd7c5b60122214252e397a25487684924bd3ceb97b0000000000000000000000000000000000000000000000000000000000abcdef"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: its check 0x3cdb2d6d(key x, e, s, msg) accepts e = keccak(addr(kG), x, msg) mod n, s = k - e·key, for an own odd-y key
  for: [what, notes]
- id: verify-own-bad
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  data: "0x3cdb2d6df01d6b9018ab421dd410404cb869072065522bf85734008f105cf385a023a80f72c2ddddb892de3f82c0306e1356721b420d13ed8dc5843f18130e2846cb9fbde90307065da09b57da2093dd7c5b60122214252e397a25487684924bd3ceb97b0000000000000000000000000000000000000000000000000000000000abcdee"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: and refuses it with one bit of the message changed
  for: [what, notes]
- id: key-on-curve
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "60018060001b601b"
  says: the code also calls ecrecover with v = 27 and hash and s set to 1, the shape of a test that a key's x (as r) lies on secp256k1
  for: [notes]
- id: deposit
  selector: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "depositNative(string)"
  says: the vault takes ETH deposits from users
  for: [whose]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Schnorr-through-ecrecover check settled by verify-own/verify-own-bad calls; P()/G() stored x keys, operator and guardian signature reverts, no proxy, upgradeTo or owner on the node"
  claims: "612f8840db6a057d7bfe430e4a0e52be9fd107552deeb75fd9fab420d007e9a8"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 25 checks pass; the public Schnorr check accepts a valid signature and refuses a changed message, and the vault has no owner or upgrade."
  claims: "b93fdee4ca74fc5936864a587a8c08f0d693a6f93a91bd505022de8ae68d62f1"
related: []
---

## What happens

This vault holds deposits for chain 51025 and releases withdrawal batches signed by an operator key and a guardian key,
checked as Schnorr signatures on secp256k1 through the `ecrecover` precompile. A quantum computer could recover both
keys from their public keys and sign any withdrawal.

## Evidence

- [The code](https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code) calls `ecrecover` with
  secp256k1's order and generator as constants, and rejects a batch on an invalid operator or guardian signature.
- [The code](https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code) names chain 51025, batches of
  up to 64 withdrawals, and its predecessor vault `0x6f55d4fc`.

## Reviewer notes

### Mechanism

The code is unverified; its revert strings and decompiled code show a bridge vault: deposits of ETH and tokens,
withdrawals released in numbered batches (a domain, a target, a batch sequence, at most 64 per batch) on a signature
by the operator key and one by the guardian key (they must differ), key handovers in a signed chain whose new public
keys are checked against the curve order, public-key updates signed by both, rewards, and claims and sweeps from the
legacy vault. The signature check is Schnorr through `ecrecover`: it refuses a key whose x is zero, at least the
curve's order or the generator's x, computes two products modulo the order and calls `ecrecover` with v = 28
(close to Chainflip's KeyManager); a second `ecrecover` call takes a key's x as `r`. The scheme, settled by a
signature made off chain and accepted by the public check `0x3cdb2d6d(key x, e, s, message)`: keys are x-only with
odd y (v = 28); a signature is (e, s) with s = k - e·key and e = keccak256(address of k·G ‖ key x ‖ message) mod n;
`ecrecover(-x·s, 28, x, x·e)` returns the address of the nonce point k·G, which must hash back to e. Four internal
call sites reach this one check. A
quantum computer recovers both secrets from the public keys the vault stores and signs any batch, so the deposits it
holds can be taken; the handover path only moves to another secp256k1 key.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner, no upgrade function; holds nothing; `authorityNonce()` is 1;
  `P()` and `G()` return two valid secp256k1 x-coordinates (checked off chain).
- Use: created on 2026-12-08 by `0x481b82d3`; no transaction to it by block 26,592,325. Its predecessor `0x6f55d4fc`
  (created 2026-11-28 by the same deployer, live, with the same revert strings and no generator constant) is filed
  separately under task #465.
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).
- Fix: no `DELEGATECALL`, proxy slot or upgrade function, and every key it installs is a secp256k1 x checked by the
  one routine above: only a new vault changes the scheme. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. `depositNative` with 0.001 ETH from an
  unrelated sender succeeds (`eth_call`; a check cannot carry value).
- `ecrecover` returns the nonce point's address; its EIP-8151 effect is another issue. Who runs chain 51025 is not
  established.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the scheme settled with an own signature; `whose` set to users.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
