---
id: wrapperlock-328b6e9d-rotate-signer-before-migrating
format: 2
title: USDT wrapper's early-unlock signer must add a new key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; any signer can add a new key first, and locks still expire.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  name: WrapperLock
  code: verified
  code_url: https://etherscan.io/address/0x328b6e9d6dc8908a860623a037f80ec5f501f4dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14d06788090769f669427b6aea1c0240d2321f34'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner before the owner's signer account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  file: WrapperLock.sol
  lines:
  - 256
  - 261
  has: return isSigner[ecrecover(
  says: isValidSignature returns whether the ECDSA-recovered address is a stored signer
  for:
  - justification
  - what
- id: early
  source: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  file: WrapperLock.sol
  line: 217
  has: require(isValidSignature(keccak256(msg.sender, address(this), signatureValidUntilBlock), v, r, s));
  says: withdraw before the lock ends requires a signer's signature
  for:
  - evidence-1
  - what
- id: unlocked
  source: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  file: WrapperLock.sol
  lines:
  - 212
  - 214
  has: if (now > depositLock[msg.sender]) {
  says: after the lock ends, withdraw pays out without a signature
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  file: WrapperLock.sol
  lines:
  - 264
  - 267
  has: require(isSigner[msg.sender]);
  says: addSigner lets any current signer add another signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownersigner
  storage: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  slot: '0x0ed6c0f36cf8880ea707d2bb72d28c146a3ae0c8b6ad7e67d6d9abb8b000d373'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: isSigner[0x14d06788090769f669427b6aea1c0240d2321f34] (mapping at slot 4) is true
  for:
  - action
  - evidence-2
- id: owner
  call: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  fn: owner()(address)
  is: '0x14d06788090769f669427b6aea1c0240d2321f34'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: deleg
  code: '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: delegation
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: orig
  call: '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  fn: originalToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the wrapped token
  for:
  - what
- id: usdtsym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the wrapped token's symbol is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x328b6e9d6dc8908a860623a037f80ec5f501f4dc'
  is: '0'
  says: the wrapper holds no USDT at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-328b6e9d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: WrapperLock early withdrawals need a stored signer''s ECDSA signature;
    any signer can addSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "685c53e2db859aad7aacacee9d771d1307826ffc2ee3ecaa110d5e42ab976fde"
related: []
---

## What happens

This USDT wrapper lets a depositor withdraw before its lock ends only with a stored signer's ECDSA signature. A signer whose account takes real code stops counting until a signer adds a new key; an EIP-7702 delegation keeps working. Unlocked deposits need no signature. It holds no USDT.

## Evidence

- [withdraw](https://etherscan.io/address/0x328b6e9d6dc8908a860623a037f80ec5f501f4dc#code) asks for a signer's signature only while the deposit is locked; addSigner lets any signer add another key.
- [The owner's account](https://etherscan.io/address/0x14d06788090769f669427b6aea1c0240d2321f34) is a signer here and holds an EIP-7702 delegation, which still recovers.

## Reviewer notes

### Mechanism

withdraw (lines 200-222) first requires the caller's wrapped balance (line 211). If the deposit lock has passed (line 212), it pays out the original token with no signature. Otherwise it requires block.number < signatureValidUntilBlock (line 216) and isValidSignature over keccak256(sender, this, validUntil) (line 217). isValidSignature (lines 246-262) returns isSigner[ecrecover(prefixed hash)]: no ERC-1271 or code-size branch. isSigner is set for the deployer in the constructor (line 188), and addSigner (lines 264-267) lets any current signer add another; nothing removes a signer. At the block isSigner[owner] (slot keccak(owner, 4)) is 1, and the owner holds an EIP-7702 delegation, so it still signs under EIP-8151. There is no pause flag. The original token is USDT and the wrapper holds 0 USDT and 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: isValidSignature (lines 246-262) only compares the ecrecover result with isSigner.
- Ruled out: a break with nobody migrating: the recovery is a plain ecrecover with all gas forwarded; no gas amount is fixed in the source.
- Ruled out: a lost exit for depositors: once the lock passes, withdraw pays out without a signature (lines 212-214).
- Ruled out: a signature relied on earlier and checked later: the signature is used in the same call that withdraws.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
