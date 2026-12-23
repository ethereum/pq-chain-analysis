---
id: bunnitoken-b5a45e8f-signed-shortcut-lost
format: 2
title: Bunni LP token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  name: BunniToken
  code: verified
  code_url: https://etherscan.io/address/0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54#code
  copies: 245
  family: 05db643ae3201e6c3754b3570953288b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  line: 708
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: deadline
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  line: 717
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the deadline is permit's only guard before the recovery
  for:
  - what
- id: recover
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  line: 722
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  line: 747
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  lines:
  - 649
  - 655
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lp
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  line: 1206
  has: ERC20 token that represents a user's LP position
  says: the token represents users' LP positions
  for:
  - whose
- id: mint-hub
  source: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  file: BunniToken.sol
  lines:
  - 1234
  - 1235
  has: require(msg.sender == address(hub), "WHO");
  says: only the hub can mint
  for:
  - what
- id: hub
  call: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  fn: hub()(address)
  is: '0xb5087F95643A9a4069471A28d32C569D9bd57fE4'
  says: the token's hub
  for:
  - what
- id: hub-code
  code: '0xb5087f95643a9a4069471a28d32c569d9bd57fe4'
  is: contract
  says: the hub has code at the block
  for:
  - what
- id: supply
  call: '0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54'
  fn: totalSupply()(uint256)
  is: '0'
  says: the supply is zero at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5a45e8f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. BunniToken 0xb5a45e8f''s permit (BunniToken.sol lines 717-747) checks
    only its deadline, recovers the signer with ecrecover and requires the holder, with no ERC-1271 or code check,
    while approve (lines 649-655) works directly: PQ-19, INFORMATIONAL. Nothing pauses either path, so permit is
    live; the supply is 0 at the block and only the hub can mint. 244 other addresses run this code; this card covers
    this address. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BunniToken.sol:708-751) has only a deadline guard and requires ecrecover == owner with no ERC-1271 path; approve (649-655) is the direct twin; node checks for supply and hub pass"
  claims: "3cc65602d6be5f32bcadaaaae7a8b297b56a57ec72ebff38567257d31763de63"
related: []
---

## What happens

This Bunni LP token lets a holder approve a spender with an ECDSA-signed permit, open with no pause, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply is zero at this block; only its hub can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb5a45e8f70c5bd0ee235d1222b836ec194de5d54#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BunniToken.sol, line 708) checks only the deadline (line 717), recovers the signer with ecrecover (line 722) over the EIP-712 digest with the holder's nonce, and requires a nonzero recovered address equal to the holder (line 747) before setting the allowance (line 751). There is no pause or other guard, so the path is live. approve (line 649) sets the caller's own allowance directly. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. totalSupply is zero at block 26,438,999; mint and burn are callable only by the immutable hub (lines 1234-1235), which has code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 245 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: permit is the only ecrecover in the source.
- Ruled out: a gas fault under EIP-8151 alone: ecrecover is called through Solidity's built-in with all remaining gas, and the dossier lists no replays for this code.
- Ruled out: a path closed for good: permit has no pause, owner or window; its only guard is the caller-chosen deadline. The supply is zero at the block, so no holder can use it today until the hub mints.
- Ruled out: other copies (244 addresses run the same code): this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
