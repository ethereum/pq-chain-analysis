---
id: mainnetsettler-045d21b9-signed-shortcut-lost
format: 2
title: Swap permit re-check fails for traders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a trader who moves its own account to real code loses the one-call permit; approving first still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x045d21b97747686c4b4f8d70e6feeadcb3f6d345#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29620
impact: liveness
action: Check the permit through ERC-1271 when the owner has real code, or tell such traders to approve before swapping.
evidence_level: source
checks:
- id: entry
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/Settler.sol
  line: 136
  has: function executeWithPermit(
  says: executeWithPermit is the entry that takes permit data beside the swap actions
  for:
  - what
- id: forwarded
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/Settler.sol
  line: 142
  has: if (!_isForwarded()) {
  says: the permit entry runs only when called through the AllowanceHolder
  for:
  - notes
- id: owner-is-caller
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/Settler.sol
  line: 164
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: the permit's owner is the trader who made the call
  for:
  - evidence-1
  - what
- id: permit-call
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/core/Permit.sol
  line: 37
  has: IERC2612(token).safePermit(owner, address(ALLOWANCE_HOLDER), amount, deadline, vs, r);
  says: the permit grants the AllowanceHolder an allowance from the trader
  for:
  - what
- id: true-only
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/SafePermit.sol
  line: 32
  has: success := and(success, and(iszero(xor(mload(0x00), 0x01)), gt(returndatasize(), 0x1f)))
  says: the token's permit call counts as successful only if it returns true
  for:
  - evidence-1
  - what
- id: no-return
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/interfaces/IERC2612.sol
  lines:
  - 12
  - 13
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external;
  says: a standard ERC-2612 permit returns nothing
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/SafePermit.sol
  line: 207
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the contract checks the signature itself only when the token's permit call fails
  for:
  - evidence-1
- id: effects
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/SafePermit.sol
  line: 172
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: the fallback first requires the allowance to be set already
  for:
  - what
- id: ecdsa
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/SafePermit.sol
  line: 184
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: the fallback recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/SafePermit.sol
  line: 185
  has: if lt(returndatasize(), shl(0x60, xor(owner, recovered))) {
  says: it reverts unless the precompile returns the owner's address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/Settler.sol
  lines:
  - 122
  - 134
  has: return _execute(slippage, actions);
  says: execute runs the same actions with no permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: native-off
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/core/Permit.sol
  line: 68
  has: unsupportedPermitType(permitType);
  says: the native meta-transaction permit type is refused
  for:
  - notes
- id: derive
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/utils/AddressDerivation.sol
  lines:
  - 40
  - 42
  has: you-can-kinda-abuse-ecrecover-to-do-ecmul-in-secp256k1-today
  says: deriveEOA uses ecrecover for point multiplication, not to check a signer
  for:
  - notes
- id: permit2
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/core/Permit2Payment.sol
  line: 430
  has: PERMIT2.permitTransferFrom(permit, transferDetails, _msgSender(), sig);
  says: Permit2 signatures are passed to Permit2 to check
  for:
  - notes
- id: bytecode-recover
  bytecode: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  has: 6020600160805f825afa511860601b3d10
  says: the runtime code calls the precompile and compares the result with the owner as in lines 184-185
  for:
  - what
- id: no-1271
  bytecode: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - action
  - what
- id: no-owner
  selector: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: no-pause
  selector: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  fn: paused()
  absent: true
  says: the code has no paused() switch
  for:
  - notes
- id: tokenid
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/Settler.sol
  line: 27
  has: return 2;
  says: this code's feature number in the deployer registry is 2
  for:
  - notes
- id: holder-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: the AllowanceHolder the permit entry requires has code at the block
  for:
  - notes
- id: registry
  call: '0x00000000000004533fe15556b1e086bb1a72ceae'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  says: the deployer registry names another address for feature 2 at the block
  for:
  - notes
- id: no-registry-check
  source: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  file: src/SettlerBase.sol
  line: 72
  has: //     assert(IERC721Owner(DEPLOYER).ownerOf(_tokenId()) == address(this));
  says: the registry check is commented out of the constructor
  for:
  - notes
- id: no-deployer-in-code
  bytecode: '0x045d21b97747686c4b4f8d70e6feeadcb3f6d345'
  has: 4533fe15556b1e086bb1a72ceae
  absent: true
  says: the runtime code does not contain the deployer registry's address, so it never asks the registry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-045d21b9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and evidence-1 say the ecrecover re-check runs only if the token''s permit call fails.
    fastPermit (SafePermit.sol:32) needs a returned true, and ERC-2612 permit returns nothing (IERC2612.sol:12-13),
    so the re-check runs after every standard permit. The card should say: after calling the token''s permit, it
    confirms the allowance and recovers the signature with ecrecover only, unless the token returned true. (the
    card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swap permit re-check fails for traders
    whose accounts take real code. The refuter disagreed on the mechanism; after its answer (kept as refute-before-edit.json)
    the card now says the contract re-checks the signature with ecrecover unless the token''s permit returns true
    (ERC-2612 returns nothing), with source checks, and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit falls back to _checkSignature (SafePermit.sol 207, 184-185) with ecrecover only and no ERC-1271; execute (Settler.sol 122-134) keeps the direct swap; all checks passed at the block"
  claims: "92dafd6dcc89a69a0a0417c6aec0a7d2b3900c5d036cdca7ab6aa522a34b85ae"
related: []
---

## What happens

This swap contract lets a trader approve and swap in one call by permit. Unless the token's permit returns true (standard ones return none), it re-checks the signature with ecrecover only. That fails for a trader whose account has real code, not an EIP-7702 delegation; approving first still works.

## Evidence

- [executeWithPermit](https://etherscan.io/address/0x045d21b97747686c4b4f8d70e6feeadcb3f6d345#code) treats a permit returning nothing as failed, then recovers the signature with ecrecover; no ERC-1271.
- [execute](https://etherscan.io/address/0x045d21b97747686c4b4f8d70e6feeadcb3f6d345#code) runs the same swap with no permit, from an allowance the trader set beforehand.

## Reviewer notes

### Mechanism

executeWithPermit (Settler.sol 136-166) must come through the AllowanceHolder (line 142), takes the token from the first action and calls _dispatchPermit with the forwarded caller as owner (line 164). An ERC-2612 or DAI-style permit goes to the token for the AllowanceHolder as spender (Permit.sol 37, 43). fastPermit counts that call as done only if it returns true (SafePermit.sol 32), and a standard ERC-2612 permit returns nothing (IERC2612.sol 12-13), so after nearly every permit SafePermit checks the effects (nonce non-zero and allowance equal to the amount, line 172), rebuild the digest and recover it with the precompile (line 184), reverting unless the result equals the owner (line 185). Under EIP-8151 an owner with real code gets nothing back and the call reverts; a 7702 delegation still recovers. The code has no owner() or paused() function; the entry's guards are the forwarding check, whose AllowanceHolder has code at the block, and the trader's own permit values. At the block the deployer registry names 0xaddc26a3854feabfd20d6bf658254088d83a425a for feature 2, not this address; this code never asks the registry (its constructor check is commented out and the registry's address is not in the runtime), so this address still runs on its own. The path is live. execute (line 122) does the same swap without a permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path in this contract: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the runtime code.
- Ruled out: The native meta-transaction permit type: _handlePermit refuses it (Permit.sol line 68).
- Ruled out: deriveEOA (AddressDerivation.sol 20-45) uses ecrecover for point arithmetic and compares no signer.
- Ruled out: Permit2 signatures (taker and maker) are passed to Permit2 for checking (Permit2Payment.sol 282, 430); that contract's behaviour is not this card's.
- Ruled out: A token whose own permit uses ECDSA only refuses a migrated owner before this contract checks anything; that loss belongs to the token's card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
