---
id: royaltysplitter-fbe7d92c-stipend-locked-payout
format: 2
title: "One payee's code locks both teams' royalties in a splitter"
status: confirmed
severity: INFORMATIONAL
justification: "Both teams are paid in one call by transfer; if one's code refuses it, neither is paid, and nothing changes that."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  name: "RoyaltySplitter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591#code
  proxy_of: "0xf2887490c01300c31a98c91ca00ed95db515f83d"
  copies: 25
  family: '0x964df36796a6eedc59a09873e794936f6bbbc8cbdbb380918333c604ed857b4e'
  upgradeable: "no"
  admin:
value:
  usd: 127
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw before either payee's account takes code that refuses 2,300 gas, then point the royalties at a new splitter."
evidence_level: source
checks:
- id: withdraw
  source: "0xf2887490c01300c31a98c91ca00ed95db515f83d"
  file: RoyaltySplitter.sol
  line: 40
  has: "function withdraw() public {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0xf2887490c01300c31a98c91ca00ed95db515f83d"
  file: RoyaltySplitter.sol
  lines: [42, 44]
  has: "(msg.sender == eightNap ||"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0xf2887490c01300c31a98c91ca00ed95db515f83d"
  file: RoyaltySplitter.sol
  lines: [53, 55]
  has: "eightNap.transfer(eightNapBalance);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  data: "0x3ccfd60b"
  from: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  is: "0x"
  says: "withdraw, sent by 8NAP, pays every payee today"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  data: "0x3ccfd60b"
  from: "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  override:
    "0x9ff68454dfe129322dea84266fd1cbba5e6334a1":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 8NAP has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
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
  storage: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  slot: "0x0"
  is: "0x000000000000000000009ff68454dfe129322dea84266fd1cbba5e6334a10001"
  says: "the first payee is 8NAP's account"
  for: [notes, whose]
- id: slot-2
  storage: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  slot: "0x1"
  is: "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b0000000000000000000007d0"
  says: "256ART's account"
  for: [notes, whose]
- id: slot-3
  storage: "0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"
  slot: "0x2"
  is: "0x9ff68454dfe129322dea84266fd1cbba5e6334a10000000000000000000001f4"
  says: "the artist is 8NAP's account"
  for: [notes, whose]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591"]
  is: 45364500000000000
  says: "the contract holds 0.04536 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (RoyaltySplitter.sol:40-55) pays fixed payees by transfer in one call; push-coded-1/2 revert with code at either; no owner, withdrawToken moves only ERC-20s"
  claims: "ccd9522f334aebb5bce45461aab360a25fa5193c1a1e9fab2e6f35354e064d8a"
related: []
---

## What happens

This splitter collects an NFT project's royalties and pays 8NAP and 256ART in one call, each with transfer. If either team's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the royalties stay in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0xf2887490c01300c31a98c91ca00ed95db515f83d#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591#code) holds 0.0454 ETH; it has no owner, no function changes a payee, and no other function sends ETH.

## Reviewer notes

### Mechanism

withdraw() (line 40) takes three senders: 8NAP, the artist and 256ART (42-44). It splits the whole balance and pays each with transfer (53-55), so one failure reverts all of it. The payees are fixed when the contract is set up and have no setter. withdrawToken moves ERC-20 tokens only.

Whose money: an NFT project's royalties, so `whose` is operator. Payees: 8NAP, which is also the artist (0x9ff68454); 256ART (0x4d95b1ea).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0xf2887490c01300c31a98c91ca00ed95db515f83d (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Etherscan for 0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591: verified, name RoyaltySplitter
- Sourcify for 0xf2887490c01300c31a98c91ca00ed95db515f83d: verified, name RoyaltySplitter
- value at block 26,709,000: 0.05 ETH + 1 priced token = $127
- Executed as read-only calls at the block: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run at the block, plain (it pays) and with storage-writing code at each team in turn (it reverts for both). No owner, and withdrawToken moves only ERC-20s. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
