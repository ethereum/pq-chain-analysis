---
id: eightnaponchainprojectv1-73d9ac8d-stipend-locked-payout
format: 2
title: "One payee's code locks an NFT sale's proceeds for both teams"
status: confirmed
severity: INFORMATIONAL
justification: "Both teams are paid in one call by transfer; if one's code refuses it, neither is paid, and nothing changes that."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  name: "EightNapOnChainProjectV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73d9ac8dd051597788b76606011bef8941aa24e8#code
  proxy_of: "0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1"
  copies: 2
  family: '0xd4e611344175274d945ccced8f235642224fcaa541ae8576aa81478470bd20b5'
  upgradeable: "no"
  admin: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
value:
  usd: 511
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw before either team's account takes code that refuses 2,300 gas, and pay with call in the next sale contract."
evidence_level: source
checks:
- id: withdraw
  source: "0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1"
  file: EightNapOnChainProject.sol
  line: 500
  has: "function withdraw() public {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1"
  file: EightNapOnChainProject.sol
  lines: [502, 504]
  has: "(msg.sender == project.eightNap ||"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1"
  file: EightNapOnChainProject.sol
  lines: [517, 519]
  has: "project.eightNap.transfer(eightNapBalance);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  data: "0x3ccfd60b"
  from: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  is: "0x"
  says: "withdraw, sent by 8NAP, pays every payee today"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  data: "0x3ccfd60b"
  from: "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  override:
    "0x9ff68454dfe129322dea84266fd1cbba5e6334a1":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 8NAP has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  data: "0x3ccfd60b"
  from: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  override:
    "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: code-1
  code: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  is: delegation
  says: "8NAP has an EIP-7702 delegation at the block"
  for: [notes]
- id: code-2
  code: "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  is: empty
  says: "256ART has no code at the block"
  for: [notes]
- id: slot-1
  storage: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  slot: "0xa0"
  is: "0x0000000000000000000000000000000000000000000000000482a1c730008000"
  says: "the amount to withdraw is 0.325 ETH, the whole balance"
  for: [notes, whose]
- id: slot-2
  storage: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  slot: "0xa9"
  is: "0x0001f40005dc0003e80001f49ff68454dfe129322dea84266fd1cbba5e6334a1"
  says: "the artist is 8NAP's account"
  for: [notes, whose]
- id: slot-3
  storage: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  slot: "0xaa"
  is: "0x00000151800000006a7ca6909ff68454dfe129322dea84266fd1cbba5e6334a1"
  says: "8NAP's account"
  for: [notes, whose]
- id: slot-4
  storage: "0x73d9ac8dd051597788b76606011bef8941aa24e8"
  slot: "0xa7"
  is: "0x0000000000470de4df8200004d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  says: "256ART's account"
  for: [notes, whose]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x73d9ac8dd051597788b76606011bef8941aa24e8"]
  is: 325000000000000000
  says: "the contract holds 0.325 ETH"
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (517-519) pays both teams by transfer in one call; push-coded-1/2 revert with code at either; _withdrawable equals the 0.325 ETH balance; no payee setter"
  claims: "ac44d7c4e991c8ab360a105d930eb0ebb820e7af4efb381f64a326c8bed13213"
related: []
---

## What happens

This NFT sale keeps the mint payments and pays 8NAP and 256ART their shares in one call, each with transfer. If either team's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the money stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x73d9ac8dd051597788b76606011bef8941aa24e8#code) holds 0.325 ETH, all of it sale proceeds; no function changes a payee and no other function sends that ETH.

## Reviewer notes

### Mechanism

withdraw() (line 500) takes three senders: 8NAP, the artist and 256ART (502-504). It clears _withdrawable and pays 15%, 5% and the rest with transfer (517-519), so one failure reverts all of it. The payees are fixed when the contract is set up and have no setter. The owner's setters cover the art and the supply only.

Whose money: the shares of a sale between its artist and two platforms, so `whose` is operator. Payees: 8NAP, which is also the artist (0x9ff68454); 256ART (0x4d95b1ea).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,709,000: 0x9ff68454dfe129322dea84266fd1cbba5e6334a1
- Etherscan for 0x73d9ac8dd051597788b76606011bef8941aa24e8: verified, name EightNapOnChainProjectV1
- Sourcify for 0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1: verified, name EightNapOnChainProjectV1
- value at block 26,709,000: 0.33 ETH + 0 priced tokens = $511
- Executed as read-only calls at the block: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.
- Slot 160 (_withdrawable) equals the balance, 0.325 ETH, so nothing is owed to minters or bidders.
- Ruled out here, open in a clone set up for auctions: placeBid refunds the last bidder by transfer (line 365) and claim pays a revealer's discount the same way. This sale has no auction supply left, so no auction can start.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run at the block, plain (it pays) and with storage-writing code at each team in turn (it reverts for both); _withdrawable equals the balance. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
