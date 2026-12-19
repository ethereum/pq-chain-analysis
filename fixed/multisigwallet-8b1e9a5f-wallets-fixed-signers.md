---
id: multisigwallet-8b1e9a5f-wallets-fixed-signers
format: 2
title: Threshold multisig wallet whose fixed signers lock it if two take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer moving to real code stops counting; nothing can replace a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  name: MultisigWallet
  code: verified
  code_url: https://etherscan.io/address/0x503d31acbcc0afdec7f1a3881a39fb167dad8634#code
  proxy_of: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  copies: 14
  family: 122cbca81e55c3ea1b751dee44424e7f
  upgradeable: 'no'
value:
  usd: 234256
  basis: held
activity: {}
impact: funds-locked
action: Withdraw the wallet's assets to a signer before a second signer moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  file: src/MultisigWallet.sol
  line: 311
  has: address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  file: src/MultisigWallet.sol
  lines:
  - 317
  - 321
  has: if (validSignatures == signerThreshold) {
  says: recovered registered signers are counted up to the threshold
  for:
  - evidence-1
  - justification
  - what
- id: factory
  call: '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  fn: multisigWalletFactory()(address)
  args: []
  is: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  says: the wallet reads its signers from this factory
  for:
  - notes
- id: clone
  code: '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  is: contract
  bytes: 45
  says: the wallet is a 45-byte minimal clone
  for:
  - notes
- id: threshold
  call: '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  fn: getSignerThreshold()(uint256)
  args: []
  is: '2'
  says: two signatures are required
  for:
  - action
  - what
- id: signers
  call: '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  fn: getSigners()(address[])
  args: []
  is:
  - '0x14ada8a2872eae5525fcfe2a7c4379b26cedbf3e'
  - '0x3b3fb9caeecc2f6edc90c0912d3fbea51996ba0e'
  - '0x498405d5f11cd35ac1c47c9a7b4746419afdb8a9'
  says: the wallet has three signers
  for:
  - action
  - what
- id: s1
  code: '0x14ada8a2872eae5525fcfe2a7c4379b26cedbf3e'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: s2
  code: '0x3b3fb9caeecc2f6edc90c0912d3fbea51996ba0e'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: s3
  code: '0x498405d5f11cd35ac1c47c9a7b4746419afdb8a9'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: no-add
  selector: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  fn: addSigner(address,address)
  absent: true
  says: the factory has no addSigner
  for:
  - justification
  - what
- id: no-remove
  selector: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  fn: removeSigner(address,address)
  absent: true
  says: the factory has no removeSigner
  for:
  - justification
  - what
- id: no-set
  selector: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  fn: setSigners(address,address[])
  absent: true
  says: the factory has no setSigners
  for:
  - justification
  - what
- id: no-update
  selector: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  fn: updateSigners(address,address[],uint256)
  absent: true
  says: the factory has no updateSigners
  for:
  - justification
  - what
- id: fac-noproxy
  storage: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the factory has no EIP-1967 implementation slot set
  for:
  - what
- id: xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b1e9a5f6ba7496948d6d2902938188d2cb2a6c1'
  is: '61544088'
  says: the wallet holds 61544088 units of XAUt
  for:
  - what
- id: xaut-dec
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: decimals()(uint8)
  args: []
  is: '6'
  says: XAUt has 6 decimals
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals need two ECDSA signatures from fixed signers (MultisigWallet.sol:311-321); factory has no add/remove/replace selector, so no other path exists."
  claims: "ad86660cc12f369d6dc9dabd0ab188356e3723dcc179312f7941e7bfdadbe060"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This 2-of-3 wallet pays out only when two signers sign with ECDSA. A signer whose account takes real code stops counting (EIP-7702 delegations still work); signers cannot be replaced, so two such signers lock it. It holds 61.5 XAUt (tokenized gold).

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x503d31acbcc0afdec7f1a3881a39fb167dad8634#code) recovers each signature with ECDSA and counts those of registered signers up to the threshold.

## Reviewer notes

### Mechanism

The wallet is a 45-byte clone of the verified MultisigWallet; its factory 0x98a8b659… holds the signer list and threshold. withdrawToken and the NFT withdrawals (MultisigWallet.sol) go through _validateSignatures (lines 302-329): each signature is recovered with OpenZeppelin ECDSA (line 311) and counted when the factory's isSigner says so (line 317), until the threshold is met (line 320). The factory's dispatch table has the same 15 selectors as the factory of the parent card and none that adds, removes or replaces a signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: PQ-19: the caller's own call does not count as an approval; only recovered signatures count (lines 310-328).
- Ruled out: An ERC-1271 path: _validateSignatures has none (lines 302-329).
- Ruled out: A signer setter: no add/remove/set/update selector in the factory, which is not an EIP-1967 proxy.
- Ruled out: Other copies: this card covers this address, with its own factory, signers and holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
