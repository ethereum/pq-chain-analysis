---
id: mainnetsettler-7f54f056-signed-shortcut-lost
format: 2
title: Swap permit fallback rejects takers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A taker loses permit swaps only after moving its own account to real code; approving first still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x7f54f05635d15cde17a49502fedb9d1803a3be8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 64
impact: liveness
action: Tell takers to approve AllowanceHolder and swap with execute before their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 2010
  - 2011
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: _checkSignature recovers the signer with the ecrecover precompile and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-first
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2033
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the contract's own signature check runs unless the token's permit returns true
  for:
  - what
- id: entry
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11492
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: executeWithPermit runs the permit for the forwarded taker before the swap
  for:
  - what
- id: forwarded
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 11470
  - 11471
  has: if (!_isForwarded()) {
  says: executeWithPermit reverts unless called through AllowanceHolder
  for:
  - evidence-2
- id: plain-transfer
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 10928
  - 10929
  has: permit.permitted.token, _msgSender(), transferDetails.to, transferDetails.requestedAmount
  says: a forwarded swap pulls the taker's tokens through AllowanceHolder from a plain allowance, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  bytecode: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
- id: sel-ewp
  selector: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  fn: executeWithPermit((address,address,uint256),bytes[],bytes32,bytes)
  says: the permit entry point is in the runtime code
  for:
  - evidence-2
- id: sel-exec
  selector: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  fn: execute((address,address,uint256),bytes[],bytes32)
  says: the entry point without a permit is in the runtime code
  for:
  - action
  - evidence-3
- id: ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: AllowanceHolder, the forwarder the permit path needs, has code at the block
  for:
  - evidence-2
- id: ah-exec
  selector: '0x0000000000001ff3684f28c67538d4d072c22734'
  fn: exec(address,address,uint256,address,bytes)
  says: AllowanceHolder has the exec function that forwards a call to the swap contract
  for:
  - evidence-2
- id: fastpermit-ret
  source: '0x7f54f05635d15cde17a49502fedb9d1803a3be8a'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1858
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
- who: r-7f54f056, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the ECDSA re-check runs whenever the token''s permit does not return true, which includes
    the usual ERC-2612 and DAI permits that return nothing; the card should say it re-checks the taker''s signature
    with ECDSA after most permits, not only when the token''s permit call fails. (the card was edited after this
    answer)'
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Swap permit fallback rejects takers whose
    accounts take real code. The refuter disagreed on "when the permit fails"; after its answer (kept as refute-before-edit.json)
    the card says "unless the token''s permit returns true" with a check of line 1858; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit (2033) falls back to _checkSignature (2003-2018, ecrecover only, no 1271 in code); executeWithPermit needs AllowanceHolder (11470), which has code; execute pulls a plain allowance (10928)"
  claims: "a8a2b0760b9b150c2d7d1c50927aab6e90896208fb8c6921af07df96483a03c7"
related: []
---

## What happens

This swap contract takes a token permit with a swap; unless the token's own permit call returns true, it checks the taker's signature itself with ECDSA only. A taker whose account takes real code then fails; an EIP-7702 delegation keeps working, and approving first then swapping stays open.

## Evidence

- [Lines 2003-2018](https://etherscan.io/address/0x7f54f05635d15cde17a49502fedb9d1803a3be8a#code) recover the permit signer with ECDSA and revert unless it is the taker; the code has no ERC-1271 call.
- [executeWithPermit](https://etherscan.io/address/0x7f54f05635d15cde17a49502fedb9d1803a3be8a#code) runs only through AllowanceHolder, which has code at the block, so the permit path is live.
- [execute](https://etherscan.io/address/0x7f54f05635d15cde17a49502fedb9d1803a3be8a#code) pulls the taker's tokens through AllowanceHolder from a plain allowance, with no signature.

## Reviewer notes

### Mechanism

executeWithPermit (lines 11464-11494) requires the call to come through AllowanceHolder (11470) and passes the forwarded taker to _dispatchPermit (11492). _handlePermit (5347-5360) runs ERC-2612 or DAI permits; the meta-transaction type is disabled (5356-5358). safePermit first calls the token's own permit (2033, 2074); only if that call does not return true (line 1858) does it check deadline, nonce and allowance, then _checkSignature (2003-2018) recovers with precompile 0x01 and reverts InvalidSignature unless the result equals the taker. An empty result, as EIP-8151 gives for an account with real code, reverts. execute (11450-11462) through AllowanceHolder pulls tokens with AllowanceHolder.transferFrom from a plain allowance (10928-10929). No owner, pause or stored flag sits on this path: the Settler code reads constants and transient storage only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the runtime code holds neither 0x1626ba7e nor its shifted form.
- Ruled out: deriveEOA (lines 1629-1654) also calls ecrecover, but as curve arithmetic with no signer, and nothing in the source calls it.
- Ruled out: Permit2 signatures (TRANSFER_FROM, VIPs) are checked by Permit2, another contract, not by this code.
- Ruled out: a proxy: the tool reads no implementation and upgradeable no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
