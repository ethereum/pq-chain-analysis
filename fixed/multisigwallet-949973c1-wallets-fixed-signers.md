---
id: multisigwallet-949973c1-wallets-fixed-signers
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
  address: '0x949973c1c43ac65343b1c78ab9e1368d5fafe904'
  name: MultisigWallet
  code: verified
  code_url: https://etherscan.io/address/0x503d31acbcc0afdec7f1a3881a39fb167dad8634#code
  proxy_of: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  copies: 14
  family: 122cbca81e55c3ea1b751dee44424e7f
  upgradeable: 'no'
value:
  usd: 0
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
- id: onlysigner
  source: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  file: src/MultisigWallet.sol
  line: 39
  has: if (!multisigWalletFactory.isSigner(address(this), msg.sender)) {
  says: the caller must be a signer
  for:
  - what
- id: recipient
  source: '0x503d31acbcc0afdec7f1a3881a39fb167dad8634'
  file: src/MultisigWallet.sol
  line: 86
  has: if (!multisigWalletFactory.isSigner(address(this), recipient_)) {
  says: withdrawals go only to a signer
  for:
  - action
- id: factory
  call: '0x949973c1c43ac65343b1c78ab9e1368d5fafe904'
  fn: multisigWalletFactory()(address)
  args: []
  is: '0x98a8b6598c3726e3cfc6280c670695ff896fa6b9'
  says: the wallet takes its signers from this factory
  for:
  - justification
  - what
- id: threshold
  call: '0x949973c1c43ac65343b1c78ab9e1368d5fafe904'
  fn: getSignerThreshold()(uint256)
  args: []
  is: '2'
  says: two signatures are required
  for:
  - action
  - what
- id: signers
  call: '0x949973c1c43ac65343b1c78ab9e1368d5fafe904'
  fn: getSigners()(address[])
  args: []
  is:
  - '0x379fa46A71733edF025EE559F238919D4353c170'
  - '0x3B3fB9cAEECC2f6EDc90C0912d3FbEA51996Ba0e'
  - '0xa6c2FF0d322986984fBfdAf0A6672D0D64F4d1f8'
  says: the wallet has three signers
  for:
  - action
  - what
- id: s1
  code: '0x379fa46a71733edf025ee559f238919d4353c170'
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
  code: '0xa6c2ff0d322986984fbfdaf0a6672d0d64f4d1f8'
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
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x949973c1c43ac65343b1c78ab9e1368d5fafe904'
  is: '0'
  says: the wallet holds no ETH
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
  note: "tools/verify_card.py, another model, from --prepare: Source lines 311-321 and factory selector checks settle it: ECDSA 2-of-3 over fixed signers, no replace path, no ERC-1271 or owner route in MultisigWallet.sol."
  claims: "c0d3fbc949eac11fd878136efedfc85e14f331ad2ff2a96d66307b56e231d000"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and one of them sends the transaction (onlySigner checks msg.sender, not a signature, src/MultisigWallet.sol:38-44); it first calls each migrated signer's wallet, which vouches for the signature _validateSignatures recovers with ECDSA.recover (line 311) and counts by isSigner (line 317). Recipients are signers (line 86) and native value leaves by sendValue with all gas (line 102), so nothing else locks."
related: []
---

## What happens

This 2-of-3 wallet pays out only when two of its signers sign with ECDSA; a signer must also send the call. A signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); signers cannot be changed, so two such signers lock it. It holds no ETH.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x503d31acbcc0afdec7f1a3881a39fb167dad8634#code) recovers each signature with ECDSA and counts those of registered signers up to the threshold.

## Reviewer notes

### Mechanism

withdrawToken, withdrawNFT721, withdrawNFT1155 and withdrawBatchNFT1155 (MultisigWallet.sol) require the caller to be a signer (line 39) and the recipient to be a signer (line 86), then call _validateSignatures (lines 302-329): each signature is recovered with OpenZeppelin ECDSA (line 311) and counted when the factory's isSigner says so (line 317), until the threshold (line 320). The caller's own call does not count as an approval. Signers and threshold live in the factory 0x98a8b659...; its runtime code holds no selector to add, remove, set or update signers and it is not an EIP-1967 proxy. The wallet is a 45-byte clone of the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: PQ-19: onlySigner only gates the caller; the threshold counts only recovered signatures (lines 310-328).
- Ruled out: An ERC-1271 path: _validateSignatures has none (lines 302-329).
- Ruled out: Other copies: this card covers this address alone; its factory, signers and holdings differ from the parent's card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
