---
id: arcxtokenv2-1321f1f1-signed-shortcut-lost
format: 2
title: ARCX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  name: ArcxTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x1321f1f1aa541a56c31682c57b80ecfccd9bb288#code
  copies: 1
  upgradeable: 'no'
  admin: '0x859a95b2b50c1fc25560a2c6dad5b3d0ba34b6e9'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/BaseERC20.sol
  lines:
  - 205
  - 226
  has: _approve(owner, spender, value);
  says: permit sets the allowance after _permit accepts the signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/Permittable.sol
  line: 107
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/Permittable.sol
  line: 115
  has: recoveredAddress != address(0) && owner == recoveredAddress
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/BaseERC20.sol
  lines:
  - 157
  - 166
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature or pause check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  fn: symbol()(string)
  is: ARCX
  says: the token's symbol is ARCX
  for:
  - what
- id: paused
  call: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  fn: isPaused()(bool)
  is: true
  says: the token is paused
  for:
  - evidence-3
  - what
- id: tf-paused
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/ArcxTokenV2.sol
  lines:
  - 138
  - 167
  has: public isNotPaused returns (bool) { _transfer(sender, recipient, amount);
  says: transfer and transferFrom carry the pause modifier
  for:
  - evidence-3
  - what
- id: set-pause
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/ArcxTokenV2.sol
  lines:
  - 204
  - 214
  has: msg.sender == pauseOperator
  says: only the pause operator sets the pause
  for:
  - evidence-3
- id: pause-op
  call: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  fn: pauseOperator()(address)
  is: '0x3D5bD2215eeE917b1bE9F1d934BB05F20D895fd7'
  says: the pause operator
  for:
  - notes
- id: pause-op-live
  nonce: '0x3d5bd2215eee917b1be9f1d934bb05f20d895fd7'
  is: 427
  says: the pause operator has sent 427 transactions
  for:
  - notes
- id: pause-op-eoa
  code: '0x3d5bd2215eee917b1be9f1d934bb05f20d895fd7'
  is: empty
  says: the pause operator is an account with no code
  for:
  - notes
- id: owner
  call: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  fn: owner()(address)
  is: '0x859A95b2b50c1FC25560A2C6daD5b3D0ba34B6E9'
  says: the owner is a Safe
  for:
  - notes
- id: owner-safe
  call: '0x859a95b2b50c1fc25560a2c6dad5b3d0ba34b6e9'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - notes
- id: update-op
  source: '0x1321f1f1aa541a56c31682c57b80ecfccd9bb288'
  file: contracts/token/ArcxTokenV2.sol
  lines:
  - 193
  - 202
  has: onlyOwner { pauseOperator = _newPauseOperator;
  says: the owner can replace the pause operator
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1321f1f1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ARCX permit is ECDSA only, direct approve remains and is not gated by the
    pause; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ARCX holders whose accounts take real code lose permit: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this issue"
  claims: "bf74fa1806dd60b51b30a22965502d6a4bdc5b314ebc06741c0fb34f6d0edf95"
related: []
---

## What happens

The ARCX token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Transfers are paused; permit and approve still set allowances. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1321f1f1aa541a56c31682c57b80ecfccd9bb288#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1321f1f1aa541a56c31682c57b80ecfccd9bb288#code) sets the caller's own allowance without a signature.
- [isPaused](https://etherscan.io/address/0x1321f1f1aa541a56c31682c57b80ecfccd9bb288#readContract) is true, so transfer and transferFrom revert until the pause operator lifts the pause.

## Reviewer notes

### Mechanism

permit (BaseERC20.sol, lines 205-226) calls _permit (Permittable.sol, lines 65-119): it checks the deadline (0 means none), builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 107) and requires it to be non-zero and equal to the holder (line 115); permit then sets the allowance. approve (BaseERC20.sol, lines 157-166) sets the caller's allowance directly. Neither permit nor approve has the pause modifier, so both work while the token is paused; transfer and transferFrom (ArcxTokenV2.sol, lines 138-167) carry isNotPaused, so an allowance cannot be spent until the pause is lifted. setPause (lines 204-217) is callable by pauseOperator, an account with no code that has sent 427 transactions; the owner, a Safe 1.1.1 with threshold 2, can replace the pause operator with updatePauseOperator (lines 193-202). The contract is not a proxy and has no upgrade path. Under EIP-8151 ecrecover returns no address for a holder whose account has real code, so its permits are refused; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and _permit has no code branch.
- Ruled out: Another signed function: permit is the only function that recovers a signature (Permittable.sol line 107 is the only ecrecover).
- Ruled out: The signed path closed for good: permit is not gated by the pause, and the pause itself can be lifted by a live pause operator or a pause operator the owner Safe appoints.
- Ruled out: Money at stake through permit: permit only sets an allowance, and the holder can set the same allowance with approve, so whose is left empty.
- Ruled out: A failing replay: the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
