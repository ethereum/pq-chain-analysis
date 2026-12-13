---
id: multichainwalletmaster-bd0d691d-rotate-signer-before-migrating
format: 2
title: Multisig wallet signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the wallet can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  name: MultichainWalletMaster
  code: verified
  code_url: https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code
  proxy_of: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  copies: 26
  family: 77ac903a4032a5b00599ff37ed2ea64e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer's key with setSigner, through a signed execute, before moving that signer's account to
  real code.
evidence_level: source
checks:
- id: execverify
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  line: 99
  has: address[] memory found = verifySignatures(transactionHash, v, r, s);
  says: execute runs a call only after verifySignatures accepts the signatures
  for:
  - action
  - what
- id: ecdsa
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  line: 160
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 161
  - 163
  has: if (signaturesNeeded == 0 || signaturesNeeded > r.length) {
  says: a recovered address without stored power, or needing more signatures than given, reverts
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  line: 198
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: setSigner sets a signer's power, guarded by authorized
  for:
  - action
  - evidence-3
  - justification
- id: authorized
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  line: 220
  has: if (signers(msg.sender) != 1) revert Multisig_UnauthorizedSender(msg.sender);
  says: only a caller with power 1 may call setSigner
  for:
  - action
  - evidence-3
  - justification
- id: selfsigner
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 178
  - 179
  has: if (signer == address(this)){
  says: the wallet itself counts as a power-1 signer, so a signed execute can call setSigner
  for:
  - action
  - evidence-3
- id: count
  call: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  fn: signerCount()(uint16)
  is: 3
  says: the wallet has three signers at the block
  for:
  - what
- id: nonce
  call: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  fn: nextNonce()(uint128)
  is: 170141183460469231731687303715884105729
  says: 'the highest nonce used is zero: no signed call has been executed'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: pw1
  call: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  fn: signers(address)(uint8)
  args:
  - '0xfdab03993c94580b225dcbf4dfd42f4e81223a6a'
  is: 2
  says: this signer needs a second signature
  for:
  - evidence-2
- id: pw2
  call: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  fn: signers(address)(uint8)
  args:
  - '0xa24658354bedbf85c85d70a8ffde8c6cc67136fd'
  is: 2
  says: this signer needs a second signature
  for:
  - evidence-2
- id: pw3
  call: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  fn: signers(address)(uint8)
  args:
  - '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: 1
  says: this signer signs alone
  for:
  - evidence-2
- id: deleg
  code: '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: delegation
  says: the power-1 signer holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - what
- id: create
  tx: '0x1421c9e9a199c9eae152c4d2187fd0b100d6402f63f69b2fad645613eff0e767'
  to: '0xfed81dace77c0d11cace61304ec60efcd04379a9'
  ok: true
  says: the transaction that created and initialized the wallet succeeded
  for:
  - evidence-2
- id: log1
  logs: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  topic: '0x7f00bf87056fc9622b70d830cce34aa24d6c12881ebbc71d3bf22d0c5ae295b7'
  from: 25769490
  to: 25769490
  has: fdab03993c94580b225dcbf4dfd42f4e81223a6a
  says: the creation block set signer 0xfdab03993c94580b225dcbf4dfd42f4e81223a6a
  for:
  - evidence-2
- id: log2
  logs: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  topic: '0x7f00bf87056fc9622b70d830cce34aa24d6c12881ebbc71d3bf22d0c5ae295b7'
  from: 25769490
  to: 25769490
  has: a24658354bedbf85c85d70a8ffde8c6cc67136fd
  says: the creation block set signer 0xa24658354bedbf85c85d70a8ffde8c6cc67136fd
  for:
  - evidence-2
- id: log3
  logs: '0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2'
  topic: '0x7f00bf87056fc9622b70d830cce34aa24d6c12881ebbc71d3bf22d0c5ae295b7'
  from: 25769490
  to: 25769490
  has: 4651e7d54bd93b6acee700d9ec1e7dc382cf0772
  says: the creation block set signer 0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd0d691d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aktionariat MultichainWalletMaster clone: execute needs ECDSA signatures of stored signers; setSigner
    replaces a key through a signed execute or the power-1 signer; INFORMATIONAL PQ-17. Copy 0xa3be8358 added as
    its own row. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute runs only after verifySignatures recovers stored signers with ecrecover (MultiSigWallet.sol 97-99, 160); setSigner, guarded by authorized, replaces a signer via a signed execute or the power-1 signer"
  claims: "dff2b5f9d9743eddef00bd7fb9a76bd39b2829aed79243d1ac750acc67e49c4a"
related: []
---

## What happens

This wallet runs a call only when its stored signers sign it with ECDSA; at the block it has three signers, holds no ETH and has never executed a signed call. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code) recovers each signature with ecrecover and refuses an address the wallet does not list as a signer.
- The wallet was [created](https://etherscan.io/tx/0x1421c9e9a199c9eae152c4d2187fd0b100d6402f63f69b2fad645613eff0e767) with three signers: two that need a second signature and one that signs alone.
- [setSigner](https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code) sets a signer's power when the wallet itself, through a signed execute, or a signer that signs alone calls it.

## Reviewer notes

### Mechanism

The address is a minimal clone of MultichainWalletMaster. execute (MultiSigWallet.sol line 97) hashes the call and calls verifySignatures (line 99), which recovers each signature with ecrecover (line 160) and reverts unless the recovered address has a stored power between 1 and the number of signatures (lines 161-163). A power of 1 signs alone; a power of 2 needs a second signature. setSigner (line 198) is guarded by authorized (line 220): the caller must have power 1, and the wallet itself counts as power 1 (lines 178-179), so a signed execute to the wallet can call setSigner. At the block the signers are 0xfdab03993c94580b225dcbf4dfd42f4e81223a6a (power 2, no code), 0xa24658354bedbf85c85d70a8ffde8c6cc67136fd (power 2, no code) and 0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772 (power 1, an EIP-7702 delegation). The nonce register is unused (nextNonce is 2^127 + 1), so no signed call has been executed. The power-1 signer can call setSigner directly even after its account takes real code, because authorized checks msg.sender, so it could add a new key then; the power-2 signers cannot, and need the others to replace them.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifySignatures has none (lines 159-166).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards the available gas, and the scanner found no gas constant for this code.
- Ruled out: the family's replay 0x67c3aad996a8e2878f6497da0bb604104976fee77c37a227a4d18cf358751a96 calls another copy, 0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee, not this address; it is not cited.
- Ruled out: a direct call that does the same as execute: only setSigner can be called directly, by a power-1 signer, so the signed path is not a shortcut beside a direct one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
