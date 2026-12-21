---
id: swapescrowv7-3358c67d-sender-gas-limits
format: 2
title: The operator's gas limit for this escrow is too tight under EIP-8151
status: candidate
severity: LOW
justification: The call needs 181,021 of its 181,646 gas limit today; three cold recoveries cost 9,300 more.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  name: SwapEscrowV7
  code: verified
  code_url: https://etherscan.io/address/0x2d4ab3271780265731b41a6e98aa2d085a0139bc#code
  proxy_of: '0x2d4ab3271780265731b41a6e98aa2d085a0139bc'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the operator re-estimate the gas limit of each escrow call under EIP-8151 and resend any that runs
  out.
evidence_level: onchain
checks:
- id: fwd
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/EscrowFactoryV7.sol
  line: 130
  has: function forward(address token, address dest, uint256 amount, uint256 maxFee, uint256 deadline, bytes[] calldata
    approvals)
  says: forward is the function the cited transaction calls
  for:
  - evidence-2
  - what
- id: appr
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/EscrowFactoryV7.sol
  line: 123
  has: IEscrowFactoryV7(factory).requireApprovals(action, token, target, amount, dataHash, approvalNonce, deadline,
    approvals);
  says: the escrow asks the factory to check the approvals before it moves tokens
  for:
  - evidence-2
  - what
- id: moves
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/EscrowFactoryV7.sol
  line: 137
  has: _safeTransfer(token, dest, amount);
  says: after the check the escrow sends the tokens
  for:
  - what
