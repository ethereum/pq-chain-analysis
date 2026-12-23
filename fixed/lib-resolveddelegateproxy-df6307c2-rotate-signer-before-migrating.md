---
id: lib-resolveddelegateproxy-df6307c2-rotate-signer-before-migrating
format: 2
title: Bridge messenger's sequencer key must be rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Relays stop only if the sequencer's account takes real code, and the owner multisig can replace that
  key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75'
  name: Lib_ResolvedDelegateProxy
  code: verified
  code_url: https://etherscan.io/address/0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7#code
  proxy_of: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the NVM_Sequencer entry with setAddress before the sequencer's account takes real code.
evidence_level: source
checks:
- id: relay
  source: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  file: contracts/BL/messaging/BLCrossDomainMessenger.sol
  line: 205
  has: require(_verifyXDomainMessage(xDomainCalldata, _transaction, _receipt, _proof));
  says: relayMessage requires the message and its receipt to verify before calling the target
  for:
  - what
- id: verify
  source: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  file: contracts/BL/messaging/BLCrossDomainMessenger.sol
  line: 221
  has: (bool success, ) = _target.call(_message);
  says: after verification the messenger calls the message's target
  for:
  - what
- id: compare
  source: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  file: contracts/BL/messaging/BLCrossDomainMessenger.sol
  lines:
  - 339
  - 343
  has: if (resolve("NVM_Sequencer") != Lib_Receipt.recoverOperatorAddress(_receipt)) {
  says: the recovered receipt signer must equal the NVM_Sequencer entry, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  file: contracts/libraries/codec/Lib_Receipt.sol
  line: 31
  has: return keccak256(encoded).recover(_receipt.operatorSignature);
  says: the receipt signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: seq
  call: '0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75'
  fn: resolve(string)(address)
  args:
  - NVM_Sequencer
  is: '0x3221e133f1014f56814e4ae48bbdcdc6428405df'
  says: the sequencer the messenger trusts at the block
  for:
  - evidence-1
  - what
- id: seq-eoa
  code: '0x3221e133f1014f56814e4ae48bbdcdc6428405df'
  is: empty
  says: the sequencer's account has no code at the block
  for:
  - evidence-1
  - what
- id: rotate-guard
  call: '0x499f69ac5876dce11fcf16a74edfc738dbf7246b'
  fn: setAddress(string,address)
  args:
  - NVM_Sequencer
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot replace the sequencer entry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0x499f69ac5876dce11fcf16a74edfc738dbf7246b'
  data: '0x9b2ea4bd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000d4e564d5f53657175656e63657200000000000000000000000000000000000000'
  from: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  is: 0x
  says: the owner's setAddress("NVM_Sequencer", …) succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: am-owner
  call: '0x499f69ac5876dce11fcf16a74edfc738dbf7246b'
  fn: owner()(address)
  is: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  says: the address manager's owner
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: threshold
  call: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig needing 3 signatures
  for:
  - evidence-2
  - justification
- id: impl-name
  storage: '0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75'
  slot: '0x93591206206f94c7c9f976a20beab03048b34c2cfe062da7191901d02a289985'
  is: '0x4e564d5f424c43726f7373446f6d61696e4d657373656e676572000000000034'
  says: the proxy resolves the name NVM_BLCrossDomainMessenger
  for:
  - proxy_of
  - upgradeable
- id: impl-am
  storage: '0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75'
  slot: '0xe048f61f0f26fd9efbb1ed28f73b2b83dc63b678a6be2dba063a7e88dbc601c0'
  is: '0x000000000000000000000000499f69ac5876dce11fcf16a74edfc738dbf7246b'
  says: the proxy resolves it through address manager 0x499f…246b
  for:
  - proxy_of
  - upgradeable
- id: impl
  call: '0x499f69ac5876dce11fcf16a74edfc738dbf7246b'
  fn: getAddress(string)(address)
  args:
  - NVM_BLCrossDomainMessenger
  is: '0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7'
  says: the code the proxy runs at the block
  for:
  - proxy_of
- id: fallback
  source: '0xdf6307c2caca75a68cb49d1876ca1a0d8aef5f75'
  file: contracts/libraries/resolver/Lib_ResolvedDelegateProxy.sol
  line: 51
  has: target.delegatecall(msg.data)
  says: the proxy delegate-calls the resolved implementation
  for:
  - proxy_of
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df6307c2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Resolved delegate proxy for BLCrossDomainMessenger 0xb08e...9ad7: relayMessage reverts unless the
    receipt signature recovers by ECDSA to the stored NVM_Sequencer key (no code at the block); no ERC-1271 path.
    The address manager''s owner, a live 3-of-6 Safe, replaces the key with setAddress, and a new key can re-sign
    pending receipts (the signature covers stateRoot, index and operatorHash; a reverted relay is not marked done):
    PQ-17 INFORMATIONAL with no unfixed; the old ''not covered (third-party)'' reading does not hold. Whether the
    address is in use is not established on the card. Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayMessage reverts unless the ECDSA receipt signer equals resolve(NVM_Sequencer) (BLCrossDomainMessenger.sol:339-343, Lib_Receipt.sol:31); the owner Safe's direct setAddress replaces it (rotate-ok, rotate-guard)."
  claims: "4bacdcd6db1c000f001eb47d4f71a22b001ca330a60d3f516b722ec0c9733324"
related: []
---

## What happens

The messenger relays a message to its target only when the receipt signature recovers to the sequencer address the address manager stores. If the sequencer's account takes real code, every relay reverts until the owner replaces that key; an EIP-7702 delegation keeps working.

## Evidence

- [relayMessage](https://etherscan.io/address/0xb08e7eb1cc2b279637946cb239e2b2da20f39ad7#code) reverts unless the receipt's signature recovers to the stored sequencer, a key without code at this block.
- [The address manager](https://etherscan.io/address/0x499f69ac5876dce11fcf16a74edfc738dbf7246b#code) lets only its owner, a 3-of-6 multisig, replace that entry.

## Reviewer notes

### Mechanism

This address is a resolved delegate proxy: its fallback (lines 43-51) delegate-calls the address that the address manager 0x499f…246b returns for the name stored in its own mapping, NVM_BLCrossDomainMessenger, which is 0xb08e…9ad7 at the block. relayMessage (BLCrossDomainMessenger.sol lines 184-205) requires _verifyXDomainMessage; _verifyStateRootProof (lines 321-354) reverts with OperatorAddressMismatch unless resolve("NVM_Sequencer") equals Lib_Receipt.recoverOperatorAddress(_receipt), which hashes stateRoot, index and operatorHash and runs OpenZeppelin ECDSA.recover (Lib_Receipt.sol lines 25-31). The stored sequencer is 0x3221…05df, an account without code and without transactions on this chain. The address manager's setAddress (onlyOwner) replaces the entry; its owner is a Safe 1.3.0 with threshold 3 of 6 owners, and the same Safe owns the messenger. The messenger is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a sequencer with code: the comparison at line 339 uses ECDSA.recover only, with no other branch.
- Ruled out: a signature others relied on that migrating voids for good: the signed hash covers only stateRoot, index and operatorHash (Lib_Receipt.sol lines 25-29), so a replacement sequencer key can sign the same receipt, and an unrelayed message is not marked successful, so it can be relayed again.
- Ruled out: a lost key that nobody can replace: setAddress from the owner succeeds at the block, and from another caller reverts with 'Ownable: caller is not the owner'.
- Ruled out: a closed path: paused() is false at the block; note the messenger has pause() but no unpause, so a pause could be lifted only by pointing the proxy at new code.
- Ruled out: a direct path without a signature: relayMessage has none; the owner can only block, allow or pause messages.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
