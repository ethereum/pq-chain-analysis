---
id: mainnetsettler-0889e932-signed-shortcut-lost
format: 2
title: Swap takers with real code fail this contract's check on front-run permits
status: confirmed
severity: INFORMATIONAL
justification: Affects only a taker with real code whose permit was front-run; approving and calling execute still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x0889e9327b98d7d1be3c301a4585ff3330502c9a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 327839
impact: liveness
action: Tell takers whose accounts will take real code to approve AllowanceHolder and call execute instead of executeWithPermit.
evidence_level: source
checks:
- id: permit-entry
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11404
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: executeWithPermit applies a permit whose owner is the taker that called through AllowanceHolder
  for:
  - action
  - evidence-1
  - what
- id: forwarded
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11382
  has: if (!_isForwarded()) {
  says: executeWithPermit runs only when AllowanceHolder forwards the call
  for:
  - what
- id: sender
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1244
  has: sender := shr(0x60, calldataload(add(data.offset, sub(data.length, 0x14))))
  says: a forwarded call's sender is the address AllowanceHolder appends
  for:
  - what
- id: spender
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 5313
  has: IERC2612(token).safePermit(owner, address(ALLOWANCE_HOLDER), amount, deadline, vs, r);
  says: the permit grants the allowance to AllowanceHolder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-first
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2019
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the token's own permit is called first; the contract checks the signature itself only if that call fails
  for:
  - evidence-1
  - justification
  - what
- id: effects
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1984
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: 'its own signature check runs only if the allowance already equals the permit amount: a permit already applied'
  for:
  - evidence-1
  - justification
  - what
- id: check-2612
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2045
  has: _checkSignature(signingHash, owner, vs, r);
  says: the ERC-2612 fallback checks the signature against the owner
  for:
  - what
- id: check-dai
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2091
  has: _checkSignature(signingHash, owner, vs, r);
  says: the DAI-style fallback checks the signature against the owner
  for:
  - what
- id: recover
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1996
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: the signature is recovered by the ecrecover precompile, with all remaining gas
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: compare
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1997
  has: if iszero(gt(returndatasize(), shl(0x60, xor(owner, recovered)))) {
  says: the call reverts unless the precompile returns the owner's address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: twin
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 11362
  - 11374
  has: return _execute(slippage, actions);
  says: execute runs the same actions with no permit and no signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-shl
  bytecode: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
- id: code
  code: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  is: contract
  bytes: 23619
  says: the address holds the 23,619-byte contract code read here
  for:
  - notes
- id: sel-ewp
  selector: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  fn: executeWithPermit((address,address,uint256),bytes[],bytes32,bytes)
  says: the deployed code has executeWithPermit
  for:
  - what
- id: ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: AllowanceHolder, the only caller executeWithPermit accepts, has code at the block
  for:
  - what
- id: deployer-link
  source: '0x0889e9327b98d7d1be3c301a4585ff3330502c9a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11151
  has: assert(IERC721Owner(DEPLOYER).ownerOf(_tokenId()) == address(this));
  says: the Deployer is read in the constructor, at deployment, not on the signed path
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0889e932, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the fallback ecrecover runs only after _checkEffects (line 1984) confirms the allowance
    already equals the permit amount, so it verifies only a permit already applied (a front-run or replay); the
    card should say so.; what-3/title: the token''s own permit, called first (line 2019), decides whether a code-account
    taker keeps the shortcut: ecrecover-based tokens already reject it, and ERC-1271-capable tokens accept it. This
    contract''s check fails such a taker only after a front-run.; state:  (the card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swap takers with real code fail this contract''s
    check on front-run permits. The refuter disagreed on the mechanism and the state; after its answer (kept as
    refute-before-edit.json) the card now says the contract''s own check runs only after a front-run permit, that
    the token''s permit decides first, and that the path is live, with source checks; the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit (lines 2019-2045) checks ecrecover only after token permit fails and allowance is set; no 1271; execute (11362-11374) is the direct twin; takerSubmitted (10927) lets it run"
  claims: "b5932022cb56e1711ad62ba5774ad414a46c7589c05f912245dc51e49f4a196b"
related: []
---

## What happens

A taker can grant a token allowance by permit in the swap call; the path is live. The token's own permit runs first and decides whenever it succeeds. Only if the allowance is already set, as after a front-run, does the contract run ecrecover itself; that check fails for a taker with real code.

## Evidence

- [executeWithPermit](https://etherscan.io/address/0x0889e9327b98d7d1be3c301a4585ff3330502c9a#code) checks the signature with ecrecover only after the permit was already applied; no ERC-1271 call.
- [execute](https://etherscan.io/address/0x0889e9327b98d7d1be3c301a4585ff3330502c9a#code) runs the same swap with no signature; an EIP-7702 delegation still passes the ecrecover check.

## Reviewer notes

### Mechanism

executeWithPermit (lines 11376-11406) requires a call forwarded by AllowanceHolder (lines 11382-11384), takes the token from the first action, and calls _dispatchPermit with _msgSender(), the address AllowanceHolder appends (line 1244). Only ERC-2612 and DAI permits are handled (lines 5337-5344); the spender is AllowanceHolder (line 5313). safePermit first calls the token's permit (line 2019); only if that fails does it check the deadline, that the nonce moved and the allowance equals the amount (line 1984), then rebuild the EIP-712 hash and call _checkSignature (lines 2045, 2091). _checkSignature calls precompile 0x01 with all gas (line 1996) and reverts unless the result equals the owner (line 1997). So the contract's own recovery decides only when the permit was already used, for example front-run. The direct twin is execute (lines 11362-11374) on an allowance the taker sets by approve. The path is live: it needs only a call forwarded by AllowanceHolder, which has code at the block; the contract has no pause or owner function, and reads the Deployer only in its constructor (line 11151). Whether it is still the Deployer's current Settler was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a taker with real code: _checkSignature (lines 1989-2004) only calls the precompile, and the runtime code has neither 0x1626ba7e nor its one-bit shift 0x2c4d74fc.
- Ruled out: PQ-16 or PQ-21: the signed act (an allowance to AllowanceHolder) is also open by a direct approve and execute, so nothing is locked.
- Ruled out: the meta-transaction permit type: _handlePermit rejects it (line 5344).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
