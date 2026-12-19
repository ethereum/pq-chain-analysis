---
id: snailtoken-c6621a92-signed-shortcut-lost
format: 2
title: SNAIL holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving its account to real code; the
  direct call works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  name: SnailToken
  code: verified
  code_url: https://etherscan.io/address/0xc6621a920f90cc384a13f40bb39f053124debd85#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf67c92f24aaf00bf66be4a463f43321f6bcb37ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed vote delegation stops once their account takes real code; calling delegate directly
  keeps working.
evidence_level: source
checks:
- id: code-here
  code: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  is: contract
  bytes: 7212
  says: 'the SNAIL token''s own code runs at this address: contract code, 7,212 bytes, not a delegation or an empty
    account'
  for:
  - notes
- id: no-impl-slot
  storage: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: no-beacon-slot
  storage: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: 'the EIP-1967 beacon slot is empty: no beacon proxy either'
  for:
  - notes
- id: no-upgrade
  selector: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  fn: upgradeTo(address)
  absent: true
  says: 'the code has no upgradeTo: it is not a proxy''s code'
  for:
  - notes
- id: recover
  source: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  file: SnailToken.sol
  line: 995
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover and delegates that address's votes
  for:
  - evidence-1
  - justification
  - what
- id: same-call
  source: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  file: SnailToken.sol
  lines:
  - 996
  - 998
  has: 'require(nonce == nonces[signatory]++, ''SNAIL::delegateBySig: invalid nonce'');'
  says: the signature's nonce and expiry are checked and consumed in the same call that delegates
  for:
  - notes
- id: direct
  source: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  file: SnailToken.sol
  lines:
  - 966
  - 967
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-live
  selector: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code holds the signed delegation path
  for:
  - evidence-1
- id: direct-live
  selector: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  fn: delegate(address)
  says: the deployed code holds the direct delegation path
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: symbol
  call: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  fn: symbol()(string)
  is: SNAIL
  says: the token's symbol is SNAIL
  for:
  - what
- id: supply
  call: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  fn: totalSupply()(uint256)
  is: 25441474638415161506793
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: farm-token
  call: '0xfc418e22fce3d12f810caeb9111ea375e64beb27'
  fn: snail()(address)
  is: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  says: the SnailMaster farm contract reads this address as its snail token
  for:
  - what
- id: farm-pays
  source: '0xc6621a920f90cc384a13f40bb39f053124debd85'
  file: SnailToken.sol
  lines:
  - 1459
  - 1460
  has: snail.mintTo(address(this), snailReward);
  says: the farm's updatePool mints SNAIL as rewards through this token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6621a92, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SnailToken (verified source, not a proxy) links signed delegation to its farm at 0xfc418e22: delegateBySig
    (line 999) recovers with the code''s single ecrecover (line 995) and requires no ERC-1271 fallback, while _delegate
    is reachable signature-free from delegate (lines 966-967); both selectors live in the deployed 7,212-byte code,
    so under EIP-8151 a holder whose account takes real code loses only the signed delegation and the direct path
    stands; PQ-19 migration notice at INFORMATIONAL, 0 held, supply 25,441.47 with holders. Fix: tell holders who
    move to real code to use delegate. Refuter agreed (all 19 attempts, 11 checks re-run).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the SNAIL token's own 7,212-byte verified code runs at the address (no proxy slots), delegateBySig recovers with the file's only ecrecover (line 995) over (delegatee, nonce, expiry) and calls _delegate(signatory, delegatee), while delegate (966-967) performs the same act from the caller with no signature and no owner gate; neither ERC-1271 selector is present, and both paths were exercised live. The signed-live and direct-live checks plus the farm link (SnailMaster reads the token, pays rewards) back the PQ-19 migration notice at INFORMATIONAL; nothing fails with nobody migrating."
  claims: "c44b5178edb89901da8512d0ca7437ef716bc6d7efffa588fe509f1fd718d873"
related: []
---

## What happens

SNAIL is a SnailMaster farm's reward token; holders delegate votes by a direct delegate call or by an ECDSA signature through delegateBySig. A holder whose account takes real code loses the signed path; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc6621a920f90cc384a13f40bb39f053124debd85#code) recovers the signatory with ecrecover and delegates the signatory's votes; the code has no ERC-1271 path.
- [delegate](https://etherscan.io/address/0xc6621a920f90cc384a13f40bb39f053124debd85#code) delegates the caller's own votes and takes no signature.

## Reviewer notes

### Mechanism

delegateBySig (SnailToken.sol, lines 979-999) builds an EIP-712 digest of (delegatee, nonce, expiry) over the token's name, chain id and address, recovers the signatory with ecrecover (line 995), requires it to be non-zero, that the nonce matches nonces[signatory] and that the signature has not expired, then calls _delegate(signatory, delegatee), which moves the signatory's balance-weighted votes to delegatee. delegate (lines 966-967) calls _delegate(msg.sender, delegatee), the same act without a signature; neither carries a pause or owner gate. The file's only ecrecover is line 995 (the SnailMaster contract in the same file recovers none), and the code holds neither ERC-1271 selector. Under EIP-8151 the recovery returns nothing for an account with real code, so its signed delegation reverts with 'invalid signature'; an EIP-7702 delegation still recovers. The token's owner (0xf67c92f24aaf00bf66be4a463f43321f6bcb37ee) can mint, which is not this card's issue; the delegation path depends on no owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's proxy claim: the EIP-1967 implementation and beacon slots are empty, the code holds no upgrade selector, and 7,212 bytes of contract code run at this address; the farm's snail() reads this address, so the token is in use here.
- Ruled out: An ERC-1271 or legacy isValidSignature path for signatories with code: neither selector is in the code, and the source has no such branch.
- Ruled out: Another signed function left out: the file's only ecrecover is the one in delegateBySig (line 995).
- Ruled out: A gas amount fixed in the code: the recovery is a plain ecrecover call, and the one STATICCALL in the runtime code is preceded by the GAS opcode, so it forwards all gas; no call fails on a fixed 3,000-gas amount.
- Ruled out: A signature another party holds and the contract checks later: the nonce and expiry are consumed in the same call that delegates, so this is a notice, not a rechecked signature.
- Ruled out: A closed path: delegate and delegateBySig have no pause or owner gate, and their selectors are in the deployed code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
