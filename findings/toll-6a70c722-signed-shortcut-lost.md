---
id: toll-6a70c722-signed-shortcut-lost
format: 2
title: TOLL holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988'
  name: toll
  code: verified
  code_url: https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: 'Holders: before moving your account to real code, plan to call approve directly; signed permits stop counting
  for you.'
evidence_level: source
checks:
- id: recover
  source: '0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988'
  file: Toll.sol
  line: 86
  has: return ecrecover(digest, v, r, s);
  says: the signature is recovered with plain ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988'
  file: Toll.sol
  lines:
  - 231
  - 236
  has: if (signer == address(0) || signer != owner) revert signature();
  says: permit requires the recovered address to equal the owner named in the call, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988'
  file: Toll.sol
  lines:
  - 149
  - 152
  has: _approve(_sender(), spender, value, true);
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988'
  fn: totalSupply()(uint256)
  args: []
  is: '970900000000000000000000000'
  says: the token has 970,900,000 TOLL issued, held by its holders
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a70c722, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TOLL token (verified): permit recovers the signer with plain ecrecover and requires the owner
    named in the call, with no ERC-1271 branch; approve grants the same allowance directly. A holder whose account
    takes real code loses only permit: PQ-19, INFORMATIONAL (was LOW). Live at the block: no flag, pause, window
    or cap, only the deadline and nonce; supply 970,900,000. The contract has no owner or admin, so the action is
    addressed to holders. Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires sig.recover (bare ecrecover, Toll.sol:83-86) == owner (:231-232); approve sets the same allowance directly (:149-152); only deadline and nonce guard permit, so it is live"
  claims: "0a5edfa0482b3ac6e6ee43036aeddeeeacf9d7b647950197d533fb816dd885ae"
related: []
---

## What happens

TOLL is a fixed-supply token whose permit sets an allowance from the holder's ECDSA signature, checked against the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code) recovers the signer with plain ecrecover and requires it to equal the named owner; approve does the same act without a signature.

## Reviewer notes

### Mechanism

permit (Toll.sol lines 218-237) checks the deadline (227), builds the EIP-712 digest with the owner's nonce, recovers the signer through library sig (lines 83-87: low-s and v checks, then bare ecrecover at line 86), and reverts unless the recovered address equals the owner argument (line 232); it then bumps the nonce and sets the allowance. There is no ERC-1271 or code-size branch. approve (lines 149-152) sets the same allowance for msg.sender with no signature. The path is live at the block: its only guards are the per-signature deadline and the per-owner nonce; there is no pause, cap, window or owner in the code, and the supply was minted once in the constructor (line 291).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: permit has no ERC-1271 or code-size branch (lines 83-87, 231-232).
- Ruled out: path-closed: no pause, cap, phase or owner exists in the code; only the per-signature deadline and per-owner nonce guard permit, so the signed path is live.
- Ruled out: unused-implementation: not a proxy implementation; it holds its own supply (totalSupply 970,900,000 TOLL at the block) and was called by 26 transactions in the 90 days to the block.
- Ruled out: breaks-by-itself: the recovery is a plain Solidity ecrecover that forwards the available gas, so no gas amount is fixed in the code; the dossier lists no replay of this address.
- Ruled out: rechecked-later: permit acts at once on the signature; nothing holds it for a later check.
- Ruled out: screening: the immutable screening contract is asked only when tokens move (lines 294-297), not by permit or approve, so it does not change this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
