---
id: sbtcdwrapper-ec1c5a04-signed-shortcut-lost
format: 2
title: Wrapped sBTCD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  name: SBTCDWrapper
  code: verified
  code_url: https://etherscan.io/address/0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85#code
  copies: 2
  family: 9ca631c0effd345349c233174e7e9cf9
  upgradeable: 'no'
  admin: '0x409c1d618fcf04373e4b76f2f96a1807dd19549f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders to approve spenders by a direct call once their accounts take real code; permit then fails
  for them.
evidence_level: source
checks:
- id: inherit
  source: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  file: SBTCDWrapper.sol
  line: 39
  has: contract SBTCDWrapper is ERC4626, ERC20Permit, Ownable {
  says: the token inherits ERC20Permit, so it has permit
  for:
  - what
- id: permit
  source: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  file: ERC20Permit.sol
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  file: ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  file: ERC20.sol
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem
  source: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  file: ERC4626.sol
  lines:
  - 233
  - 240
  has: _withdraw(_msgSender(), receiver, owner, assets, shares);
  says: holders redeem their own shares for the underlying without a signature
  for:
  - whose
- id: supply
  call: '0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85'
  fn: totalSupply()(uint256)
  is: '5000000000000000000'
  says: 5 wsBTCD are held by holders at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec1c5a04, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped sBTCD: permit is ECDSA only, approve stays direct, redeem and withdraw need no signature.
    PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified OZ permit: ECDSA only, no 1271; approve direct; redeem and withdraw need no signature. PQ-19 INFORMATIONAL fits."
  claims: "4ac229e9b8077e32fd8c52eef214b7827ce69026f3645883ae528e6d6a0edafe"
related: []
---

## What happens

Wrapped sBTCD (wsBTCD) lets a holder approve a spender with a permit signed with ECDSA, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps it working.

## Evidence

- [permit](https://etherscan.io/address/0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85#code) recovers the signer with ECDSA and requires it to equal the owner; it asks no ERC-1271 contract signature.
- [approve](https://etherscan.io/address/0xec1c5a043a6eb6453ef29eddb0ea428eb5a4ce85#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

SBTCDWrapper inherits OpenZeppelin ERC4626, ERC20Permit and Ownable (line 39). ERC20Permit.permit (lines 42-65) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol line 190), and reverts unless the signer equals owner; then it sets the allowance. There is no ERC-1271 branch. ERC20.approve (lines 120-124) sets the allowance for msg.sender without a signature. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits fail; the direct approve call stays open, and transfer, withdraw and redeem take no signature. At block 26,438,999 the total supply is 5 wsBTCD, backed by 5 sBTCD held by the wrapper; whitelist mode is on, which gates only minting.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 55-64), and no isValidSignature appears in the sources.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through ECDSA.recover, with no fixed gas amount; the dossier lists no replays.
- Ruled out: funds locked: redeem and withdraw (ERC4626.sol lines 220-243) need no signature, so a holder that loses permit keeps its exit.
- Ruled out: another signed path: the wrapper's own functions (SBTCDWrapper.sol) recover no signature; only the inherited permit does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
