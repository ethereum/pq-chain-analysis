---
id: policyexecutor-e5e0f024-rotate-signer-before-migrating
format: 2
title: Automated swaps stop for session keys whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a session key's account moves to real code; its user can revoke that session and set
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  name: PolicyExecutor
  code: verified
  code_url: https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code
  copies: 1
  admin: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke the session and create one with a new session key before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  file: src/PolicyExecutor.sol
  lines:
  - 374
  - 375
  has: require(signer == session.sessionKey, "Invalid signature");
  says: the swap signature is recovered with ECDSA and must equal the session's stored key
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  file: src/PolicyExecutor.sol
  line: 400
  has: IERC20(tokenIn).safeTransferFrom(session.user, address(this), amountIn);
  says: the swap pulls the tokens from the session's user
  for:
  - what
- id: keeper
  source: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  file: src/PolicyExecutor.sol
  line: 418
  has: external nonReentrant notPaused onlyKeeper returns (uint256 amountOut)
  says: only an authorized keeper can execute a swap, when the contract is not paused
  for:
  - what
- id: revoke
  source: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  file: src/PolicyExecutor.sol
  lines:
  - 330
  - 334
  has: session.active = false;
  says: the session's user can deactivate it
  for:
  - action
  - evidence-2
  - justification
- id: create
  source: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  file: src/PolicyExecutor.sol
  lines:
  - 311
  - 313
  has: 'sessionKey: sessionKey,'
  says: createSession stores a session key the caller chooses, with the caller as its user
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xe5e0f024d8edc1f890e245be302402610c34da33'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e5e0f024, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PolicyExecutor: a keeper swaps a user''s tokens when the user''s chosen session key signs the
    swap with ECDSA, with no ERC-1271 path, so that session''s swaps stop if the key''s account takes real code;
    the user can revoke the session and create one with a new key. The author corrected the old claim, which took
    the keeper functions for the rotatable signer. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. The
    refuter agreed; it noted the action is the session user''s step, which the card''s wording carries. No corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 374-375 require digest.recover(signature) == session.sessionKey with no ERC-1271 path; revokeSession (330-336) and createSession (311-313) let the user replace the key."
  claims: "88e713d6b024879d0775bdc2ab2810f5e9f81a375b129b34e01a6697cc3c7c9d"
related: []
---

## What happens

This contract lets an authorized keeper swap a user's tokens within the user's limits, if the session key the user chose signs the swap with ECDSA. If that key's account takes real code, its swaps stop; an EIP-7702 delegation keeps working.

## Evidence

- [_validateAndPrepare](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) recovers the signer with ECDSA and requires it to equal the session's stored key.
- [revokeSession and createSession](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) let the user end a session and open one with another key.

## Reviewer notes

### Mechanism

executeSwap, executeMultiHopSwap and executeSwapToETH (onlyKeeper, notPaused) call _validateAndPrepare (lines 341-402): it builds the EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (line 374) and requires it to equal session.sessionKey (line 375), then pulls amountIn from session.user with transferFrom (line 400). The session key is stored by createSession (lines 296-328), called by the user, who becomes session.user; revokeSession (lines 330-336) lets that user deactivate it. A user whose session key moves to real code ends that session and creates a new one with another key. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a session key with code: _validateAndPrepare uses only ECDSA.recover (lines 374-375).
- Ruled out: a rated issue: the recovery goes through the ecrecover precompile with all gas forwarded by OpenZeppelin's ECDSA, no fixed gas amount; no signature that another party already acted on is checked later.
- Ruled out: a paused signed path: paused() is false at the block.
- Ruled out: keepers are checked by msg.sender (line 150), not by signature, so they are not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
