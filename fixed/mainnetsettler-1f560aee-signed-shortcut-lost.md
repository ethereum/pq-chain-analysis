---
id: mainnetsettler-1f560aee-signed-shortcut-lost
format: 2
title: Swap takers whose accounts take real code lose its permit fallback
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a taker moves its account to real code; a plain approval keeps the same swap open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x1f560aee3d0c615f51466dcd9a312cfa858271a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell takers to approve the AllowanceHolder by a plain call, not a signed permit, before their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1997
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: _checkSignature recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 1998
  - 2000
  has: if lt(returndatasize(), shl(0x60, xor(owner, recovered))) {
  says: it reverts with InvalidSignature unless the precompile returned the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-first
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2021
  has: if (!token.fastPermit(owner, spender, amount, deadline, v, r, s)) {
  says: the token's ERC-2612 permit is called first; the settler's own checks run unless that call returned true
  for:
  - what
- id: fallback-check
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2047
  has: _checkSignature(signingHash, owner, v, r, s);
  says: the fallback checks the ERC-2612 signature against the owner
  for:
  - evidence-1
  - what
- id: fallback-dai
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2063
  has: if (!token.fastDAIPermit(owner, spender, nonce, deadline, allowed, v, r, s)) {
  says: the DAI-style permit has the same structure (signature check at line 2094)
  for:
  - what
- id: permit-spender
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 5233
  has: IERC2612(token).safePermit(owner, address(ALLOWANCE_HOLDER), amount, deadline, v, r, s);
  says: the permit approves the AllowanceHolder
  for:
  - what
- id: permit-action
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10852
  has: if (_isRestrictedTarget(permit.permitted.token).or(!_isForwarded())) {
  says: TRANSFER_FROM_WITH_PERMIT needs a call forwarded by the AllowanceHolder and an unrestricted token
  for:
  - what
- id: permit-dispatch
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10855
  - 10858
  has: _dispatchPermit(permit.permitted.token, permitData);
  says: the action runs the permit, then pulls the tokens through the AllowanceHolder
  for:
  - what
- id: action-compiled
  bytecode: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  has: 96ecc5bb
  says: the TRANSFER_FROM_WITH_PERMIT action selector is in the runtime code
  for:
  - what
- id: direct-action
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10843
  - 10848
  has: _transferFrom(permit, transferDetails, sig);
  says: TRANSFER_FROM moves the sell token without a permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-forwarded
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10382
  - 10384
  has: permit.permitted.token, _msgSender(), transferDetails.to, transferDetails.requestedAmount
  says: forwarded by the AllowanceHolder, it takes the taker's tokens through the AllowanceHolder with an empty
    signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ah-transfer
  source: '0x0000000000001ff3684f28c67538d4d072c22734'
  file: src/allowanceholder/AllowanceHolderBase.sol
  line: 110
  has: IERC20(token).safeTransferFrom(owner, recipient, amount);
  says: the AllowanceHolder pulls the tokens with the taker's own token allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
- id: no-owner
  selector: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  fn: owner()
  absent: true
  says: the settler has no owner function
  for:
  - what
- id: no-pause
  selector: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  fn: paused()
  absent: true
  says: the settler has no pause flag
  for:
  - what
- id: code
  code: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  is: contract
  bytes: 23344
  says: the settler's code is in place at the block
  for:
  - what
- id: ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: the AllowanceHolder the path needs is deployed
  bytes: 1009
  for:
  - what
- id: registry-current
  call: '0x00000000000004533fe15556b1e086bb1a72ceae'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  says: the deployer registry lists another address, not this one, under the taker-submitted settler id
  for:
  - notes
- id: true-only
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1843
  has: success := and(success, and(iszero(xor(mload(0x00), 0x01)), gt(returndatasize(), 0x1f)))
  says: fastPermit counts the permit call as successful only if it returns true; an ERC-2612 permit that returns
    nothing counts as failed
  for:
  - evidence-1
  - what
- id: effects
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1985
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: _checkEffects reverts PermitFailed unless the nonce is non-zero and the allowance already equals the amount
  for:
  - evidence-1
  - what
- id: effects-first
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2027
  has: _checkEffects(token, owner, spender, amount, nonce);
  says: the effects check runs before the signature check (line 2047)
  for:
  - evidence-1
  - what
- id: ctor-registry
  source: '0x1f560aee3d0c615f51466dcd9a312cfa858271a5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10689
  has: assert(IERC721Owner(DEPLOYER).ownerOf(_tokenId()) == address(this));
  says: the registry is consulted only in the constructor
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f560aee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swap takers whose accounts take real code
    lose its permit fallback. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit (2021-2047) re-checks the permit with ecrecover-only _checkSignature (1997-2000), no ERC-1271; TRANSFER_FROM (10843, 10382) pulls via AllowanceHolder after a plain approve"
  claims: "f8d8083a38f214ee49c422fe971b3beac46a7aec7a84e74165276333debc01d3"
related: []
---

## What happens

This swap settler lets a taker attach a token permit. Unless the token's permit returns true, it requires the allowance set, then the owner's ECDSA signature. An owner whose account takes real code fails that; a 7702 delegation passes. A plain approval works. The path is live: no owner or pause.

## Evidence

- [Permit check](https://etherscan.io/address/0x1f560aee3d0c615f51466dcd9a312cfa858271a5#code): unless the token's permit returns true, it needs the allowance set and an ECDSA signature from the owner.
- [TRANSFER_FROM](https://etherscan.io/address/0x1f560aee3d0c615f51466dcd9a312cfa858271a5#code) moves the taker's tokens through the AllowanceHolder with no signature, after a plain approval.

## Reviewer notes

### Mechanism

execute (10899) sends the first action to _dispatchVIP (10913). TRANSFER_FROM_WITH_PERMIT (10849-10858) needs a call forwarded by the AllowanceHolder and an unrestricted token (10852), runs the permit (5248-5263, spender the AllowanceHolder; meta-transaction type disabled, 5262), then pulls the taker's tokens through the AllowanceHolder (10858, 10366-10384). safePermit calls the token's permit (2021); fastPermit counts it as a success only if it returns true (1843), so for an ERC-2612 or DAI permit that returns nothing the settler's own checks always run: deadline, then _checkEffects (2027, 1985) requires the allowance to already equal the amount, then _checkSignature (1997-2000) requires ecrecover to return the owner. It thus re-verifies a permit already applied. If the token accepted a permit for an owner with real code (for example through ERC-1271), the settler's ECDSA check still reverts. No ERC-1271 call here. Direct twin: TRANSFER_FROM (10843-10848) with no signature through the AllowanceHolder, after the taker's own approve. Live: per-call guards only; no owner() or paused(); the AllowanceHolder has code. The deployer registry's ownerOf(2) names 0xaddc26a3854feabfd20d6bf658254088d83a425a, not this address; the settler does not read the registry at run time (only its constructor, 10689).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e and its shifted form 0x0b135d3f are absent from the runtime, and the source has no isValidSignature.
- Ruled out: deriveEOA (line 1612) also calls ecrecover, but nothing calls it.
- Ruled out: Permit2 signatures (TRANSFER_FROM not forwarded, line 10422) are checked by Permit2, not here.
- Ruled out: a stored guard: the path reads the caller, the token and the token's nonce and allowance only; the AllowanceHolder exec rejects only ERC-20 targets (AllowanceHolderBase.sol line 72).
- Ruled out: the registry check (10689) is in the constructor only; nothing in execute reads the registry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
