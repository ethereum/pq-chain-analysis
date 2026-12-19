---
id: wow-c1a047b7-signed-shortcut-lost
format: 2
title: WOW holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; approve by a direct call still sets the
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  name: WOW
  code: verified
  code_url: https://etherscan.io/address/0xc1a047b7f4b86f00e29f1ad7a48de855f251c050#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  whose: mixed
  basis: held
activity:
  txs_90d: 258
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  file: WOW.sol
  line: 1153
  has: function permit(address holder, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-recover
  source: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  file: WOW.sol
  lines:
  - 1164
  - 1166
  has: 'require(err == ECDSA.RecoverError.NoError && recovered == holder, "WOW: invalid permit");'
  says: permit recovers the signer with ECDSA, requires it to be the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  file: WOW.sol
  lines:
  - 1136
  - 1137
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  fn: name()(string)
  is: World of Whales
  says: the token's name on chain
  for:
  - what
- id: forward
  source: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  file: WOW.sol
  lines:
  - 1445
  - 1466
  has: uint256 devEth = balance - reserved;
  says: the ETH held is owed partly to the game controller for players and the rest goes to the treasury wallet
  for:
  - whose
- id: bag-pending
  call: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  fn: bagEthPending()(uint256)
  is: '1288365070516068'
  says: part of the ETH held is owed to the players' bag at the block
  for:
  - whose
- id: trading
  call: '0xc1a047b7f4b86f00e29f1ad7a48de855f251c050'
  fn: tradingOpen()(bool)
  is: 'true'
  says: trading is open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1a047b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: World of Whales token: permit accepts only an ECDSA signature recovering the holder, no ERC-1271
    path; approve works directly. INFORMATIONAL PQ-19 notice, not LOW; whose mixed (part owed to the game controller,
    the rest to the treasury). Owner renounced, not a proxy. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (WOW.sol:1164-1166) requires the tryRecover result to equal holder with no ERC-1271 branch; approve (1136-1137) sets the same allowance by direct call"
  claims: "b6576499030c10868e116bde9647accc5fb03507d78a1173a04b984b0da07b99"
related: []
---

## What happens

The World of Whales token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve keeps working, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc1a047b7f4b86f00e29f1ad7a48de855f251c050#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (lines 1153-1167) builds the EIP-712 digest with the holder's nonce, calls ECDSA.tryRecover and requires no error and recovered == holder, then calls _approve(holder, spender, value). There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder. approve (lines 1136-1139) calls _approve(msg.sender, spender, amount) with no signature, so the same allowance stays settable by a direct call. The contract holds about 0.0039 ETH of swapped tax: bagEthPending (0.00129 ETH at the block) is owed to the game controller for players, and _forwardTaxEth sends the rest to the treasury wallet (lines 1447-1466).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1164-1165).
- Ruled out: another recovery in the code: tryRecover is called only in permit; the other ECDSA functions are the unused library.
- Ruled out: a rated effect with nobody migrating: the recovery is called through Solidity's ecrecover with all gas, not a fixed amount; the 30,000-gas calls in _forwardTaxEth are plain ETH payments, not recoveries.
- Ruled out: an unused address: tradingOpen is true at the block and the dossier lists 258 transactions in the 90 days before it.
- Ruled out: copies or proxies: copies_at_block has no runner for this address and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
