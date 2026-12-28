---
id: hypersnapbridge-49b5a631-rotate-signer-before-migrating
format: 2
title: 'Bridged SNAP can''t be claimed once the bridge''s one key takes real code'
status: confirmed
severity: HIGH
justification: 'Holders can''t make the key vouch; if it takes real code, new claims stop, and only that key can sign a fix first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  name: HypersnapBridge
  code: verified
  code_url: https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code
  proxy_of: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  copies: 2
  family: 5fe4b0da0d53f256e93e305a83b3813e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16799
impact: funds-locked
unfixed: third-party
action: 'Sign a new key in with rotateOwner, or an upgrade, before the current key''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 194
  has: if (digest.recover(ownerSig) != ownerAddress) revert BadOwnerSignature();
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 229
  has: function rotateOwner
  says: rotateOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: ownerAddress()(address)
  is: '0x32d1550efcf63edd8f570b8418ac7c21fc6785e8'
  says: The signer it keeps in storage is 0x32d1550efcf63edd8f570b8418ac7c21fc6785e8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x32d1550efcf63edd8f570b8418ac7c21fc6785e8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xfe64bd03e1f5b9fe0d1491ce4a2ec19c325c2a8f1feeacb27646411dc5d0e82a'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: "who-sends"
  source: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  file: "src/HypersnapBridge.sol"
  lines: [173, 182]
  has: "external whenNotPaused {"
  says: "claim has no gate on its sender"
  for:
  - what
  - justification
  - notes
- id: "claim-tx"
  tx: "0x721397c4ab20e74594fd1c8c73a7d3eba58f897edad1a078d505c22328f9ee1d"
  to: "0x49b5a631f54927c0007232844f06fe18cbf69786"
  ok: true
  says: "an account other than the key sent a claim, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "only-mint"
  source: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  file: "src/HypersnapBridge.sol"
  line: 218
  has: "_mint(recipient, amount);"
  says: "claim is where locked SNAP is paid out, by a mint"
  for:
  - what
  - justification
  - notes
- id: "last-root"
  source: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  file: "src/HypersnapBridge.sol"
  lines: [198, 202]
  has: "revert RootMismatch();"
  says: "without a new signature only the last accepted root counts"
  for:
  - what
  - justification
  - notes
- id: "rotate-auth"
  source: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  file: "src/HypersnapBridge.sol"
  line: 243
  has: "authDigest.recover(authorizationSig) != ownerAddress"
  says: "a new key needs the current key's signature"
  for:
  - what
  - justification
  - notes
- id: "upgrade-auth"
  source: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  file: "src/HypersnapBridge.sol"
  line: 286
  has: "digest.recover(ownerSig) != ownerAddress"
  says: "an upgrade needs the current key's signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2bde8-f984-75f4-bfa1-181262737cc4, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers to stored ownerAddress with no ERC-1271; rotateOwner/upgrade need current key, signer 0x32d1\u202685e8 has no code."
  claims: "f252bb20779b85eb1f4820a7b0cbb7876e02377a777af865da22bd2870db1d4e"
related: []
---

## What happens

SNAP locked on the Hypersnap chain is claimed here on a list one key signs with ECDSA. If that key's account takes real code, no newer list passes, so later locks can't be claimed; new keys and upgrades need its signature too. Claimants can't make it vouch; a 7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [rotateOwner](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) changes the signer.
- The signer at the block is [0x32d1…85e8](https://etherscan.io/address/0x32d1550efcf63edd8f570b8418ac7c21fc6785e8), an account without code.

## Reviewer notes

### Mechanism

claim (src/HypersnapBridge.sol, line 173) recovers a signer on line 194 and tests it on line 194 against the signer it keeps in storage (ownerAddress() returns 0x32d1550efcf63edd8f570b8418ac7c21fc6785e8). Neither isValidSignature selector is in the code, so that account is never asked. rotateOwner (src/HypersnapBridge.sol, line 229) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. claim takes any sender, and holders bring the signed root; claims under the last accepted root still pass. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH, like bridgeimplementation-3ee18b22: others' funds would lock for good, and only an upgrade or a new key that the same key signs first prevents it. The contract describes the key as shared by a validator set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function still runs: it last recovered a signature on record on 2026-11-17, the day before the block, recovering 0x32d1…85e8; 16,799 transactions called the address in the 90 days before the block. 3 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: #6034: the line on whether the signed function can still run now says what the record shows.
