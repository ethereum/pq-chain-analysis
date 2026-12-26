---
id: omniversalescrow-a9a239cb-stipend-locked-payout
format: 2
title: "Escrow can only pay its two parties by a transfer the other side sends"
status: confirmed
severity: INFORMATIONAL
justification: "The depositor or arbiter releases and loses nothing if it fails; a coded payee's ETH stays in the escrow."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"
  name: "OmniversalEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or credit a payout that the payee can withdraw to another address, in a new deployment."
evidence_level: source
checks:
- id: release
  source: "0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"
  file: contracts/external/OmniversalEscrowEntry.sol
  line: 143
  has: "function releaseEscrow(bytes32 escrowId) external inState(escrowId, EscrowState.Funded) {"
  says: "the release call"
  for: [what, evidence-1]
- id: who
  source: "0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"
  file: contracts/external/OmniversalEscrowEntry.sol
  line: 145
  has: "msg.sender == escrow.depositor || msg.sender == escrow.arbiter"
  says: "the depositor or the arbiter releases; anyone may once a release time has passed"
  for: [what, evidence-1, justification]
- id: pay
  source: "0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"
  file: contracts/external/OmniversalEscrowEntry.sol
  line: 150
  has: "payable(escrow.beneficiary).transfer(escrow.amount);"
  says: "the release pays the beneficiary by a 2,300-gas transfer"
  for: [what, evidence-1, justification, action]
- id: refund
  source: "0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"
  file: contracts/external/OmniversalEscrowEntry.sol
  line: 158
  has: "payable(escrow.depositor).transfer(escrow.amount);"
  says: "a refund, sent by the arbiter or the beneficiary, pays the depositor the same way"
  for: [what, evidence-1]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7f001ac085000000000000000000000000bebebebebebebebebebebebebebebebe6000527fbebebebe00000000000000000000000000000000219ab540356cbb839cbe05306020527f3d7705fa0000000000000000000000000000000000000000000000000de0b6b36040527fa7640000000000000000000000000000000000000000000000000000000000006060527f00000000000000000000000000000000000000000000000000000000000000006080527f000001600000000000000000000000000000000000000000000000000000000060a0527f000000010000000000000000000000000000000000000000000000000000000060c0527f000000000000000000000000000000000000000000000000000000000000000060e0527f0000000000000000000000000000000000000000000000000000000000000000610100527f0000000000000000000000000000000000000000000000000000000000000000610120527f0000000000000000000000000000000000000000000000000000000000000000610140527f000001a000000000000000000000000000000000000000000000000000000000610160527f0000000345544800000000000000000000000000000000000000000000000000610180527f00000000000000000000000000000000000000000000000000000000000000006101a0527f000000016b0000000000000000000000000000000000000000000000000000006101c0527f00000000000000000000000000000000000000000000000000000000000000006101e05260206130006101e46000600073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af1507ff8e65d6100000000000000000000000000000000000000000000000000000000600052613000516004526000600060246000670de0b6b3a764000073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af1612000527fbf89fc61000000000000000000000000000000000000000000000000000000006000526130005160045273bebebebebebebebebebebebebebebebebebebebe31611fe0526000600060246000600073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af161200052611fe05173bebebebebebebebebebebebebebebebebebebebe3103612020526040612000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "a depositor creates and funds an escrow of 1 ETH and releases it: the beneficiary gets 1 ETH"
  for: [what, evidence-2, justification]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7f001ac085000000000000000000000000bebebebebebebebebebebebebebebebe6000527fbebebebe00000000000000000000000000000000219ab540356cbb839cbe05306020527f3d7705fa0000000000000000000000000000000000000000000000000de0b6b36040527fa7640000000000000000000000000000000000000000000000000000000000006060527f00000000000000000000000000000000000000000000000000000000000000006080527f000001600000000000000000000000000000000000000000000000000000000060a0527f000000010000000000000000000000000000000000000000000000000000000060c0527f000000000000000000000000000000000000000000000000000000000000000060e0527f0000000000000000000000000000000000000000000000000000000000000000610100527f0000000000000000000000000000000000000000000000000000000000000000610120527f0000000000000000000000000000000000000000000000000000000000000000610140527f000001a000000000000000000000000000000000000000000000000000000000610160527f0000000345544800000000000000000000000000000000000000000000000000610180527f00000000000000000000000000000000000000000000000000000000000000006101a0527f000000016b0000000000000000000000000000000000000000000000000000006101c0527f00000000000000000000000000000000000000000000000000000000000000006101e05260206130006101e46000600073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af1507ff8e65d6100000000000000000000000000000000000000000000000000000000600052613000516004526000600060246000670de0b6b3a764000073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af1612000527fbf89fc61000000000000000000000000000000000000000000000000000000006000526130005160045273bebebebebebebebebebebebebebebebebebebebe31611fe0526000600060246000600073a9a239cbe8a447c0a2483b12e504d8d0f75d22945af161200052611fe05173bebebebebebebebebebebebebebebebebebebebe3103612020526040612000f3"
    "0xbebebebebebebebebebebebebebebebebebebebe":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the same with code at the beneficiary that needs more than 2,300 gas: the release fails and nothing is paid"
  for: [what, evidence-2, justification]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aefd-24bb-742e-b229-c0e28fca3e4d, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain releases 1 ETH, push-coded reverts the release; refund and resolveDispute pay only the other party (158, 173-176); no owner sweep"
  claims: "05a6facb224dd9f104ec4d418406394d23a3405c764ebac4049789780a03217e"
related: []
---

## What happens

This escrow holds a depositor's ETH and pays it to a beneficiary, or back, by a 2,300-gas transfer. The other party or an arbiter sends the payout. If the payee's account has code that can't take the stipend, the payout reverts and the ETH can only go to the other party.

## Evidence

- [releaseEscrow](https://etherscan.io/address/0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294#code) is sent by the depositor or the arbiter and pays the beneficiary with `transfer`; refundEscrow, sent by the arbiter or the beneficiary, pays the depositor the same way.
- Run at the block on the [deployed contract](https://etherscan.io/address/0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294#code), an escrow of 1 ETH is created, funded and released: a plain beneficiary gets it, a coded one makes the release fail.

## Reviewer notes

### Mechanism

createEscrow is open to all callers; fundEscrow is the depositor's and takes exactly escrow.amount in ETH. releaseEscrow (line 143) is for the depositor, the arbiter, or anyone once a release time has passed, and pays escrow.beneficiary with transfer (150). refundEscrow (154) is for the arbiter or the beneficiary and pays the depositor with transfer (158). resolveDispute (169) is for the arbiter and pays one of the two with transfer (173, 176). A payee whose account needs more than 2,300 gas makes each of these revert, and the escrow stays funded: it can still go to the other party, never to that payee. When a release time is set the beneficiary can send the release itself, which warms its account, but code that writes storage on receive still refuses. No other function sends ETH, and there is no owner sweep.

### Checks

- eth_getCode at block 26,709,000: 6,220 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0xa9a239cbe8a447c0a2483b12e504d8d0f75d2294: verified, name OmniversalEscrow
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as a read-only call at the block, from a stand-in for the depositor.
- It holds no ETH at the block; a new escrow can still be opened.
- The asset type is only a label: fundEscrow and the payouts move ETH whatever it says.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 from a scan of code created after block 26,438,999.
- 2026-12-25: confirmed (#5440): releaseEscrow, refundEscrow and resolveDispute re-read in the verified source, and the release re-run with storage-writing code at the beneficiary: it reverts and the escrow stays funded. No owner sweep. INFORMATIONAL under R3: only the payee who takes code loses.
