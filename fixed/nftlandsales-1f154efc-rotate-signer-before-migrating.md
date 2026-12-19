---
id: nftlandsales-1f154efc-rotate-signer-before-migrating
format: 2
title: NFT.Land presale tickets stop working if their signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a ticket signer's account takes real code; the admin can set up tickets under a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  name: NFTLandSales
  code: verified
  code_url: https://etherscan.io/address/0x1f154efcb4978af948fe0b15e513bf3503674009#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set up new presale tickets under a new signer key with configurePresale before the old key's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  file: contracts/NFTLandSales.sol
  line: 128
  has: address signer = ECDSA.recover(digest, signature);
  says: buyPresale recovers the ticket signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  file: contracts/NFTLandSales.sol
  line: 129
  has: require(signer == presaleConfig.ticketSigner, 'invalid ticket');
  says: the recovered address must be the signer stored for that ticket
  for:
  - evidence-1
  - justification
  - what
- id: configure
  source: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  file: contracts/NFTLandSales.sol
  lines:
  - 85
  - 87
  has: presaleConfigByTicketId[ticket].ticketSigner = ticketSigner;
  says: the admin sets the signer of a ticket not yet configured
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x12154d7b9102d0b3fdb22c835db1be58cc2d8637'
  is: true
  says: 0x12154d7b holds the admin role that configures tickets
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x12154d7b9102d0b3fdb22c835db1be58cc2d8637'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x12154d7b9102d0b3fdb22c835db1be58cc2d8637'
  is: 127
  says: the admin account has sent 127 transactions
  for:
  - notes
- id: minter
  call: '0xfc3fdaa2568959ce0e93601859877a5500655944'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1f154efcb4978af948fe0b15e513bf3503674009'
  is: true
  says: the sale still holds the minter role on the land token
  for:
  - what
- id: name
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: name()(string)
  is: NFT.Land 2022 Sales,
  says: the contract names itself NFT.Land 2022 Sales
  for:
  - what
- id: pubsale
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: pubsaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: sold1
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: numSoldByTier(uint256)(uint256)
  args:
  - 1
  is: 109
  says: 109 tokens of tier 1 are sold
  for:
  - notes
- id: sold2
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: numSoldByTier(uint256)(uint256)
  args:
  - 2
  is: 9
  says: 9 tokens of tier 2 are sold
  for:
  - notes
- id: signer-1
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: presaleConfigByTicketId(string)(uint256,address)
  args:
  - I4qbtiefJdsHnsPSPrv5
  is:
  - 938
  - '0xfc2a26f8c6601f6a33b1b57bcc3778cf9d7d76a2'
  says: ticket I4qb… is signed by 0xfc2a26f8
  for:
  - what
- id: signer-2
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: presaleConfigByTicketId(string)(uint256,address)
  args:
  - nXjmhEqy80gULoB0WeuD
  is:
  - 3738
  - '0xfc2a26f8c6601f6a33b1b57bcc3778cf9d7d76a2'
  says: ticket nXjm… is signed by the same key
  for:
  - what
- id: state-1
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: presaleStateByTicketId(string)(bool,uint256)
  args:
  - I4qbtiefJdsHnsPSPrv5
  is:
  - false
  - 14
  says: presale ticket I4qb… is inactive at the block
  for:
  - what
- id: state-2
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  fn: presaleStateByTicketId(string)(bool,uint256)
  args:
  - nXjmhEqy80gULoB0WeuD
  is:
  - false
  - 104
  says: presale ticket nXjm… is inactive at the block
  for:
  - what
- id: signer-code
  code: '0xfc2a26f8c6601f6a33b1b57bcc3778cf9d7d76a2'
  is: empty
  says: the ticket signer has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xfc2a26f8c6601f6a33b1b57bcc3778cf9d7d76a2'
  is: 0
  says: the ticket signer has never sent a transaction
  for:
  - notes
- id: reactivate
  source: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  file: contracts/NFTLandSales.sol
  line: 167
  has: function setPresaleActive(string calldata ticket, bool active) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can turn a presale ticket back on
  for:
  - what
- id: reconfigure
  call: '0x1f154efcb4978af948fe0b15e513bf3503674009'
  data: '0x1c8b353a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001449347162746965664a6473486e735053507276350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x12154d7b9102d0b3fdb22c835db1be58cc2d8637'
  reverts_with: presale already configured
  says: the admin cannot set a new signer on a ticket already configured
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1f154efc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/path-closed: both presale tickets seen in buyPresale calls are inactive at the block (active=false);
    the card should say the presale is switched off too and that only the admin''s setPresaleActive reopens it,
    instead of naming only the public sale (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTLandSales: buyPresale needs a ticket signed with ECDSA by the key the admin set for that ticket;
    rotating means configuring a new ticket. Migration notice, PQ-17, INFORMATIONAL, dormant. Corrections by the
    reader: after the refuter''s objection, adopted its checks that both tickets in use are inactive and rewrote
    What happens; after verify_card rejected the ''written once'' sentence as unproven, added a check that the admin''s
    configurePresale on a configured ticket reverts.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 128-129 compare the ECDSA result to the ticket's stored signer; configurePresale sets new tickets, the reconfigure call reverts, and pubsale and both used tickets are off (dormant)"
  claims: "3ce03f20b9e6ca5e75c7d23213fadca8df1076dfbafe2bc337a3ea6ba749d857"
related: []
---

## What happens

This NFT.Land sale mints land to presale buyers with a ticket signed by the key the admin set for it. If that key's account takes real code, its tickets stop working. The public sale and both tickets seen in use are off at this block; the admin can turn them back on.

## Evidence

- [buyPresale](https://etherscan.io/address/0x1f154efcb4978af948fe0b15e513bf3503674009#code) recovers the ticket signature with ECDSA and requires the signer set for that ticket.
- [configurePresale](https://etherscan.io/address/0x1f154efcb4978af948fe0b15e513bf3503674009#code) lets the admin, an account with no code, set up a new ticket with a new signer key.

## Reviewer notes

### Mechanism

buyPresale (NFTLandSales.sol, lines 108-139) checks the ticket's active flag, the tier price and the caps, builds an EIP-712 digest of the buyer and the ticket name, recovers it with OpenZeppelin ECDSA.recover (line 128) and requires the result to equal presaleConfigByTicketId[ticket].ticketSigner (line 129), then mints through the token's mint, for which the sale holds MINTER_ROLE at the block. configurePresale (lines 85-94, DEFAULT_ADMIN_ROLE) writes a ticket's signer once: line 86 refuses a ticket whose maxSell is already set, so a new key goes under a new ticket name. setPresaleActive (lines 167-169) opens or closes each ticket. The admin 0x12154d7b9102d0b3fdb22c835db1be58cc2d8637 holds DEFAULT_ADMIN_ROLE, has no code and has sent 127 transactions. Tiers 1 and 2 are configured with 109 of 4,600 and 9 of 400 sold. The two tickets seen in use (I4qb… and nXjm…) are signed by 0xfc2a…76a2, an account with no code that has never sent a transaction, and both are inactive at the block; the admin can reactivate them, so the path is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a ticket signer with code: buyPresale only compares the ECDSA result (lines 128-129).
- Ruled out: a closed path: pubsaleActive is false, but the admin is an account without code that has sent 127 transactions and can open tickets (setPresaleActive) or create new ones; which ticket names exist and whether any is active is in calldata only and was not read.
- Ruled out: direct paths: buy (lines 141-154) needs no signature but the public sale is off; buyAdmin (lines 156-165) lets the admin mint to anyone.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas; no copies or proxies of this code are listed in the dossier, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
