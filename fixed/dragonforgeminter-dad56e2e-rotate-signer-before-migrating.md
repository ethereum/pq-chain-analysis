---
id: dragonforgeminter-dad56e2e-rotate-signer-before-migrating
format: 2
title: Dragon Forge presale stops if its allow-list signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  name: DragonForgeMinter
  code: verified
  code_url: https://etherscan.io/address/0xdad56e2e4c9520e57f8f843143412b743d082505#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb87f75a1165dabbedbe4c2784c1130897c790c4f'
value:
  usd: 156
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the allow-list signer with setAllowListSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  line: 133
  has: address signer = digest.recover(signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 135
  - 136
  has: signer != allowListSigner
  says: the recovered address must equal the stored allow-list signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  line: 140
  has: DragonForgeNFT.mint(msg.sender, numberOfTokens);
  says: a valid presale call mints NFTs to the buyer
  for:
  - what
- id: window
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 112
  - 115
  has: block.timestamp > _saleConfig.publicSaleStartTime
  says: the presale is open only between preSaleStartTime and publicSaleStartTime
  for:
  - what
- id: sale
  call: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  data: '0x90aa0b0f'
  is: '0x0000000000000000000000000000000000000000000000000000000062802660000000000000000000000000000000000000000000000000000000006282c9600000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000015181ff25a98000'
  says: 'saleConfig: presale from 1652565600 to 1652738400 (2022-05-16 22:00 UTC), mint limit 50, prices 0.08 and
    0.095 ETH'
  for:
  - what
- id: configure
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 82
  - 98
  has: external onlyOwner
  says: configureSales lets the owner set new sale times, limit and prices
  for:
  - evidence-2
  - what
- id: setsigner
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 101
  - 103
  has: function setAllowListSigner(address newSigner) external onlyOwner {
  says: the owner can replace the allow-list signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  fn: owner()(address)
  is: '0xb87f75a1165dabbedbe4c2784c1130897c790c4f'
  says: the owner who can call setAllowListSigner and configureSales
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb87f75a1165dabbedbe4c2784c1130897c790c4f'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0xb87f75a1165dabbedbe4c2784c1130897c790c4f'
  min: 146
  says: the owner has sent 146 transactions, so its key is live
  for:
  - action
  - justification
- id: signer
  call: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  fn: allowListSigner()(address)
  is: '0xab9ce1588d245d7bb2556ce4a79584dc20b0e613'
  says: an allow-list signer is set
  for:
  - what
- id: signercode
  code: '0xab9ce1588d245d7bb2556ce4a79584dc20b0e613'
  is: empty
  says: the signer has no code today, so its signatures still count
  for:
  - what
- id: signernonce
  nonce: '0xab9ce1588d245d7bb2556ce4a79584dc20b0e613'
  is: 0
  says: the signer has sent no transaction; it is presumed live
  for:
  - notes
- id: minter
  call: '0x0a48b6665bf02401af239297bad7d546202d75cc'
  fn: isApprovedMinter(address)(bool)
  args:
  - '0xdad56e2e4c9520e57f8f843143412b743d082505'
  is: true
  says: the Dragon Forge token accepts mints from this minter
  for:
  - what
- id: supply
  call: '0x0a48b6665bf02401af239297bad7d546202d75cc'
  fn: totalSupply()(uint256)
  is: 632
  says: 632 Dragon Forge tokens are minted
  for:
  - notes
- id: limit
  call: '0x0a48b6665bf02401af239297bad7d546202d75cc'
  fn: supplyLimit()(uint256)
  is: 2201
  says: the token's supply limit is 2,201, so minting can continue
  for:
  - notes
- id: buy
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  line: 143
  has: function buy(uint256 numberOfTokens) external payable {
  says: a public sale path that needs no signature
  for:
  - notes
- id: payees
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 39
  - 52
  has: PaymentSplitter(_payees, _shares)
  says: sale income is split among seven fixed payees
  for:
  - whose
- id: withdraw
  source: '0xdad56e2e4c9520e57f8f843143412b743d082505'
  file: contracts/DragonForgeMinter.sol
  lines:
  - 160
  - 166
  has: release(payable(payee(i)));
  says: withdrawAll releases the ETH held to the payees, with no signature
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdad56e2e4c9520e57f8f843143412b743d082505'
  is: 86450000000000000
  says: the minter holds 0.08645 ETH
  for:
  - whose
- id: copysigner
  call: '0xba413620e98445c12d51e84d8994542847579f25'
  fn: allowListSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the other copy has no signer set
  for:
  - notes
- id: copybalance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba413620e98445c12d51e84d8994542847579f25'
  is: 0
  says: the other copy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dad56e2e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DragonForgeMinter copy in use (verified): buyPresale checks only an OpenZeppelin ECDSA signature
    against allowListSigner (no code), no ERC-1271. Dormant: the presale window ended 2022-05-16; the live owner
    (146 txs) can reopen it with configureSales and replace the signer with setAllowListSigner. 0.08645 ETH sale
    income for fixed payees (operator). The removed copy 0xba413620 is unused. PQ-17, INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DragonForgeMinter copy in use (verified): buyPresale checks only an OpenZeppelin ECDSA signature against allowListSigner (no code), no ERC-1271. Dormant: the presale window ended 2022-05-16; the li..."
  claims: "c0f013f4c81791f30e8a0ecba7b1e6a83d8de7094ae22a30ebd5e549946c9f97"
related: []
---

## What happens

This minter sells Dragon Forge NFTs; its presale mints only for buyers holding an ECDSA signature of the stored allow-list signer. If the signer's account takes real code, its signatures fail; an EIP-7702 delegation keeps working. The presale closed in May 2022; the owner can reopen it.

## Evidence

- [buyPresale](https://etherscan.io/address/0xdad56e2e4c9520e57f8f843143412b743d082505#code) recovers the signature with ECDSA and requires the stored allowListSigner.
- [setAllowListSigner](https://etherscan.io/address/0xdad56e2e4c9520e57f8f843143412b743d082505#code) lets the owner set another signer; configureSales lets it set new sale times.

## Reviewer notes

### Mechanism

buyPresale (DragonForgeMinter.sol, lines 105-141) is open only between preSaleStartTime and publicSaleStartTime (lines 112-115) and needs allowListSigner set (line 117). It hashes an EIP-712 message of the buyer (msg.sender) and its approved limit, recovers it with OpenZeppelin ECDSA (line 133) and reverts unless the result equals allowListSigner (line 135), then calls DragonForgeNFT.mint (line 140). At block 26,438,999 saleConfig holds preSaleStartTime 1652565600 and publicSaleStartTime 1652738400 (2022-05-16 22:00 UTC), so the presale is dormant; the owner (an account without code that has sent 146 transactions) can reopen it with configureSales (lines 82-99) and replace the signer with setAllowListSigner (lines 101-103). The signer 0xab9ce158... has no code and has sent no transaction, so it is presumed live. The token 0x0a48b666... lists this minter as an approved minter and has 632 of 2,201 tokens minted. The 0.08645 ETH held is sale income owed to the seven fixed payees through PaymentSplitter; withdrawAll releases it to them and does not involve the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buyPresale has none; it compares the ECDSA result with allowListSigner only (lines 133-136).
- Ruled out: a path closed for good: the presale window has passed, but the owner, an account without code that has sent 146 transactions, can set new times with configureSales and a new signer with setAllowListSigner.
- Ruled out: a direct path for the same act: buyers can mint by the public buy function (lines 143-158), open since publicSaleStartTime, without a signature, at the public price and the per-address mint limit of 50; the signer itself has no direct path that approves a presale buyer.
- Ruled out: something breaking with nobody migrating: the recovery is OpenZeppelin ECDSA through the precompile with all gas forwarded; no fixed gas amount.
- Ruled out: the other copy of this code, 0xba413620e98445c12d51e84d8994542847579f25: its allowListSigner is unset (zero address) and it holds no ETH at the block; it points at another token contract (0x76d39e85...).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
