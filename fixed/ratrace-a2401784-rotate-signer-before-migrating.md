---
id: ratrace-a2401784-rotate-signer-before-migrating
format: 2
title: 'RatRace: no validator set; replace a later one before that key takes real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint is off and no validator is set; a key set later can be replaced before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  name: RatRace
  code: verified
  code_url: https://etherscan.io/address/0xa2401784a7e33baf46a75d4f8440c3a7df5e95af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then replace the validator with setValidator before its account takes real code.
evidence_level: source
checks:
- id: mint-req
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 77
  has: require(_isSignedByValidator(encodeSentinelForSignature(ratKeeper),signature), "incorrect signature");
  says: wlMint requires a signature that _isSignedByValidator accepts
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 499
  has: address signer = ecrecover(_hash, v, r, s);
  says: the signature check recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 500
  has: return signer == validator;
  says: the recovered address must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: wl-guard
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 73
  has: require(isRatList, "RR:NotRatList");
  says: wlMint requires the allowlist to be open
  for:
  - what
- id: setter
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  lines:
  - 473
  - 476
  has: validator = _validator;
  says: setValidator writes the stored validator
  for:
  - action
  - evidence-2
  - justification
- id: setter-guard
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  lines:
  - 473
  - 476
  has: onlyOwner();
  says: setValidator calls onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  lines:
  - 401
  - 406
  has: admin == msg.sender || kingRat == msg.sender,
  says: onlyOwner accepts the admin or kingRat
  for:
  - action
  - evidence-2
  - justification
- id: init-fn
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  lines:
  - 56
  - 64
  has: function initialize() public {
  says: initialize is public with no access modifier
  for:
  - action
  - evidence-2
  - what
- id: init-once
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 57
  has: require(!initialized, "Already initialized");
  says: initialize requires initialized to be false
  for:
  - action
  - what
- id: init-owner
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 59
  has: kingRat = admin = msg.sender;
  says: initialize makes its caller the admin and kingRat
  for:
  - action
  - evidence-2
  - what
- id: init-set
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  line: 63
  has: validator = 0xE9f85F77842b4bd536d6db14Cf8b9cBD4619b1b2;
  says: initialize sets the validator to a fixed address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: uninit
  call: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  data: '0x8129fc1c'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'initialize() succeeds at the block: the contract is uninitialized'
  for:
  - evidence-3
  - justification
  - what
- id: validator
  call: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin
  call: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: admin is the zero address at the block
  for:
  - what
- id: kingrat
  storage: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  slot: '0xd'
  is: 0
  says: the kingRat storage slot is zero at the block
  for:
  - what
- id: allowlist
  call: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  fn: isRatList()(bool)
  is: false
  says: the allowlist is off at the block
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: key-code
  code: '0xe9f85f77842b4bd536d6db14cf8b9cbd4619b1b2'
  is: empty
  says: the fixed validator address has no code at the block
  for:
  - evidence-2
- id: start-list
  source: '0xa2401784a7e33baf46a75d4f8440c3a7df5e95af'
  file: contracts/RatRace.sol
  lines:
  - 440
  - 443
  has: isRatList = !isRatList;
  says: startRatList toggles the allowlist for the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a2401784, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): RatRace trusts an ECDSA validator key that
    setValidator replaces; a validator account taking real code stops recovering until replaced, an EIP-7702 delegation
    keeps working. At block 26,438,999 validator, admin and kingRat are zero and isRatList is false; initialize()
    succeeds from any caller and sets a fixed validator, so the path is dormant, not closed. Refuter agreed; no
    correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: wlMint checks ecrecover against the stored validator replaceable by admin/kingRat; validator, admin and kingRat are zero and initialize() succeeds from any caller, so the path is dormant."
  claims: "5b1ef7af211e59421623ecfa577fc42dd8ff5f50078b211e6422d8547bbe4fb0"
related: []
---

## What happens

RatRace's allowlist mint checks an ECDSA signature against its validator. The mint is dormant at the block: uninitialized, with no validator set; anyone can call initialize to set one and become owner. If that validator takes real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [wlMint](https://etherscan.io/address/0xa2401784a7e33baf46a75d4f8440c3a7df5e95af#code) recovers the signer with ecrecover, compares it to the stored validator, and has no ERC-1271 check.
- [setValidator](https://etherscan.io/address/0xa2401784a7e33baf46a75d4f8440c3a7df5e95af#code) replaces the validator and requires the admin or kingRat; initialize makes its caller both and sets a fixed validator.
- [validator()](https://etherscan.io/address/0xa2401784a7e33baf46a75d4f8440c3a7df5e95af#readContract) returns zero at the block, initialize() succeeds, and isRatList is false: the contract is uninitialized and the allowlist is off.

## Reviewer notes

### Mechanism

wlMint (RatRace.sol lines 69-81) requires isRatList (line 73) and _isSignedByValidator(encodeSentinelForSignature(msg.sender), signature) (line 77). _isSignedByValidator (lines 488-502) recovers signer with ecrecover (line 499) and returns signer == validator (line 500). setValidator (lines 473-476) calls onlyOwner and writes validator; onlyOwner (lines 401-406) accepts admin or kingRat. initialize (lines 56-64) is public, has no access modifier and requires initialized to be false; it sets kingRat = admin = msg.sender (line 59) and validator = 0xE9f85F77842b4bd536d6db14Cf8b9cBD4619b1b2 (line 63). At the block admin() and validator() return zero, storage slot 13 (kingRat) is zero, initialize() succeeds from an arbitrary address, and isRatList is false: the contract is uninitialized and the allowlist mint is off. Anyone can call initialize to set the validator and become admin and kingRat; that owner can call startRatList (lines 440-443) to open the allowlist and setValidator to replace the validator. The bytecode holds neither ERC-1271 selector. Under EIP-8151 ecrecover returns no address for an account with real code, so a validator whose account takes real code fails line 500; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the signer: the bytecode holds neither isValidSignature selector, and _isSignedByValidator returns signer == validator directly after ecrecover.
- Ruled out: A fixed gas amount to the precompile: ecrecover is called from Solidity source with no gas operand, and the dossier holds no replay of a failing transaction.
- Ruled out: A different root issue: the recovered address is compared with the stored validator, not the caller, and the signature is checked in the same call that uses it (not a user's own exit, not a signature rechecked later).
- Ruled out: The signed path closed for good: no. No validator is set and admin and kingRat are zero, but initialize() is public, sets the validator and makes its caller admin and kingRat, and the owner can then open the allowlist with startRatList; the path is dormant, not closed.
- Ruled out: An unused implementation behind proxies: the tool read no proxy (EIP-1967 slots empty, no DELEGATECALL or upgrade selector) and the row records one address running this code.
- Ruled out: The idle rule: the row records 0 transactions calling it in the 90 days and no ETH or priced tokens at the block, but the idle rule was withdrawn and the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
