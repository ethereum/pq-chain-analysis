---
id: eightnaperc1155v1-28a6307f-stipend-locked-payout
format: 2
title: "One payee's code locks an art sale's proceeds for all three payees"
status: confirmed
severity: INFORMATIONAL
justification: "All three are paid in one call by transfer; if one's code refuses it, none is paid, and nothing changes that."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  name: "EightNapERC1155V1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28a6307f305b276eaf7099c6996264b11d00fa66#code
  proxy_of: "0xe7bb5687d64350594a8517ffbdc586f7b793e267"
  copies: 15
  family: '0xd58fdf61a86d3a0c4956c2e5da8b59f491df437de48c340806802f96c4bce210'
  upgradeable: "no"
  admin: "0x454ee605b0e070145fadfce49b072b029099078d"
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw before any payee's account takes code that refuses 2,300 gas, and pay with call in the next sale contract."
evidence_level: source
checks:
- id: withdraw
  source: "0xe7bb5687d64350594a8517ffbdc586f7b793e267"
  file: EightNapERC1155.sol
  line: 368
  has: "function withdraw() external {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0xe7bb5687d64350594a8517ffbdc586f7b793e267"
  file: EightNapERC1155.sol
  lines: [370, 372]
  has: "(msg.sender == _eightNap ||"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0xe7bb5687d64350594a8517ffbdc586f7b793e267"
  file: EightNapERC1155.sol
  lines: [383, 385]
  has: "_eightNap.transfer(eightNapBalance);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  data: "0x3ccfd60b"
  from: "0x454ee605b0e070145fadfce49b072b029099078d"
  is: "0x"
  says: "withdraw, sent by the artist, pays every payee today"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  data: "0x3ccfd60b"
  from: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  override:
    "0x454ee605b0e070145fadfce49b072b029099078d":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  data: "0x3ccfd60b"
  from: "0x454ee605b0e070145fadfce49b072b029099078d"
  override:
    "0x9ff68454dfe129322dea84266fd1cbba5e6334a1":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 8NAP has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-3
  call: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  data: "0x3ccfd60b"
  from: "0x454ee605b0e070145fadfce49b072b029099078d"
  override:
    "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: code-1
  code: "0x454ee605b0e070145fadfce49b072b029099078d"
  is: empty
  says: "the artist has no code at the block"
  for: [notes]
- id: code-2
  code: "0x9ff68454dfe129322dea84266fd1cbba5e6334a1"
  is: delegation
  says: "8NAP has an EIP-7702 delegation at the block"
  for: [notes]
- id: code-3
  code: "0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  is: empty
  says: "256ART has no code at the block"
  for: [notes]
- id: slot-1
  storage: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  slot: "0xca"
  is: "0x000000000000000000000000454ee605b0e070145fadfce49b072b029099078d"
  says: "the artist's account"
  for: [notes, whose]
- id: slot-2
  storage: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  slot: "0xcb"
  is: "0x0000000000000000000000009ff68454dfe129322dea84266fd1cbba5e6334a1"
  says: "8NAP's account"
  for: [notes, whose]
- id: slot-3
  storage: "0x28a6307f305b276eaf7099c6996264b11d00fa66"
  slot: "0xcc"
  is: "0x0000000000000000000000004d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b"
  says: "256ART's account"
  for: [notes, whose]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x28a6307f305b276eaf7099c6996264b11d00fa66"]
  is: 25000000000000000
  says: "the contract holds 0.025 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (EightNapERC1155.sol:368-385) pays three fixed payees by transfer in one call; push-coded-1..3 revert with code at each payee; no payee setter"
  claims: "f9f0ed842eb090ee5d3bd51a5c5e5a168415c7a1ee1303c8d4c132526cf4c31e"
related: []
---

## What happens

This art sale keeps the mint payments and pays 8NAP, 256ART and the artist in one call, each with transfer. If any of the three accounts takes code that needs more than 2,300 gas to receive ETH, the call reverts for all, and the money stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0xe7bb5687d64350594a8517ffbdc586f7b793e267#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x28a6307f305b276eaf7099c6996264b11d00fa66#code) holds 0.025 ETH of sale proceeds; no function changes a payee and no other function sends ETH.

## Reviewer notes

### Mechanism

withdraw() (line 368) takes three senders: 8NAP, the artist and 256ART (370-372). It splits the whole balance and pays each with transfer (383-385), so one failure reverts all of it. The payees are fixed when the contract is set up and have no setter. The owner's setters cover the art and the supply only.

Whose money: the shares of a sale between its artist and two platforms, so `whose` is operator. Payees: the artist (0x454ee605); 8NAP (0x9ff68454); 256ART (0x4d95b1ea).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0xe7bb5687d64350594a8517ffbdc586f7b793e267 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,709,000: 0x454ee605b0e070145fadfce49b072b029099078d
- Etherscan for 0x28a6307f305b276eaf7099c6996264b11d00fa66: verified, name EightNapERC1155V1
- Sourcify for 0xe7bb5687d64350594a8517ffbdc586f7b793e267: verified, name EightNapERC1155V1
- value at block 26,709,000: 0.03 ETH + 0 priced tokens = $39
- Executed as read-only calls at the block: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run at the block, plain (it pays) and with storage-writing code at each of the three payees in turn (it reverts for all). Only the payees can send it, and none can be changed. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
