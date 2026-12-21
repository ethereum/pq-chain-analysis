---
id: smartlocker-17e3d577-rotate-signer-before-migrating
format: 2
title: SmartLocker key holders must add another key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a key moves to real code; that key can still add or remove keys by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  name: SmartLocker
  code: verified
  code_url: https://etherscan.io/address/0x17e3d5774513f81e5812268cb1545dd1e652b1fe#code
  copies: 3
  family: cb231da1e830c0652c743b6488209564
  upgradeable: 'no'
value:
  usd: 14
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep another authorised key, added with addKey, before moving a key's account to real code.
evidence_level: source
checks:
- id: execsig
  source: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  file: SmartLockerRegistrar.sol
  lines:
  - 187
  - 188
  has: onlyAuthorisedKeysOrSelf(_recoverSigner(
  says: executeSigned gates on the recovered signer being authorised
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  file: SmartLockerRegistrar.sol
  line: 97
  has: require(keys[sender].authorised || sender == address(this));
  says: the gate requires an authorised key or the wallet itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  file: SmartLockerRegistrar.sol
  line: 307
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: addkey
  source: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  file: SmartLockerRegistrar.sol
  lines:
  - 118
  - 119
  has: onlyAuthorisedKeysOrSelf(msg.sender)
  says: an authorised key calls addKey directly
  for:
  - action
  - justification
  - what
- id: count
  call: '0x17e3d5774513f81e5812268cb1545dd1e652b1fe'
  fn: getAuthorisedKeyCount()(uint256)
  is: '3'
  says: three keys are authorised at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17e3d577-7702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: executeSigned (lines 187-189) passes the address recovered by _recoverSigner (ECDSA over an eth-signed
    hash, lines 220-225, ecrecover at line 307) to the modifier onlyAuthorisedKeysOrSelf (line 97), which requires
    keys[signer].authorised or the wallet itself. addKey (lines 118-119) and removeKey use the same modifier with
    msg.sender, so an authorised key calls them directly. At the block the wallet has three authorised keys, all
    accounts without code. INFORMATIONAL PQ-17 under rotate-signer-before-migrating (was LOW), as the author found
    and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed and matches the source and the node: executeSigned gates ecrecover on an authorised key, addKey and removeKey are callable directly, and three keys are authorised, none of them with code. A key-rotation migration notice (PQ-17, INFORMATIONAL) is right."
  claims: "ace9b3f3c3ba4a4a86add6e962e1b1e01a29dabc147faec6ad4ecd5299b7b2b6"
related: []
---

## What happens

This wallet runs a call only when the signature recovers one of its three authorised keys. A key whose account takes real code no longer signs for it; an EIP-7702 delegation keeps working. Keys can still call addKey and removeKey directly.

## Evidence

- [executeSigned](https://etherscan.io/address/0x17e3d5774513f81e5812268cb1545dd1e652b1fe#code) recovers the signer with ecrecover and requires it to be an authorised key.

## Reviewer notes

### Mechanism

executeSigned (lines 187-189) passes the address recovered by _recoverSigner (ECDSA over an eth-signed hash, lines 220-225, ecrecover at line 307) to the modifier onlyAuthorisedKeysOrSelf (line 97), which requires keys[signer].authorised or the wallet itself. addKey (lines 118-119) and removeKey use the same modifier with msg.sender, so an authorised key calls them directly. At the block the wallet has three authorised keys, all accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the modifier and the recovery have none (lines 97, 220-225).
- Ruled out: a fixed gas to the precompile: the recovery is a plain ecrecover call (line 307).
- Ruled out: EIP-7702 account logic: this is a wallet contract with stored keys, not code an account delegates to; the old root issue was wrong.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
