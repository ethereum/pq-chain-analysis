---
id: gaslessrelay-ca4aa795-signed-shortcut-lost
format: 2
title: Gasless token transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a user moves its own account to real code; that user can still send tokens directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca4aa7955d78499884723000af28f60b335eca46'
  name: GaslessRelay
  code: verified
  code_url: https://etherscan.io/address/0xca4aa7955d78499884723000af28f60b335eca46#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43c2d9cfed2e0e7eee2948edcec615fb34492147'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 126
impact: liveness
action: Tell users to send tokens themselves once their accounts take real code; this relay accepts only their ECDSA
  signatures.
evidence_level: source
checks:
- id: recover
  source: '0xca4aa7955d78499884723000af28f60b335eca46'
  file: src/GaslessRelay.sol
  lines:
  - 213
  - 214
  has: if (signer != req.from) revert InvalidSignature();
  says: the signer is recovered with ECDSA and must be the request's from
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: executor-only
  source: '0xca4aa7955d78499884723000af28f60b335eca46'
  file: src/GaslessRelay.sol
  lines:
  - 159
  - 165
  has: external onlyExecutor nonReentrant whenNotPaused
  says: execute is called by the executor, while not paused, and verifies the signature
  for:
  - what
- id: transfers
  source: '0xca4aa7955d78499884723000af28f60b335eca46'
  file: src/GaslessRelay.sol
  lines:
  - 263
  - 264
  has: token.safeTransferFrom(req.from, req.to, recipientAmount);
  says: the tokens moved are pulled from the user's own balance
  for:
  - what
  - whose
- id: no-1271
  selector: '0xca4aa7955d78499884723000af28f60b335eca46'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0xca4aa7955d78499884723000af28f60b335eca46'
  fn: paused()(bool)
  is: 'false'
  says: the relay is not paused at the block
  for:
  - what
- id: fee-usdt
  call: '0xca4aa7955d78499884723000af28f60b335eca46'
  fn: flatFees(address)(uint256)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '100000'
  says: a fee is set for USDT, so relayed USDT transfers pass validation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca4aa795, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, corrected by its author after the card check rejected it as unproven: evidence-2 rested on
    replay runs the study''s published replay record does not hold. It now rests on source checks (execute recovers
    the signer with ECDSA and requires req.from, lines 213-214; no isValidSignature in the code), the replay checks
    are gone, evidence_level is source, and the replay result stays in the notes as from the dossier, not re-run.
    The path is live (not paused, executor set, USDT fee set). PQ-19, INFORMATIONAL, as before. The refuter had
    agreed.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires ECDSA.recover to equal req.from (GaslessRelay.sol:213-214), no ERC-1271 selector; path live at the block: not paused, USDT fee 100000, executor set"
  claims: "2c8fafe92403fd0ce71832e09dbf5137994607eebdc4fb4c6fd9f6878fdc1d05"
related: []
---

## What happens

This relay moves a user's tokens when its executor submits a request the user signed with ECDSA. Once the user's account takes real code, the signature no longer counts and the transfer reverts; an EIP-7702 delegation keeps working. It is in use: not paused, with a fee set for USDT.

## Evidence

- [execute](https://etherscan.io/address/0xca4aa7955d78499884723000af28f60b335eca46#code) recovers the signer with ECDSA and reverts unless it is the request's `from`.
- The [verified code](https://etherscan.io/address/0xca4aa7955d78499884723000af28f60b335eca46#code) has no ERC-1271 path, so a signer whose account has real code cannot be asked another way.

## Reviewer notes

### Mechanism

execute (lines 159-177) is callable only by the stored executor and only while not paused. _verifySignature (lines 196-215) builds the EIP-712 digest of the ForwardRequest, recovers the signer with OpenZeppelin ECDSA.recover and reverts InvalidSignature unless it equals req.from. There is no ERC-1271 branch. _executeTransfers (lines 253-274) then pulls the fee and the amount from req.from with transferFrom, using the allowance the user gave the relay. The contract holds no funds; the tokens it moves are the users' own. A user whose account has real code can still move its tokens with a direct token transfer, so nothing is locked; only the gasless relayed path is lost. The code has no proxy and no upgrade function; the owner can pause, set fees and rotate the executor, which does not change who must sign. From the dossier, not re-run: the study's fork replay of tx 0xfd56…4af4 reverted with real code at the signer and passed with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: _verifySignature has none (lines 196-215), and the isValidSignature selector is absent from the code.
- Ruled out: a failure under EIP-8151 alone: the replay's eip8151 run succeeds; the gas cost is not fixed (OpenZeppelin recover forwards all gas through ecrecover).
- Ruled out: another signed step in the replayed transaction: its PermitData has usePermit false, so only this contract's signature check runs; it moves USDT, whose transfer takes no signature.
- Ruled out: a closed path: paused() is false at the block, the executor is set and the USDT fee is 100000; the scan saw 33 recoveries in two weeks.
- Ruled out: the source's header comment speaks of a BSC deployment; the code at this Ethereum address is what Etherscan verified and the replay ran on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
