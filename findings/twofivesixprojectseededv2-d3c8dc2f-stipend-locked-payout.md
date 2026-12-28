---
id: twofivesixprojectseededv2-d3c8dc2f-stipend-locked-payout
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
  address: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  name: "TwoFiveSixProjectSeededV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0#code
  proxy_of: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  copies: 4
  family: '0x9825bda64224aabe6249a408d91356f00c159e697417ed547760a4b88a51a90d'
  upgradeable: "no"
  admin: "0x00c178e3d425cecf2b9037af29149f1d6987ee05"
value:
  usd: 0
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
  source: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  file: TwoFiveSixProjectSeeded.sol
  line: 329
  has: "function withdraw() public {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  file: TwoFiveSixProjectSeeded.sol
  lines: [331, 332]
  has: "msg.sender != project.receivers[0] &&"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  file: TwoFiveSixProjectSeeded.sol
  line: 382
  has: "project.receivers[i].transfer(payment);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: pay-rest
  source: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  file: TwoFiveSixProjectSeeded.sol
  line: 389
  has: "payable(owner()).transfer(remainingBalance);"
  says: "the rest goes out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  data: "0x3ccfd60b"
  from: "0x00c178e3d425cecf2b9037af29149f1d6987ee05"
  is: "0x"
  at: 26572044
  says: "withdraw, sent by the artist, pays every payee just before the real one"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  data: "0x3ccfd60b"
  from: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  override:
    "0x00c178e3d425cecf2b9037af29149f1d6987ee05":
      code: "0x5f545f555f5ff3"
  reverts: true
  at: 26572044
  says: "the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  data: "0x3ccfd60b"
  from: "0x00c178e3d425cecf2b9037af29149f1d6987ee05"
  override:
    "0x4c1eafcbb3394044009012736293e00cec6e67e2":
      code: "0x5f545f555f5ff3"
  reverts: true
  at: 26572044
  says: "the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: code-1
  code: "0x00c178e3d425cecf2b9037af29149f1d6987ee05"
  is: empty
  says: "the artist has no code at the block"
  for: [notes]
- id: code-2
  code: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  is: empty
  says: "256ART has no code at the block"
  for: [notes]
- id: slot-1
  storage: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  slot: "0x352feee0eea125f11f791c1b77524172e9bc20f1b719b6cef0fc24f64db8e15e"
  is: "0x00000000000000000000000000c178e3d425cecf2b9037af29149f1d6987ee05"
  says: "the first receiver is the artist"
  for: [notes, whose]
- id: slot-2
  storage: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  slot: "0x352feee0eea125f11f791c1b77524172e9bc20f1b719b6cef0fc24f64db8e15f"
  is: "0x0000000000000000000000004c1eafcbb3394044009012736293e00cec6e67e2"
  says: "the second receiver is 256ART's account"
  for: [notes, whose]
- id: mint
  source: "0xf44f0a9a75e874cf15d802798a54e22afe78895e"
  file: TwoFiveSixProjectSeeded.sol
  lines: [254, 262]
  has: "if (totalSupply + seeds.length >= project.maxSupply) revert MintedOut();"
  says: "anyone may mint for the price while tokens are left; there is no end date"
  for: [what, notes]
- id: minted
  storage: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  slot: "0x36"
  is: "0x0000000000000000000000000000000000000000000000000000000000000009"
  says: "nine tokens are minted"
  for: [what, notes]
- id: supply
  storage: "0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"
  slot: "0x43"
  is: "0x00000000290000006b156a60c5b3ae449275c79a22eee703e559628e01453efa"
  says: "the supply limit is 40, stored one higher in the first four bytes"
  for: [what, notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0"]
  is: 0
  says: "the contract holds 0 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (329-389) pays receivers and owner by transfer; push checks at block 26,572,044 revert with code at either; mint open: 9 of 40 minted, no end date"
  claims: "a15373fd81c1384d8eec855dbc31026b1981f92fc1652bdbc48ee85974899085"
related: []
---

## What happens

This art sale is still open. It keeps the mint payments and pays the platform 256ART and the artist in one call, each with transfer. If the platform's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the artist's share stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0xf44f0a9a75e874cf15d802798a54e22afe78895e#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0#code) is empty between a mint and the next withdrawal; the owner has no setter for the platform's account.

## Reviewer notes

### Mechanism

withdraw() (line 329) takes the first two receivers as senders (331-332). It pays every receiver after the first its share (382) and the rest to the owner (389), each with transfer, so one failure reverts all of it. The receivers have no setter. The artist can still pass its own leg to another account by transferring ownership; nobody can change the platform's.

Whose money: the shares of a sale between its artist and the platform, so `whose` is operator. Payees: the artist, who owns the contract (0x00c178e3); 256ART (0x4c1eafcb).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0xf44f0a9a75e874cf15d802798a54e22afe78895e (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,709,000: 0x00c178e3d425cecf2b9037af29149f1d6987ee05
- Etherscan for 0xd3c8dc2f51a85341842fb8f359728f16bfb32fc0: verified, name TwoFiveSixProjectSeededV2
- Sourcify for 0xf44f0a9a75e874cf15d802798a54e22afe78895e: verified, name TwoFiveSixProjectSeededV2
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls in the state of block 26,572,044, just before a real withdrawal: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.
- Empty at the block, but still in use: nine of 40 tokens are minted, and publicMint (line 254) has no end date while tokens are left.
- Not this pattern: claimRebate (line 298) pays a minter its rebate by transfer. Anyone may call it, but a failed call undoes itself and the minter can claim with its own transaction.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run in the state of block 26,572,044, before a real withdrawal, plain (it pays) and with storage-writing code at the artist and at 256ART in turn (it reverts for both); mint count and supply re-read. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
