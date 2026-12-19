---
id: mainnetsettler-addc26a3-signed-shortcut-lost
format: 2
title: Swap permits stop for takers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: No owner or pause stops it; a taker with real code loses only the permit shortcut and can still approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0xaddc26a3854feabfd20d6bf658254088d83a425a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 155117
impact: liveness
action: Tell takers who move their accounts to real code to approve the sell token directly instead of signing a
  permit.
evidence_level: source
checks:
- id: permit-entry
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10978
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: executeWithPermit runs the taker's token permit before the swap
  for:
  - evidence-2
  - what
- id: forwarded
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10956
  has: if (!_isForwarded()) {
  says: executeWithPermit accepts only calls forwarded by the allowance holder
  for:
  - what
- id: permit-call
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 4446
  has: IERC2612(token).safePermit(owner, address(ALLOWANCE_HOLDER), amount, deadline, vs, r);
  says: the permit approves the allowance holder for the taker's sell token
  for:
  - what
- id: fastpermit-ret
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2110
  has: success := and(success, and(iszero(xor(mload(0x00), 0x01)), gt(returndatasize(), 0x1f)))
  says: the token's permit counts as a success only if it returns true
  for:
  - what
- id: fallback
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2285
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: otherwise the contract checks the permit's effect and signature itself
  for:
  - what
- id: check-sig
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2311
  has: _checkSignature(signingHash, owner, vs, r);
  says: the fallback recovers the permit signature against the taker
  for:
  - what
- id: ecrecover
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2262
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: _checkSignature calls the ecrecover precompile
  for:
  - evidence-1
- id: ecdsa
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2263
  has: if iszero(gt(returndatasize(), shl(0x60, xor(owner, recovered)))) {
  says: it reverts unless a recovered address is returned and equals the taker
  for:
  - evidence-1
  - what
- id: twin
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10936
  - 10948
  has: return _execute(slippage, actions);
  says: execute runs the same swap actions with no permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twin-ah
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10032
  - 10053
  has: _allowanceHolderTransferFrom(
  says: a forwarded swap takes the sell token through the allowance holder with no signature (sig must be empty)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: the allowance holder the direct path uses has code at the block
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: sel-execute
  selector: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  fn: execute((address,address,uint256),bytes[],bytes32)
  says: execute is in the runtime code
  for:
  - evidence-2
- id: sel-permit
  selector: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  fn: executeWithPermit((address,address,uint256),bytes[],bytes32,bytes)
  says: executeWithPermit is in the runtime code
  for:
  - evidence-2
- id: no-owner
  selector: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  fn: owner()
  absent: true
  says: the contract has no owner function
  for:
  - justification
- id: no-pause
  selector: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - justification
- id: no-unpause
  selector: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  fn: paused()
  absent: true
  says: the contract has no paused flag getter
  for:
  - justification
- id: attest
  source: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10781
  has: if iszero(mul(returndatasize(), authority)) {
  says: ATTEST only requires a non-zero recovered authority; it compares it with no stored key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-addc26a3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swap permits stop for takers whose accounts
    move to real code unless the token''s permit returns true; execute stays open; live. The refuter agreed; the
    card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit falls back to _checkSignature (2285-2311), ecrecover vs taker (2262-2263), no ERC-1271 in code; execute (10936) does the same swap via AllowanceHolder approval with no signature"
  claims: "e85a390fd38edd4b1240477a32a851f25207ddb69b6c2299a9f5f32e3a3a0e53"
related: []
---

## What happens

This swap contract accepts a taker's signed token permit inside the swap. Unless the token's permit returns true, it rechecks the signature with ECDSA only, refusing a taker whose account has real code. An EIP-7702 delegation still works, as does approving first and swapping without a permit.

## Evidence

- [The permit check](https://etherscan.io/address/0xaddc26a3854feabfd20d6bf658254088d83a425a#code) recovers the signer with ECDSA and requires it to be the taker; the code makes no ERC-1271 call.
- [executeWithPermit](https://etherscan.io/address/0xaddc26a3854feabfd20d6bf658254088d83a425a#code) runs the permit first; execute does the same swap from a prior approval with no signature.

## Reviewer notes

### Mechanism

executeWithPermit (lines 10950-10980) requires a call forwarded by the allowance holder (10956, 1236) and calls _dispatchPermit with the taker (10978). For an ERC-2612 permit, callPermit (4446) runs SafePermit.safePermit: it calls the token's permit and counts it a success only when it returns true with at least 32 bytes (2110). Otherwise (2285) it requires the allowance to equal the amount and the nonce to be non-zero (2291), rebuilds the digest and calls _checkSignature (2311), which recovers with the precompile (2262) and reverts unless the recovered address equals the taker (2263). The DAI-style permit does the same (2326, 2357); the meta-transaction type is disabled (4477). Under EIP-8151 a taker whose account has real code recovers nothing, so executeWithPermit reverts even where the token's own permit accepted it through ERC-1271. The direct twin: execute (10936) with the sell transfer taken by the allowance holder from the taker's own approval, no signature (10033-10048). No owner, pause or setter guards either path; the only guards are the forwarding check, the permit's deadline and the per-call payer lock, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a taker with code: neither 0x1626ba7e nor its shifted form 0x2c4d74fc nor 0x0b135d3f is in the runtime code, and the source has no isValidSignature.
- Ruled out: The ATTEST action (10735-10799) recovers an attestation authority's signature (10779) and only requires it to be non-zero (10781); it compares it with no stored key and hands it to liquidity sources through attestation(). An authority with real code makes that action revert; whether a liquidity source trusts a given authority is that contract's matter, not this card's.
- Ruled out: AddressDerivation.deriveEOA (1663-1688) uses ecrecover for curve arithmetic but has no caller in this source.
- Ruled out: Signed Permit2 transfers (TRANSFER_FROM with a signature, not forwarded) are verified by Permit2, not by this contract.
- Ruled out: Not a proxy and no upgrade or owner function: the selectors of owner() and pause() are absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
