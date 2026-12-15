---
id: adminbuynowmanager-ba882b71-rotate-signer-before-migrating
format: 2
title: TRLab buy-now signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Paid purchases stop only if a signer moves to real code unprepared; the owner can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  name: AdminBuyNowManager
  project: trlab
  code: verified
  code_url: https://etherscan.io/address/0x40bae1e4f67bfc39807800469a26a1554c59f333#code
  proxy_of: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before any signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/access/SignerRoleUpgradeable.sol
  line: 59
  has: return isSigner(messageHash.toEthSignedMessageHash().recover(v, r, s));
  says: the signature is recovered with ECDSA and the recovered address must hold the signer role; there is no ERC-1271
    branch
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - what
- id: buy
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  lines:
  - 185
  - 186
  has: 'require(_verifySignedMessage(messageHash, v, r, s), "ProjectBuyNowManager: proper signature is required");'
  says: buyNow requires a signer's signature over the chain, this contract, the buyer and the sale id
  for:
  - evidence-1
  - justification
  - what
- id: buymint
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  line: 195
  has: uint256 tokenId = buyNowInfo.project.managerMint(_msgSender());
  says: buyNow mints through the collection's managerMint(address)
  for:
  - what
- id: mintto
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  lines:
  - 206
  - 210
  has: external onlySigner whenNotPaused
  says: mintTo lets a signer mint to any address by a direct call, without a signature
  for:
  - notes
