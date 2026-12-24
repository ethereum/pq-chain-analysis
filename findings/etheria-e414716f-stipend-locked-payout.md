---
id: etheria-e414716f-stipend-locked-payout
format: 2
title: 'Etheria returns offers by unchecked sends that drop a coded bidder''s ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'Tile owners return bids by unchecked send; a coded bidder''s ETH stays and its offer is deleted.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe414716f017b5c1457bf98e985bccb135dff81f2"
  name: "etheria"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6236
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Retract an open offer before your account takes code that can''t take 2,300 gas; a failed return is not recorded.'
evidence_level: source
checks:
- id: push-plain
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x3415600657005b731327bd31578e52307b9a2a09122d2e6662d4051331611fe0527f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f000000000000000000000000000000000000000000000000000000000000000073e414716f017b5c1457bf98e985bccb135dff81f25af161200052611fe051731327bd31578e52307b9a2a09122d2e6662d405133103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: 'the owner of tile (16, 16) rejects the open bid there, and its bidder gets 2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x3415600657005b731327bd31578e52307b9a2a09122d2e6662d4051331611fe0527f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f000000000000000000000000000000000000000000000000000000000000000073e414716f017b5c1457bf98e985bccb135dff81f25af161200052611fe051731327bd31578e52307b9a2a09122d2e6662d405133103612020526040612000f3'
    '0x1327bd31578e52307b9a2a09122d2e6662d40513':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: gone
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x7f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f60845f5f73e414716f017b5c1457bf98e985bccb135dff81f25af1507fc7dafc7800000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f00000010000000000000000000000000000000000000000000000000000000006100405260405f60445f5f73e414716f017b5c1457bf98e985bccb135dff81f25af15060405ff3'
    '0x1327bd31578e52307b9a2a09122d2e6662d40513':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'after that rejection, with code at the bidder as above, tile (16, 16) lists no bid: the unpaid one is deleted'
  for: [what, evidence-1, justification, action, notes]
- id: reject-send
  source: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  file: etheria.sol
  line: 387
  has: 'tile.offerers[i].send(tile.offers[i]);'
  says: 'deleteOffer sends the bid back and drops the send''s result'
  for: [what, evidence-1, notes]
- id: accept-send
  source: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  file: etheria.sol
  line: 444
  has: 'tile.offerers[j].send(tile.offers[j]);'
  says: 'acceptOffer sends the other bids back and drops the result'
  for: [what, evidence-1, notes]
- id: reject-fn
  selector: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: deleteOffer(uint8,uint8,uint8,uint256)
  says: 'the code has deleteOffer, which returns one bid'
  for: [what, evidence-1, notes]
- id: accept-fn
  selector: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: acceptOffer(uint8,uint8,uint8,uint256)
  says: 'the code has acceptOffer, which returns the bids it does not take'
  for: [notes]
- id: bid
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOffers(uint8,uint8)(uint256[])
  args: [16, 16]
  is: [2000000000000000000]
  says: 'one open bid of 2 ETH on tile (16, 16)'
  for: [evidence-2, whose, notes]
- id: bidder
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOfferers(uint8,uint8)(address[])
  args: [16, 16]
  is: ['0x1327bd31578e52307b9a2a09122d2e6662d40513']
  says: 'the bidder is 0x1327bd31'
  for: [evidence-2, notes]
- id: bid2
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOffers(uint8,uint8)(uint256[])
  args: [13, 26]
  is: [10000000000000000]
  says: 'the other open bid is 0.01 ETH'
  for: [notes]
- id: locked
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getLocked()(bool)
  is: true
  says: 'the contract is locked: its creator can no longer kill it'
  for: [upgradeable, whose, notes]
- id: bidder-code
  code: '0x1327bd31578e52307b9a2a09122d2e6662d40513'
  is: empty
  says: 'the bidder has no code at the block'
  for: [notes]
- id: owner-code
  code: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  is: empty
  says: 'the tile''s owner has no code at the block, so its transaction can send the bid back'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe414716f017b5c1457bf98e985bccb135dff81f2']
  is: 4110000000000000000
  says: 'the contract holds 4.11 ETH'
  for: [evidence-2, whose, notes]
- id: replay-plain
  call: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  at: 12795742
  data: '0x7f40458a0000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  override:
    '0xcf684dfb8304729355b58315e8019b1aa2ad1bac':
      code: '0x73b708a258341720fd08d4cfaebd15ae144e9a276231611fe05236600060003760006000366000600073e414716f017b5c1457bf98e985bccb135dff81f26301c9c380f161200052611fe05173b708a258341720fd08d4cfaebd15ae144e9a27623103612020527fc7dafc7800000000000000000000000000000000000000000000000000000000613000527f0000000900000000000000000000000000000000000000000000000000000000613020527f0000000c0000000000000000000000000000000000000000000000000000000061304052610200614000604461300073e414716f017b5c1457bf98e985bccb135dff81f25afa5061402051612040526060612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the real rejection of block 12,795,743 rerun from its sender on the prior state, at 30M gas: the bidder gets 0.01 ETH, the tile lists no bid'
  for: [evidence-3, what, justification]
