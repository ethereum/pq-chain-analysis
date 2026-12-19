---
id: multichainwalletmaster-a3be8358-rotate-signer-before-migrating
format: 2
title: Share-token multisig signers must rotate keys before moving to real code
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
  address: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  name: MultichainWalletMaster
  project: aktionariat
  code: verified
  code_url: https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code
  proxy_of: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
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
- id: team
  source: '0xa1476fa9f176b21ce11dd7730f65effc3f469b98'
  file: contracts/multisig/Nonce.sol
  line: 6
  has: Copyright (c) 2022 Aktionariat AG (aktionariat.com)
  says: the verified source names Aktionariat as its author
  for:
  - project
- id: count
  call: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  fn: signerCount()(uint16)
  is: 3
  says: the wallet has three signers at the block
  for:
  - notes
- id: nonce
  call: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  fn: nextNonce()(uint128)
  is: '170141183460469231731687303715884105802'
  says: 'the highest nonce used is 73: signed calls have been executed'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
  - whose
- id: own1
  call: '0x30db17899c247193e2943da3b640df1af8ff26f4'
  fn: owner()(address)
  is: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  says: the wallet owns the share token
  for:
  - what
  - whose
- id: tokname
  call: '0x30db17899c247193e2943da3b640df1af8ff26f4'
  fn: name()(string)
  is: Licorn Group SA Shares SHA
  says: the token is the Licorn Group SA share token
  for:
  - what
- id: own2
  call: '0xa19e7a69a67299481a609db3ebc4d8be4af9b04c'
  fn: owner()(address)
  is: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  says: the wallet owns the brokerbot that trades the share token
  for:
  - what
  - whose
- id: bottoken
  call: '0xa19e7a69a67299481a609db3ebc4d8be4af9b04c'
  fn: token()(address)
  is: '0x30db17899c247193e2943da3b640df1af8ff26f4'
  says: the brokerbot trades this share token
  for:
  - notes
- id: pw1
  call: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  fn: signers(address)(uint8)
  args:
  - '0xffb6088ef41ac585dda97f2bdb1c55b21755e589'
  is: 2
  says: this signer needs a second signature
  for:
  - evidence-2
- id: pw2
  call: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  fn: signers(address)(uint8)
  args:
  - '0xf504fabbc6770b313f6419ce8f8daa8666deee6e'
  is: 2
  says: this signer needs a second signature
  for:
  - evidence-2
- id: pw3
  call: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  fn: signers(address)(uint8)
  args:
  - '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: 1
  says: this signer signs alone
  for:
  - notes
- id: deleg
  code: '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: delegation
  says: the power-1 signer holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - what
- id: code1
  code: '0xffb6088ef41ac585dda97f2bdb1c55b21755e589'
  is: empty
  says: this signer has no code
  for:
  - notes
- id: code2
  code: '0xf504fabbc6770b313f6419ce8f8daa8666deee6e'
  is: empty
  says: this signer has no code
  for:
  - notes
- id: usetx
  tx: '0x67c3aad996a8e2878f6497da0bb604104976fee77c37a227a4d18cf358751a96'
  to: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  ok: true
  says: a signed execute to this wallet succeeded
  for:
  - evidence-2
- id: uselog1
  logs: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  topic: '0x64ada3f9bcd41ebd407b399dc401184273a19bc294825172626af05a15c95d25'
  from: 26398586
  to: 26398586
  has: ffb6088ef41ac585dda97f2bdb1c55b21755e589
  says: the Transacted event names signer 0xffb6088ef41ac585dda97f2bdb1c55b21755e589
  for:
  - evidence-2
- id: uselog2
  logs: '0xa3be8358e55bf0cf5d0736dedbdb31eb14b2daee'
  topic: '0x64ada3f9bcd41ebd407b399dc401184273a19bc294825172626af05a15c95d25'
  from: 26398586
  to: 26398586
  has: f504fabbc6770b313f6419ce8f8daa8666deee6e
  says: the Transacted event names signer 0xf504fabbc6770b313f6419ce8f8daa8666deee6e
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3be8358, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aktionariat multisig clone: calls need stored signers'' ECDSA signatures; setSigner replaces
    a key. PQ-17 migration notice, INFORMATIONAL (was LOW): breaks only if the key holder moves its account to real
    code; the key can be replaced first. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each signature with ecrecover and refuses non-signers, no ERC-1271 path, setSigner reachable; a signed call ran here"
  claims: "09c19a81d2d2fc5e704bf5438b496c85ddb5cdd1b039d30dfb307a28eca76ee9"
related: []
---

## What happens

This wallet runs a call only when its stored signers sign it with ECDSA; it owns the Licorn Group SA share token and its brokerbot, and holds no ETH. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code) recovers each signature with ecrecover and refuses an address the wallet does not list as a signer.
- A [signed call](https://etherscan.io/tx/0x67c3aad996a8e2878f6497da0bb604104976fee77c37a227a4d18cf358751a96) ran with signatures of two signers that each need a second signature.
- [setSigner](https://etherscan.io/address/0xa1476fa9f176b21ce11dd7730f65effc3f469b98#code) sets a signer's power when the wallet itself, through a signed execute, or a signer that signs alone calls it.

## Reviewer notes

### Mechanism

The address is a minimal clone of MultichainWalletMaster. execute (MultiSigWallet.sol line 97) hashes the call and calls verifySignatures (line 99), which recovers each signature with ecrecover (line 160) and reverts unless the recovered address has a stored power between 1 and the number of signatures (lines 161-163). setSigner (line 198) is guarded by authorized (line 220): the caller must have power 1, and the wallet itself counts as power 1 (lines 178-179), so a signed execute to the wallet can call setSigner. signerCount is 3; the three signers set at creation (tx 0x864b5abc..., block 25,769,492) still hold their powers at the block: 0xf504fabbc6770b313f6419ce8f8daa8666deee6e (2, no code), 0xffb6088ef41ac585dda97f2bdb1c55b21755e589 (2, no code) and 0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772 (1, an EIP-7702 delegation). nextNonce is 2^127 + 74, so the highest nonce used is 73. The wallet is owner() of the Licorn Group SA Shares SHA token 0x30db17899c247193e2943da3b640df1af8ff26f4 and of the brokerbot 0xa19e7a69a67299481a609db3ebc4d8be4af9b04c; the cited transaction called the brokerbot's notifyTradeAndTransfer. If a power-2 signer moves to real code, the other power-2 signer with the power-1 signer, or the power-1 signer alone, still sign. The power-1 signer can call setSigner directly even after its account takes real code, because authorized checks msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifySignatures has none (lines 159-166).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards the available gas.
- Ruled out: the family's replay 0x67c3...1a96 is not in the study's replay record; the transaction is cited only as a real use of the signed path, not as a failure.
- Ruled out: the copy 0xbd0d691d2784975d7c3cd9f12e37c7b3fb2027c2 has its own card; this card is about this address alone, which is initialized, has three signers and has executed signed calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
