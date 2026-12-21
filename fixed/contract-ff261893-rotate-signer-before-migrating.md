---
id: contract-ff261893-rotate-signer-before-migrating
format: 2
title: Payout worker must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop if the worker's account takes real code; the owner can set a new worker key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  code: bytecode
  code_url: https://etherscan.io/address/0xff2618931df61f0cc22b3decc5bb0e4bd444ee17#code
  copies: 2
  family: 047762b38c605aac6e86582678051610
  upgradeable: 'no'
  admin: '0x8a0d67a35688b5ede79d057074b838816ed6c4be'
value:
  usd: 4312
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new worker key with setWorker before the current worker's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  has: 5afa158015
  says: the payout calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp-worker
  bytecode: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  has: 602060405103516001600160a01b0316146103fe
  says: the recovered address must equal the worker read from slot 1, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setworker
  bytecode: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  has: 5b600080546001600160a01b031633146105bc57600080fd5b50600180546001600160a01b0383166001600160a01b0319909116178155919050
  says: setWorker requires the caller to be the owner (slot 0) and writes the new worker into slot 1
  for:
  - action
  - justification
- id: sel-setworker
  selector: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  fn: setWorker(address)
  says: the code dispatches setWorker(address)
  for:
  - action
- id: sel-claim
  bytecode: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  has: 63367fe139
  says: the code dispatches the signed payout function 0x367fe139
  for:
  - what
- id: worker
  call: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  fn: worker()(address)
  is: '0xad43cf0628d1ea670d727dcba0227b143c2d538c'
  says: the worker key at the block
  for:
  - what
- id: worker-eoa
  code: '0xad43cf0628d1ea670d727dcba0227b143c2d538c'
  is: empty
  says: the worker account has no code at the block
  for:
  - what
- id: owner
  call: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  fn: owner()(address)
  is: '0x8a0d67a35688b5ede79d057074b838816ed6c4be'
  says: the owner who can call setWorker
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x8a0d67a35688b5ede79d057074b838816ed6c4be'
  min: 56
  says: the owner is a key that has sent transactions
  for:
  - action
- id: closed
  call: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  fn: closed()(bool)
  is: 'false'
  says: payouts are not closed at the block
  for:
  - what
- id: tx2019
  tx: '0x982f9f900652092829c80a3c58309831bba0a469032547381f0642d8a8b61a22'
  to: '0xff2618931df61f0cc22b3decc5bb0e4bd444ee17'
  ok: true
  says: a 2019 signed payout that succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff261893, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: ETH payouts need the stored worker key''s signature; the owner can
    set a new worker with setWorker. Not PQ-15: the owner can already void a held payout without migrating (teamWithdraw,
    full balance; setClosed), so a notice (patterns.md step 2). Re-rated from LOW to INFORMATIONAL PQ-17; payouts
    open but dormant (last signed payouts 2019, no calls in 90 days); holds 2.39 ETH (whose open). Payout sends
    use the 2,300-gas stipend pattern with revert. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: the payout's ecrecover forwards all gas and must equal the stored worker, which has no code, and an owner key that has sent transactions can replace it with setWorker. PQ-17 INFORMATIONAL with liveness impact follows the rules, and the open question about whose ETH it is rightly keeps the card a candidate."
  claims: "2532b10643e3932974dec8e871c829d465ae65afe6f55b46c57ebc960baa856f"
related: []
---

## What happens

This contract pays out ETH when a worker key signs the payout; anyone can submit the signed payout. If the worker's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Payouts are open at the block; signed payouts ran in 2019.

## Evidence

- [Bytecode](https://etherscan.io/address/0xff2618931df61f0cc22b3decc5bb0e4bd444ee17#code): the payout recovers the signer and requires it to equal the stored worker.
- [A 2019 payout](https://etherscan.io/tx/0x982f9f900652092829c80a3c58309831bba0a469032547381f0642d8a8b61a22) sent by a user with the worker's signature.

## Reviewer notes

### Mechanism

Function 0x367fe139(uint8,bytes32,address,uint256,address,uint256,uint256) (bytecode 0x324-0x50b): reverts if closed (slot 2 bit 160), hashes the payout fields, calls ecrecover with all gas (GAS STATICCALL at 0x3cf), requires the result to equal slot 1 (worker), requires the payout id unused (mapping slot 4) and the chain byte equal to slot 2 bits 168, credits mapping slot 3, marks the id used and sends ETH to the recipient. No caller check, no ERC-1271. setWorker (0x5a4) writes slot 1 and requires msg.sender == slot 0 (owner). At the block: worker 0xad43…538c (no code), owner 0x8a0d…c4be (no code, nonce 56), closed false, chain 1, 2.3895 ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery forwards all gas (GAS before STATICCALL), so no gas fault.
- Ruled out: rechecked voucher (rated): the owner can replace the worker and the team address can withdraw the balance (teamWithdraw), so the operator can already take back what a payout relies on; a notice.
- Ruled out: ERC-1271 or a second signer path: none in the bytecode; the only signed function compares with slot 1.
- Ruled out: closed for good: closed() is false at the block and the owner is a live key with no code.

### Questions

- Whose money the 2.3895 ETH is (users' pending payouts or the team's) is not shown by any read; the team address can withdraw it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