- id: replay-coded
  call: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  at: 12795742
  data: '0x7f40458a0000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  override:
    '0xcf684dfb8304729355b58315e8019b1aa2ad1bac':
      code: '0x73b708a258341720fd08d4cfaebd15ae144e9a276231611fe05236600060003760006000366000600073e414716f017b5c1457bf98e985bccb135dff81f26301c9c380f161200052611fe05173b708a258341720fd08d4cfaebd15ae144e9a27623103612020527fc7dafc7800000000000000000000000000000000000000000000000000000000613000527f0000000900000000000000000000000000000000000000000000000000000000613020527f0000000c0000000000000000000000000000000000000000000000000000000061304052610200614000604461300073e414716f017b5c1457bf98e985bccb135dff81f25afa5061402051612040526060612000f3'
    '0xb708a258341720fd08d4cfaebd15ae144e9a2762':
      code: '0x60005460005560006000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the bidder that needs more than 2,300 gas: the call succeeds, the bidder gets nothing and the bid is gone'
  for: [evidence-3, what, justification, action]
- id: replay-stays
  call: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  at: 12795742
  data: '0x7f40458a0000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xcf684dfb8304729355b58315e8019b1aa2ad1bac'
  override:
    '0xcf684dfb8304729355b58315e8019b1aa2ad1bac':
      code: '0x73e414716f017b5c1457bf98e985bccb135dff81f231611fe05236600060003760006000366000600073e414716f017b5c1457bf98e985bccb135dff81f26301c9c380f161200052611fe05173e414716f017b5c1457bf98e985bccb135dff81f23103612020526040612000f3'
    '0xb708a258341720fd08d4cfaebd15ae144e9a2762':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'in that case the contract''s own balance does not change: the 0.01 ETH stays in it'
  for: [evidence-3, what, whose, notes]
- id: real-tx
  tx: '0x7c98acbb512d3ee05675c0edeb1f90bf957ad713d001b7179d415cff743331a5'
  to: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  ok: true
  says: 'the tile''s owner rejected a 0.01 ETH bid on tile (9, 12) in block 12,795,743'
  for: [evidence-3]
- id: real-payee-code
  code: '0xb708a258341720fd08d4cfaebd15ae144e9a2762'
  at: 12795742
  is: empty
  says: 'that bidder had no code before the rejection'
  for: [evidence-3, notes]
- id: bidder2-code
  code: '0xe0c75ac6d535a6745213bf054a574fa881331873'
  is: contract
  says: 'the 0.01 ETH bid on tile (13, 26) is from an account with code'
  for: [notes]
- id: kill-guard
  source: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  file: etheria.sol
  line: 635
  has: 'if (!locked && msg.sender == creator)'
  says: 'kill pays the balance to the creator only while the contract is not locked'
  for: [notes, whose]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-e1d3-7240-bbde-e7535988340e, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleteOffer (etheria.sol:387) drops the send's result; the replayed rejection of block 12,795,743 pays a plain bidder and nothing to a coded one, and the ETH stays"
  claims: "0d2ed1b32ea01ccfce8f4014b230122a2a734f0bc2d92da886283ebfa8da7c79"
related: []
---

## What happens

Etheria holds ETH bids on map tiles. The tile's owner returns them, by rejecting one or by accepting another, with sends whose failure is ignored. If a bidder's account has code that can't take the 2,300-gas stipend, its bid is deleted and its ETH stays in the contract.

## Evidence

- [deleteOffer](https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2#code) lets a tile's owner return a bid: it sends the ETH, ignores the result and deletes the offer. acceptOffer does the same for every bid it does not take.
- [The contract](https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2) holds 4.11 ETH at the block; 2 ETH of it is an account's open bid on tile (16, 16).
- [A tile owner's rejection](https://etherscan.io/tx/0x7c98acbb512d3ee05675c0edeb1f90bf957ad713d001b7179d415cff743331a5) returned a 0.01 ETH bid. Run again with code at the bidder that needs more than 2,300 gas, it succeeds, the bid is gone and the ETH stays.

## Reviewer notes

### Mechanism

makeOffer stores a bid and its sender. deleteOffer (line 365) lets the tile's owner or the bidder return one bid: tile.offerers[i].send at line 387, whose result is dropped, then the entry is deleted. acceptOffer (line 412) sends every other bid back the same way at line 444. A send forwards 2,300 gas; when the bidder's code needs more, the call goes on, the entry is gone and the ETH stays. No record keeps the unpaid amount, so nothing pays it later. kill() pays the balance to the creator only while the contract is unlocked (line 635), and it is locked; nothing unlocks it.

The tile's owner sends the rejection and loses nothing when the send fails, so it has no reason to warm the bidder. A bidder that retracts its own bid, or raises it with makeOffer, sends the transaction itself, so its code is warm; only code that can't take 2,300 gas warm fails there. The other open bid, 0.01 ETH on tile (13, 26), is from an account that already has code: a failure there would not come from a migration.

### Checks

- Header facts: this address alone, at block 26,690,000.
- All 1,089 tiles read at the block in one multicall (getOffers, getOfferers): two have an open bid, 2 ETH and 0.01 ETH. The other 2.1 ETH is owed to nobody: no record or function pays it out.
- Executed as read-only calls at the block, with the tile's owner as a stand-in sender: rejecting the open 2 ETH bid pays the bidder while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Replayed: the real rejection of block 12,795,743 (tile (9, 12), 0.01 ETH), from its sender on the state of block 12,795,742, at 30M gas, as is and with storage-writing code at the bidder. Paid as is; with code, nothing paid, the bid deleted and the contract's balance unchanged.
- Ruled out: a rescue: no function sends the balance elsewhere while the contract is locked.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
- 2026-12-24: #5129: confirmed; a real rejection replayed on the state before it, with and without code at the bidder.
