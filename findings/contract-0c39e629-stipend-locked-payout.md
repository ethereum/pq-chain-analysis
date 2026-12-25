---
id: contract-0c39e629-stipend-locked-payout
format: 2
title: 'NFT market returns offers only by transfers that others send'
status: confirmed
severity: INFORMATIONAL
justification: 'The next bidder''s or the seller''s call returns an offer, by transfer; a coded bidder blocks it and can''t take it back.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0c39e62949a688d17efe7046993a200102180f6f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0c39e62949a688d17efe7046993a200102180f6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x98ab60422568db7d58623c69cb41d29c9dea1ce6"
value:
  usd: 210
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a bidder''s account free of code that can''t take 2,300 gas while its offer is open; it can''t take the offer back itself.'
evidence_level: bytecode
checks:
- id: fn-01c94f42
  bytecode: '0x0c39e62949a688d17efe7046993a200102180f6f'
  has: '0x6301c94f42'
  says: 'removeOffer (0x01c94f42)'
  for: [what, evidence-1, justification]
- id: fn-c074db30
  bytecode: '0x0c39e62949a688d17efe7046993a200102180f6f'
  has: '0x63c074db30'
  says: 'addOffer (0xc074db30)'
  for: [what, evidence-1, justification]
- id: real
  tx: '0x3c4e7b2dd3bb38591e813f193d70eabf3c9bd5258beff2c374063f86bb0bcf0a'
  to: '0x0c39e62949a688d17efe7046993a200102180f6f'
  ok: true
  says: 'the real payout, in block 12,531,221'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x98ab60422568db7d58623c69cb41d29c9dea1ce6'
  data: '0x00000000'
  from: '0x98ab60422568db7d58623c69cb41d29c9dea1ce6'
  at: 12531220
  override:
    '0x98ab60422568db7d58623c69cb41d29c9dea1ce6':
      code: '0x3415600657005b73b6343d5effe59518acad6290690831fb072a88fd31611fe0527f01c94f42000000000000000000000000464e8c44b8a326ddf5505819b1dca519610000527f9f75750f00000000000000000000000000000000000000000000000000000000610020527f0000000600000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000730c39e62949a688d17efe7046993a200102180f6f5af161200052611fe05173b6343d5effe59518acad6290690831fb072a88fd3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001cdda4faccd0000'
  says: 'the seller''s removeOffer returns the stored bidder''s 0.13 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x98ab60422568db7d58623c69cb41d29c9dea1ce6'
  data: '0x00000000'
  from: '0x98ab60422568db7d58623c69cb41d29c9dea1ce6'
  at: 12531220
  override:
    '0x98ab60422568db7d58623c69cb41d29c9dea1ce6':
      code: '0x3415600657005b73b6343d5effe59518acad6290690831fb072a88fd31611fe0527f01c94f42000000000000000000000000464e8c44b8a326ddf5505819b1dca519610000527f9f75750f00000000000000000000000000000000000000000000000000000000610020527f0000000600000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000730c39e62949a688d17efe7046993a200102180f6f5af161200052611fe05173b6343d5effe59518acad6290690831fb072a88fd3103612020526040612000f3'
    '0xb6343d5effe59518acad6290690831fb072a88fd':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0c39e62949a688d17efe7046993a200102180f6f']
  is: 140000000000000000
  says: 'the contract holds 0.14 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only a higher offer or the token's side returns an offer, by stipend transfer that reverts; push runs back it; the bidder's own removeOffer reverts"
  claims: "d795ebc47b120a0c88b0a883d799556bafeac66753f55b8b380a479ded5cf9af"
related: []
---

## What happens

In this NFT market an offer's ETH waits in the contract. It is returned only when a higher offer replaces it or the token's owner removes it, with transfer. If the bidder's account has code that can't take the 2,300-gas stipend, those calls revert, and the bidder can't take the offer back.

## Evidence

- [addOffer and removeOffer](https://etherscan.io/address/0x0c39e62949a688d17efe7046993a200102180f6f#code) pay the stored bidder with transfer inside another account's call, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0x0c39e62949a688d17efe7046993a200102180f6f#code) holds 0.14 ETH of offers. The last one returned, 0.13 ETH, was in block 12,531,221.

## Reviewer notes

### Mechanism

addOffer(address,uint256) (0xc074db30) stores msg.sender's offer for a token and returns the one it outbids. removeOffer(address,uint256,uint256) (0x01c94f42), called by the token's side, returns an offer; sent by the bidder itself it reverts. Both pay with a CALL that carries the 2,300-gas stipend, and a failure reverts all of it, so nobody can outbid a coded bidder either. The token's owner can still accept the offer.

At the block: balance 0.14 ETH. The replayed return was in block 12,531,221 (May 2021). Anyone can still make an offer on a listed token.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 12,531,221), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bidder can make: removeOffer sent by the bidder reverted on the state before the replayed return.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
