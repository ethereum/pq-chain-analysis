---
id: contract-7e3abde9-signed-shortcut-lost
format: 2
title: NFT market's signed relayer route is lost for sellers with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed relayer route breaks; the seller keeps direct accept-bid and cancel-sale calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
value:
  usd: 10864
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Sellers should accept bids or cancel sales with direct calls before their account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: ecsite
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 60408051600080825260208083018085528a905260ff8516838501526060830187905260808301869052925160019360a0808501949193601f19840193928390039091019190865af1
  says: the code builds the four ecrecover inputs in memory and calls address 1 (the ecrecover precompile), forwarding
    all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271b
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signedmsg
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 7369676e6564206f776e657220213d2073656c6c6572
  says: the code carries the revert message 'signed owner != seller' for a signed call
  for:
  - what
- id: signedsel
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 63dca84d36
  says: the dispatcher routes selector 0xdca84d36, the function a relayer called with a signature in 2020
  for:
  - evidence-2
  - what
- id: obomsg
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 756e617574686f72697a6564204f424f2075736572
  says: the code refuses callers that are not approved on-behalf users
  for:
  - what
- id: tx2020
  tx: '0x4b0a4c5806ff583b51b2cab8c451e5a2d75104c482b0e45bb58f44fb58b2becf'
  to: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  ok: true
  says: a 2020 transaction to this market called 0xdca84d36 with a signature and succeeded
  for:
  - evidence-2
  - what
- id: relayer-off
  call: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  data: '0xfb12a876000000000000000000000000c2be9e536eee410a720c6440cbac293f4358451c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the relayer of that 2020 call is not an approved on-behalf user at the block
  for:
  - notes
- id: directaccept
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 63af8ee37f
  says: the dispatcher routes selector 0xaf8ee37f, a direct accept-bid call with no signature argument
  for:
  - action
  - justification
  - what
- id: directmsg
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 6d73672e73656e64657220213d2073656c6c6572
  says: the direct accept-bid call reverts with 'msg.sender != seller' for any caller but the token's owner
  for:
  - justification
  - what
- id: directcancel
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 63813d2ad8
  says: the dispatcher routes selector 0x813d2ad8, a direct cancel-sale call
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  fn: paused()(bool)
  is: 'true'
  says: the market is paused at the block
  for:
  - evidence-3
  - what
- id: unpause
  bytecode: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  has: 633f4ba83a
  says: the dispatcher routes selector 0x3f4ba83a, the unpause call
  for:
  - notes
- id: owner
  call: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  fn: owner()(address)
  is: '0xc03fA0fAE82B7076B45c7179B3F08a9B5D2BA806'
  says: the market's owner
  for:
  - notes
- id: ownercode
  code: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  is: '6020400000000000000'
  says: the market holds 6.0204 ETH
  for:
  - notes
- id: bids
  call: '0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35'
  fn: totalBidAmount()(uint256)
  is: '6020400000000000000'
  says: the market's recorded total of bids equals its ETH balance
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e3abde9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not wrong: the action does not say that every direct call also reverts while paused, nor
    that the owner can unpause; minor: the direct twin of the evidenced createResaleOBO is createSale, which the
    card does not name; not established by any read: whether any relayer is approved now (the 2020 one is not)'
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT market (bytecode): a relayer-only signed route calls ecrecover, no ERC-1271; a seller
    keeps the direct accept-bid and cancel-sale calls; the market is paused at the block (owner a plain account
    that can unpause); the 2020 relayer is no longer approved and other approved users need event logs. whose unestablished;
    candidate INFORMATIONAL PQ-19. Refuter agreed; minor wording notes (direct calls revert while paused; the direct
    twin of createResaleOBO is createSale) are in the notes.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: ecrecover site, no 1271, signed-route selector used in 2020 tx, direct accept/cancel selectors present, paused true"
  claims: "4277f110d56b2756f80921ab550de5de37b46868dbc93b11a05b2c45251ac39a"
related: []
---

## What happens

This NFT market lets an approved relayer act for a seller who signed off-chain with ECDSA. A seller whose account takes real code can no longer sign that way: the market has no ERC-1271 path. The seller keeps direct accept-bid and cancel-sale calls. The market is paused now.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35#code): the market calls the ecrecover precompile and holds no ERC-1271 selector.
- [A 2020 relayer call](https://etherscan.io/tx/0x4b0a4c5806ff583b51b2cab8c451e5a2d75104c482b0e45bb58f44fb58b2becf) used the signed route on this market.
- [paused()](https://etherscan.io/address/0x7e3abde9d9e80fa2d1a02c89e0eae91b233cde35#readContract) returns true at the block.

## Reviewer notes

### Mechanism

Unverified code (decompiler reading, a lead). Three relayer-only functions (0x2d8df79c, 0x9a260abf, 0xdca84d36) hash the call data and recover a signer with the ecrecover precompile (call to address 1 with all gas), then revert 'signed owner != seller' unless the recovered address matches the seller; callers must be on-behalf users the owner added (a 7-day wait, cd161d2e). The direct accept-bid (0xaf8ee37f) needs msg.sender to be the token's owner and the market unpaused; cancel-sale (0x813d2ad8) needs the seller. Under EIP-8151 a seller with real code recovers nothing, so only the signed route fails. The 6.0204 ETH balance equals totalBidAmount(), so the ETH is recorded as bids; withdrawing the surplus needs an on-behalf user. Paused at 26,078,516 (last call) and at the block; the owner (a plain account) can unpause (0x3f4ba83a). OBO user set not readable without logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the call forwards all gas (GAS before CALL at 18187), so no PQ-14.
- Ruled out: ERC-1271 for sellers with code: selectors 0x1626ba7e and 0x20c13b0b are absent.
- Ruled out: the 2020 relayer (0xc2be9e53...) is no longer an approved on-behalf user at the block; other approved users are not readable without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
