---
id: twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout
format: 2
title: "One payee's code locks an art sale's proceeds for artist and platform"
status: confirmed
severity: INFORMATIONAL
justification: "Artist and platform are paid in one call by transfer; if the platform's code refuses it, the artist is not paid either."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  name: "TwoFiveSixProjectDefaultV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d#code
  proxy_of: "0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8"
  copies: 31
  family: '0xfd8403552268d6d995b9c08e303043536e4a96b855e6d5181a3eff3f9c40462f'
  upgradeable: "no"
  admin: "0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3"
value:
  usd: 47
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw before either payee's account takes code that refuses 2,300 gas, and pay with call in the next sale contract."
evidence_level: source
checks:
- id: withdraw
  source: "0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8"
  file: TwoFiveSixProjectDefault.sol
  line: 337
  has: "function withdraw() public {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8"
  file: TwoFiveSixProjectDefault.sol
  lines: [339, 340]
  has: "msg.sender != project.receivers[0] &&"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8"
  file: TwoFiveSixProjectDefault.sol
  line: 390
  has: "project.receivers[i].transfer(payment);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: pay-rest
  source: "0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8"
  file: TwoFiveSixProjectDefault.sol
  line: 397
  has: "payable(owner()).transfer(remainingBalance);"
  says: "the rest goes out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  data: "0x3ccfd60b"
  from: "0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3"
  is: "0x"
  says: "withdraw, sent by the artist, pays every payee today"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  data: "0x3ccfd60b"
  from: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  override:
    "0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  data: "0x3ccfd60b"
  from: "0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3"
  override:
    "0x4c1eafcbb3394044009012736293e00cec6e67e2":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: code-1
  code: "0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3"
  is: empty
  says: "the artist has no code at the block"
  for: [notes]
- id: code-2
  code: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  is: empty
  says: "256ART has no code at the block"
  for: [notes]
- id: slot-1
  storage: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  slot: "0xc03004e3ce0784bf68186394306849f9b7b1200073105cd9aeb554a1802b58fd"
  is: "0x000000000000000000000000f597b06dec4280cd4ba4bf044e70bcd8db61fda3"
  says: "the first receiver is the artist"
  for: [notes, whose]
- id: slot-2
  storage: "0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"
  slot: "0xc03004e3ce0784bf68186394306849f9b7b1200073105cd9aeb554a1802b58fe"
  is: "0x0000000000000000000000004c1eafcbb3394044009012736293e00cec6e67e2"
  says: "the second receiver is 256ART's account"
  for: [notes, whose]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d"]
  is: 30000000000000000
  says: "the contract holds 0.03 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (337-397) pays receivers and owner by transfer in one call; push-coded-1/2 revert with code at either; receivers have no setter"
  claims: "b1bd5686cb22a10895d5a5fdb412a947a7838049bb2d74d19746b55ff93f08ca"
related: []
---

## What happens

This art sale keeps the mint payments and pays the platform 256ART and the artist in one call, each with transfer. If the platform's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the artist's share stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d#code) holds 0.03 ETH of sale proceeds; the owner has no setter for the platform's account, and no other function sends that ETH.

## Reviewer notes

### Mechanism

withdraw() (line 337) takes the first two receivers as senders (339-340). It pays every receiver after the first its share (390) and the rest to the owner (397), each with transfer, so one failure reverts all of it. The receivers have no setter. The artist can still pass its own leg to another account by transferring ownership; nobody can change the platform's.

Whose money: the shares of a sale between its artist and the platform, so `whose` is operator. Payees: the artist, who owns the contract (0xf597b06d); 256ART (0x4c1eafcb).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,709,000: 0xf597b06dec4280cd4ba4bf044e70bcd8db61fda3
- Etherscan for 0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d: verified, name TwoFiveSixProjectDefaultV2
- Sourcify for 0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8: verified, name TwoFiveSixProjectDefaultV2
- value at block 26,709,000: 0.03 ETH + 0 priced tokens = $47
- Executed as read-only calls at the block: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.
- Not this pattern: claimRebate (line 289) pays a minter its rebate by transfer. Anyone may call it, but a failed call undoes itself and the minter can claim with its own transaction. This sale has a fixed price, so it owes no rebate.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run at the block, plain (it pays) and with storage-writing code at the artist and at 256ART in turn (it reverts for both). The platform's receiver has no setter. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
