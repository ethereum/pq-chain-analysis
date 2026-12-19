---
id: mainnetsettler-666fedd4-signed-shortcut-lost
format: 2
title: Swappers whose accounts take real code lose the signed permit swap
status: confirmed
severity: INFORMATIONAL
justification: A swapper loses the signed permit only by moving to real code, not a 7702 delegation; direct approval
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x666fedd4cdd4e890a5ad20e7b60975409435a64a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 588380
impact: liveness
action: Route swappers whose accounts take real code through a direct token approval and execute, not executeWithPermit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2030
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: _checkSignature recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2031
  has: if iszero(gt(returndatasize(), shl(0x60, xor(owner, recovered)))) {
  says: it reverts unless the precompile returns data and the recovered address equals the permit owner; an empty
    return reverts
  for:
  - evidence-1
  - justification
  - what
- id: check-call
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2079
  has: _checkSignature(signingHash, owner, vs, r);
  says: the ERC-2612 permit fallback calls the ECDSA check with the permit owner
  for:
  - what
- id: fallback
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2053
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the contract's own signature check runs unless the token's permit returns true
  for:
  - what
- id: effects
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2018
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: before the signature check, the fallback requires the allowance to already equal the permit amount
  for:
  - what
- id: with-permit
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11377
  has: function executeWithPermit(
  says: executeWithPermit is the entry point that takes permit data
  for:
  - action
  - evidence-2
  - what
- id: dispatch-permit
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11405
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: the permit is applied for the swapper (_msgSender) before the actions run
  for:
  - evidence-2
  - what
- id: forwarded-only
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11383
  has: if (!_isForwarded()) {
  says: executeWithPermit runs only when called through the forwarder
  for:
  - evidence-3
- id: is-forwarded
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1252
  has: return super._isForwarded() || super._msgSender() == address(ALLOWANCE_HOLDER);
  says: forwarded means the direct caller is the AllowanceHolder forwarder
  for:
  - evidence-3
- id: appended-sender
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1270
  has: sender := shr(0x60, calldataload(add(data.offset, sub(data.length, 0x14))))
  says: 'through the forwarder, the swapper is the address the forwarder appends: the account that called it'
  for:
  - evidence-2
  - what
- id: payer
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10929
  - 10930
  has: TransientStorage.setPayer(msgSender);
  says: the takerSubmitted modifier records that account as the payer that _msgSender returns
  for:
  - what
- id: plain-execute
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 11363
  - 11375
  has: return _execute(slippage, actions);
  says: execute runs the same actions with no permit data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: forwarded-pull
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10829
  - 10847
  has: _allowanceHolderTransferFrom(
  says: through the forwarder, the swapper's tokens are pulled on its direct approval to the forwarder, with no
    signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-with-permit
  selector: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  fn: executeWithPermit((address,address,uint256),bytes[],bytes32,bytes)
  says: the deployed code has executeWithPermit
  for:
  - evidence-2
- id: sel-execute
  selector: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  fn: execute((address,address,uint256),bytes[],bytes32)
  says: the deployed code has execute
  for:
  - evidence-2
- id: invalid-sig-compiled
  bytecode: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  has: 8baa579f
  says: the InvalidSignature revert of the ECDSA check is in the deployed code
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shl
  bytecode: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  has: 0b135d3f
  absent: true
  says: nor the shifted form some compilers build it from
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  fn: owner()
  absent: true
  says: the contract has no owner() function
  for:
  - evidence-3
- id: no-paused
  selector: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  fn: paused()
  absent: true
  says: the contract has no paused() function
  for:
  - evidence-3
- id: no-proxy
  storage: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address runs its own code'
  for:
  - evidence-3
- id: forwarder-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: the AllowanceHolder forwarder that executeWithPermit requires has code at the block
  for:
  - evidence-3
- id: fastpermit-ret
  source: '0x666fedd4cdd4e890a5ad20e7b60975409435a64a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1878
  has: success := and(success, and(iszero(xor(mload(0x00), 0x01)), gt(returndatasize(), 0x1f)))
  says: the token's permit counts as a success only if it returns true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-666fedd4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the own ECDSA check runs whenever the token''s permit does not return true, which includes
    every standard ERC-2612 token whose permit returns nothing; the card should say ''Unless the token''s permit
    call returns true, it also checks the signature itself with ECDSA against the swapper'' (the card was edited
    after this answer)'
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swappers whose accounts take real code
    lose the signed permit swap. MainnetSettler rechecks a token permit with ECDSA only unless the token''s permit
    returns true; approve plus execute stays open; live (no owner, pause or proxy). The refuter disagreed on the
    wording "if the permit fails"; after its answer (kept as refute-before-edit.json) the card now says "unless
    the permit returns true" with a check of line 1878; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeWithPermit (11377-11407) applies the permit for the forwarded swapper; safePermit falls back to _checkSignature's ecrecover (2030-2031) with no ERC-1271; execute (11363-11375) remains"
  claims: "fb5e34bb90e3e414791e29ea14c6863da868392ece31f2410c8d63bf9f564b99"
related: []
---

## What happens

This swap contract can apply a swapper's signed token permit before the swap. Unless the token's permit call returns true, it checks the signature itself with ECDSA against the swapper. That fails for a swapper whose account takes real code; a direct approval and the plain swap still work.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x666fedd4cdd4e890a5ad20e7b60975409435a64a#code) recovers the permit signer with ECDSA and reverts unless it is the swapper; it asks no ERC-1271.
- [executeWithPermit](https://etherscan.io/address/0x666fedd4cdd4e890a5ad20e7b60975409435a64a#code) applies the permit for the account calling the forwarder; execute swaps on a direct approval instead.
- The [contract](https://etherscan.io/address/0x666fedd4cdd4e890a5ad20e7b60975409435a64a#code) has no owner and no pause function, and its forwarder has code, so the signed path is open at the block.

## Reviewer notes

### Mechanism

executeWithPermit (lines 11377-11407) requires the call to come through the forwarder (lines 11383, 1252), takes the swapper from the forwarder's appended sender (lines 1270, 10929-10930) and passes it as the permit owner (line 11405). For an ERC-2612 permit, safePermit (lines 2040-2081) first calls the token's permit; only if that call does not return true (line 1878) does it confirm the allowance already equals the amount (lines 2017-2021) and recover the signature itself (lines 2023-2038), reverting with InvalidSignature unless the precompile returns the swapper. Under EIP-8151 the precompile returns nothing for an account with real code, so line 2031 reverts. DAI-style permits take the same check (line 2125); NativeMetaTransaction permits are disabled (line 4498). execute (lines 11363-11375) runs the same actions with no permit; through the forwarder, TRANSFER_FROM pulls the swapper's tokens on a direct approval with no signature (lines 10829-10847).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a swapper with code: _checkSignature has none (lines 2023-2038), and the code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: deriveEOA (lines 1649-1674) uses ecrecover as curve arithmetic and compares the result with no signer.
- Ruled out: Permit2 and Bebop signatures (lines 10703, 10885, 6942) are checked by those external contracts, not by this code.
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 2030).
- Ruled out: a proxy or owner: no owner() or paused() selector; the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
