---
id: equixmorpho-fa3acc74-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose signed authorizations here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a user moves its account to real code, and the direct call stays open: a migration
  notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  name: EquixMorpho
  code: verified
  code_url: https://etherscan.io/address/0xfa3acc744bdc84dd9ead078f9a69077742b488e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dc95587b5f2f46d7b70debba4ec7434bf97316d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell users whose accounts take real code to authorize managers with setAuthorization, not a signature.
evidence_level: source
checks:
- id: sig-entry
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 462
  has: function setAuthorizationWithSig(Authorization memory authorization, Signature calldata signature) external
    {
  says: the signed path is an external function with no sender check
  for:
  - what
- id: guard-deadline
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 464
  has: require(block.timestamp <= authorization.deadline, ErrorsLib.SIGNATURE_EXPIRED);
  says: the signature's own deadline is the first guard
  for:
  - what
- id: guard-nonce
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 465
  has: require(authorization.nonce == nonce[authorization.authorizer]++, ErrorsLib.INVALID_NONCE);
  says: the authorizer's own nonce is the second guard
  for:
  - what
- id: recover
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 469
  has: address signatory = ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 471
  has: require(signatory != address(0) && authorization.authorizer == signatory, ErrorsLib.INVALID_SIGNATURE);
  says: the recovered address must be the authorizer named in the message
  for:
  - evidence-1
  - justification
  - what
- id: write-sig
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 475
  has: isAuthorized[authorization.authorizer][authorization.authorized] = authorization.isAuthorized;
  says: a valid signature sets the authorizer's authorization flag
  for:
  - what
- id: direct
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  lines:
  - 453
  - 456
  has: isAuthorized[msg.sender][authorized] = newIsAuthorized;
  says: setAuthorization sets the same flag for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-auth
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 484
  has: return msg.sender == onBehalf || isAuthorized[onBehalf][msg.sender];
  says: the flag lets the authorized address manage the authorizer's positions, and the user can always act itself
  for:
  - what
- id: deposits-supply
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 196
  has: position[id][onBehalf].supplyShares += shares;
  says: supplied assets are credited to the users' positions
  for:
  - notes
- id: deposits-collateral
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 326
  has: position[id][onBehalf].collateral += assets.toUint128();
  says: collateral is credited to the users' positions
  for:
  - notes
- id: pragma
  source: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  file: lib/morpho-blue/src/EquixMorpho.sol
  line: 2
  has: pragma solidity 0.8.19;
  says: the contract is compiled with Solidity 0.8.19
  for:
  - notes
- id: code
  code: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  is: contract
  bytes: 17242
  says: the address holds the contract's runtime code
  for:
  - notes
- id: sel-sig
  selector: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  fn: setAuthorizationWithSig((address,address,bool,uint256,uint256),(uint8,bytes32,bytes32))
  says: the signed path is in the deployed code (0x8069218f)
  for:
  - evidence-1
- id: sel-direct
  selector: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  fn: setAuthorization(address,bool)
  says: the direct path is in the deployed code (0xeecea000)
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfa3acc744bdc84dd9ead078f9a69077742b488e8'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa3acc74, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Users whose accounts take real code lose
    signed authorizations here. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setAuthorizationWithSig (EquixMorpho.sol:462-475) needs ecrecover to equal the authorizer, no ERC-1271; setAuthorization (453-456) sets the same flag directly; guards are only deadline and nonce"
  claims: "3432c77c3edd690c6aefb2a5a55d27635a5530e068ffa2ebe64e051c83c457a1"
related: []
---

## What happens

Users let another address manage their positions by direct call or by an ECDSA signature anyone can submit. An account that takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation still works. The signed path is live; it checks only signature, deadline and nonce.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0xfa3acc744bdc84dd9ead078f9a69077742b488e8#code) recovers the signer with ecrecover and requires the authorizer; it never asks ERC-1271.
- [setAuthorization](https://etherscan.io/address/0xfa3acc744bdc84dd9ead078f9a69077742b488e8#code) sets the same authorization for the caller directly, with no signature.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (EquixMorpho.sol, lines 462-480) is external and takes any sender. It checks the deadline (464) and the authorizer's nonce (465), builds the EIP-712 digest (467-468), recovers it with ecrecover (469), requires a non-zero result equal to authorization.authorizer (471) and writes isAuthorized[authorizer][authorized] (475). That flag lets the authorized address act for the authorizer in withdraw, borrow and withdrawCollateral through _isSenderAuthorized (483-485). setAuthorization (453-459) writes the same flag for msg.sender with no signature, and every gated function also accepts msg.sender == onBehalf (484).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the function has none (lines 462-480), and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a pause, phase or owner switch on the signed path: its only guards are the signature's deadline and the authorizer's own nonce (lines 464-465); the owner functions (lines 105-156) set the owner, IRMs, LLTVs, fees and fee recipient only.
- Ruled out: a proxy: the contract has no delegatecall path and the tool reads it as not upgradeable; it is used at its own address.
- Ruled out: a rated issue: ecrecover is called as a plain precompile call with all gas (Solidity 0.8.19 built-in), not a fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