- id: req
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/ApproverRegistry.sol
  line: 100
  has: function requireApprovals(
  says: the factory's check takes this escrow as msg.sender
  for:
  - evidence-2
  - what
- id: loop
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/ApproverRegistryV2.sol
  line: 97
  has: address signer = _recover(digest, approvals[i]);
  says: 'one recovery per approval: three for this call'
  for:
  - evidence-2
  - justification
  - what
- id: ec
  source: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  file: contracts/ApproverRegistry.sol
  line: 151
  has: address signer = ecrecover(digest, v, r, s);
  says: a plain ecrecover with no gas amount set in the code
  for:
  - evidence-2
  - what
- id: n1271
  bytecode: '0x9003b460c25b26c6b54cec0cc741c2a6a206e98a'
  has: 1626ba7e
  absent: true
  says: the factory's code never asks a signer with code through ERC-1271
  for:
  - notes
- id: s0
  code: '0x23a752fdb2a6d96490bd0d378b1633be29122df8'
  is: empty
  says: the first recovered approver has no code
  for:
  - justification
  - what
- id: s1
  code: '0x2c641fc82b734fada6a7fb6a1dd21d1fb190714e'
  is: empty
  says: the second recovered approver has no code
  for:
  - justification
  - what
- id: s2
  code: '0x73fdefd463a9020d789dd13577dbcce442e88d0d'
  is: empty
  says: the third recovered approver has no code
  for:
  - justification
  - what
- id: op
  code: '0xda09ca33cf4151b3371429419f57afc278518d98'
  is: empty
  says: the sender, the factory's operator, has no code and sets its own gas limit
  for:
  - action
  - what
- id: tx
  tx: '0xddfee4c75ab004293d599e7fac73626b13763110773381b21f3ce3329ccec58c'
  to: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  ok: true
  says: the call to this escrow succeeded today; limit 181,646, least that passes 181,021
  for:
  - action
  - evidence-1
  - justification
  - what
- id: price
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery of a cold account costs 3,100 gas more
  for:
  - evidence-3
  - justification
  - what
- id: rec
  ref: https://github.com/ethereum/pq-chain-analysis/blob/2e6bf8a6f4da0c901ad13e12da37bf1dd65503da/review/data/dossiers.jsonl.gz
  says: 'the study''s record of 0xddfee4c7: today succeeded, eip8151 failed, no more-gas run'
  for:
  - action
  - what
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  is: '0'
  says: the escrow holds no USDT at the block
  for:
  - notes
- id: used
  call: '0x3358c67dec7a40f0309476a07b1c87174bf04762'
  fn: approvalNonce()(uint256)
  is: '1'
  says: the escrow has processed one approval-guarded call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3358c67d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: The escrow clone 0x3358... is affected: a real call to it needs 181,021 of its sender-set 181,646
    gas today (bisected at the pre-transaction block; 181,020 reverts), and the change adds 9,300 for its three
    cold approver recoveries, so it runs out. PQ-18, LOW: the sender''s gas limit is the fix. Candidate: this row''s
    dossier holds no replay, and the study''s record has no more-gas run, so how much more is needed rests on the
    code forwarding all gas; the receipt''s lower gasUsed is post-refund. The recoveries run in the factory''s code,
    which this clone calls, so the factory row was rightly removed and this clone carries the card. Refuter agreed,
    reproducing the bisect.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real call to the escrow clone needs 181,021 of its sender-set 181,646 gas today and the change adds 9,300 for three cold recoveries, so it runs out. PQ-18 and LOW fit; the card is a candidate because no replay of this row is on record."
  claims: "d6736d12a6fb2cec63dba171f6033fe20398adbe3f0ae24572f9c1de8c2fbe11"
related: []
---

## What happens

This escrow moves a customer's tokens when its operator calls it with three approver signatures. A real call to it, sent by the operator, passes with 625 gas to spare under its 181,646 limit. Under EIP-8151 each of its three cold recoveries costs 3,100 more, and that call runs out of gas.

## Evidence

- [The call](https://etherscan.io/tx/0xddfee4c75ab004293d599e7fac73626b13763110773381b21f3ce3329ccec58c) to this escrow succeeds today; its sender allowed 181,646 gas, the least that passes 181,021.
- [forward](https://etherscan.io/address/0x3358c67dec7a40f0309476a07b1c87174bf04762#code) asks the factory to check three approver signatures; the factory recovers each with ecrecover, given all gas.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) charges 3,100 gas more for a successful recovery of a cold account.

## Reviewer notes

### Mechanism

forward (EscrowFactoryV7.sol 130-139) is the function the cited transaction calls on this clone; _approved (123) asks the factory to check the approvals with this escrow as msg.sender. The factory's check (ApproverRegistry.sol 100) loops over the three approvals (ApproverRegistryV2.sol 97) and _recover ends in a plain ecrecover (ApproverRegistry.sol 151) with no gas amount, so the precompile gets all remaining gas. The three signatures of 0xddfee4c7 recover at block 26,341,530 to 0x23a7...2df8, 0x2c64...714e and 0x73fd...8d0d, all with no code and nonce 0 and all in the factory's approver list. So only the price changes: 3,100 more per cold recovery, 9,300 for the call. The receipt reports 151,808 gas used of 181,646, after 29,213 refunded; bisected by eth_call at block 26,341,530, the call completes on 181,021 gas and not on 181,020, 625 below the limit. The study's shipped dossier (key sender-gas-limits|0x9003b460...) records the replay: today succeeded, eip8151 failed at 179,304 gas, no eip8151_more_gas run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code test for a signer with code: the factory's code holds neither isValidSignature selector; it only compares the recovered address with isApprover.
- Ruled out: an unused implementation: the cited call succeeded on this clone and its approvalNonce is 1.
- Ruled out: a signer with code: all three recovered accounts have no code and nonce 0; an EIP-7702 delegation changes nothing.
- Ruled out: a closed path: the operator is still 0xDA09...8D98, approvalsRequired is 3 and the factory is not paused at the block.
- Ruled out: a direct path without the signatures: forward is onlyOperator and calls _approved first; refundToUser only sends to userRefund.
- Ruled out: the code that recovers is the factory's: the clone's own code makes that call out of its gas budget, and the limit is the sender's.
- Ruled out: a bundled step: the input is one forward call to this clone; its only recoveries are this escrow's three approvals.
- Ruled out: the factory's own row was settled as removed because the failing transaction calls this clone; this card is the clone's.
- Ruled out: a claim about funds at risk: the escrow holds no ETH or USDT at the block; the tokens the call moved were the customer's.

### Questions

- The row's own dossier holds no replay: the study's shipped dossier (review/data/dossiers.jsonl.gz, key sender-gas-limits|0x9003b460c25b26c6b54cec0cc741c2a6a206e98a) records today succeeding and eip8151 failing at 179,304 gas for 0xddfee4c7, and no eip8151_more_gas run. That a higher limit makes it pass rests on the code forwarding all gas.
- No check kind pins a gas limit: the 181,646 limit, the 151,808 used and the 181,021 bisect are read from the node, not from a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