- id: add
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/access/SignerRoleUpgradeable.sol
  lines:
  - 41
  - 47
  has: function addSigner(address account) public virtual onlyOwner { _addSigner(account); } function removeSigner(address
    account) public virtual onlyOwner {
  says: the owner adds and removes signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  line: 254
  has: function createBuyNow(BuyNowInfo calldata info) external onlyValidConfig(info) onlyOwner {
  says: the owner can create new sales
  for:
  - notes
- id: upg
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  line: 360
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - notes
- id: team
  source: '0x40bae1e4f67bfc39807800469a26a1554c59f333'
  file: contracts/managers/buynow/AdminBuyNowManager.sol
  line: 274
  has: Allows TR Lab to cancel a buyNow
  says: the verified source names TR Lab as the team that runs the sales
  for:
  - project
  - what
- id: owner
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: owner()(address)
  is: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: 466
  says: the owner has sent 466 transactions
  for:
  - action
- id: ownersigner
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: isSigner(address)(bool)
  args:
  - '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: true
  says: the owner also holds the signer role
  for:
  - notes
- id: paused
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: nextid
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: nextId()(uint256)
  is: 15
  says: 14 sales have been created
  for:
  - notes
- id: refuse
  call: '0x260ccdf494190f96990ad8e07f015d98710705a0'
  fn: managerMint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  reverts_with: caller is not the manager
  says: the collection of sales 9 to 14 refuses a mint from this contract
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  is: 0
  says: the contract holds no ETH; payments go to the treasury
  for:
  - notes
- id: avail1
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 1
  is: 0
  says: sale 1 has 0 tokens left
  for:
  - what
- id: avail2
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 2
  is: 0
  says: sale 2 has 0 tokens left
  for:
  - what
- id: avail3
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 3
  is: 0
  says: sale 3 has 0 tokens left
  for:
  - what
- id: avail4
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 4
  is: 0
  says: sale 4 has 0 tokens left
  for:
  - what
- id: avail5
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 5
  is: 0
  says: sale 5 has 0 tokens left
  for:
  - what
- id: avail6
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 6
  is: 0
  says: sale 6 has 0 tokens left
  for:
  - what
- id: avail7
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 7
  is: 0
  says: sale 7 has 0 tokens left
  for:
  - what
- id: avail8
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 8
  is: 0
  says: sale 8 has 0 tokens left
  for:
  - what
- id: avail9
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 9
  is: 8
  says: sale 9 has 8 tokens left
  for:
  - what
- id: avail10
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 10
  is: 9
  says: sale 10 has 9 tokens left
  for:
  - what
- id: avail11
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 11
  is: 10
  says: sale 11 has 10 tokens left
  for:
  - what
- id: avail12
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 12
  is: 15
  says: sale 12 has 15 tokens left
  for:
  - what
- id: avail13
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 13
  is: 16
  says: sale 13 has 16 tokens left
  for:
  - what
- id: avail14
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: availableTokens(uint256)(uint64)
  args:
  - 14
  is: 8
  says: sale 14 has 8 tokens left
  for:
  - what
- id: proj9
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 9
  is:
  - 1665496800
  - 0
  - 10
  - 10
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/yWwPbk9LuhUOFZnCBODrLxLt2lYDPlX5wavmYlWS9lQ/
  says: sale 9 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
- id: proj10
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 10
  is:
  - 1665496800
  - 0
  - 10
  - 10
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/-p7aXOKLcynesEWbP0d0MnkjAUp_RsJyzkvvzEIhTOo/
  says: sale 10 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
- id: proj11
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 11
  is:
  - 1665496800
  - 0
  - 10
  - 10
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/dU7SGjWJIwL5on0VV6BNdsW_mF4vF5z420pAWmr_GoQ/
  says: sale 11 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
- id: proj12
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 12
  is:
  - 1665496800
  - 0
  - 15
  - 15
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/8234iCEjlJ0-5KCcpC1aCDSKG_YQWVVttbv4J5FP_gc/
  says: sale 12 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
- id: proj13
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 13
  is:
  - 1665496800
  - 0
  - 16
  - 16
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/S0QbiLphdWIPJA7avGTWcaBvCaRCIL0SDx12ochtBYc/
  says: sale 13 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
- id: proj14
  call: '0xba882b71a2cb213c813fa4c1bc0aed3117838c96'
  fn: buyNowInfos(uint256)(uint64,uint64,uint64,uint64,uint256,address,string)
  args:
  - 14
  is:
  - 1665496800
  - 0
  - 9
  - 9
  - 380000000000000000
  - '0x260ccdf494190f96990ad8e07f015d98710705a0'
  - https://arweave.net/aUhYq9L-xCWUNuFM1tlo8x56HJDM2tc9ZebEGKqIFpc/
  says: sale 14 mints from collection 0x260ccdf4, started in October 2022 and has no end time
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ba882b71, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AdminBuyNowManager proxy: paid buyNow needs an ECDSA signature from a signer-role holder; owner
    (live, code-less, also a signer) can rotate signers; sales sold out or refused by their collection today, owner
    can reopen. Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: buyNow recovers via ecrecover then isSigner (SignerRoleUpgradeable.sol:59), no ERC-1271; addSigner is onlyOwner. Sales 1-8 sold == edition on the node; 9-14 collection reverts; the card states it is dormant."
  claims: "c984458de9c9459bdea7e7e0f0af3d82274c5d78615dbbc03e83a09bc76a44c5"
related: []
---

## What happens

This TRLab NFT sale sells an edition only with an ECDSA signature from a signer the owner appoints. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. No sale can complete now: eight are sold out, six mint from a collection that refuses this contract.

## Evidence

- [buyNow](https://etherscan.io/address/0x40bae1e4f67bfc39807800469a26a1554c59f333#code) requires a signature that recovers to an address holding the signer role; the owner adds and removes signers.
- [The collection of the six open sales](https://etherscan.io/address/0x260ccdf494190f96990ad8e07f015d98710705a0) refuses mints from this contract: "caller is not the manager".

## Reviewer notes

### Mechanism

buyNow (AdminBuyNowManager.sol 160-203) checks the sale's edition, times, price and the buyer's purchase limit, then hashes chain id, this contract, the buyer and the sale id and requires _verifySignedMessage (SignerRoleUpgradeable.sol 53-60): ECDSA recover through the ecrecover precompile, then isSigner on the recovered address. It then sends the price to the treasury and calls managerMint(address) on the sale's collection. Under EIP-8151 a signer with real code recovers to nothing and recover reverts, so purchases signed by it fail. addSigner and removeSigner are onlyOwner; the owner 0xaffed4f3 is an account with no code, 466 transactions, and itself a signer. mintTo (206-249) lets a signer mint to any address directly, without payment or signature. At the block the contract is not paused, nextId is 15, sales 1-8 have no tokens left, and sales 9-14 (no end time) mint from 0x260ccdf4, whose managerMint reverts 'caller is not the manager' for this contract. The owner can reopen the signed path by createBuyNow on a collection that accepts this contract, or by upgrading (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _verifySignedMessage only recovers and calls isSigner (SignerRoleUpgradeable.sol 59); no code-size branch.
- Ruled out: path closed for good: no, the owner is a live account with no code, can create new sales (createBuyNow) and upgrade; the dormancy is stated on the card.
- Ruled out: direct path: mintTo lets a signer mint directly by msg.sender, so a migrated signer can still mint, but a buyer's paid purchase through buyNow has no unsigned path.
- Ruled out: breaks by itself: no fixed gas; the recovery goes through Solidity's ecrecover with all gas.
- Ruled out: unused implementation: this is the proxy in use (owner set, nextId 15), not the bare implementation.
- Ruled out: collections 0x691ca0d6 and 0x48b3bf1e list this contract among their managers, but their sales here (1-8) are sold out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
