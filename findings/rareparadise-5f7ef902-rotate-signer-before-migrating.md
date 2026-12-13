---
id: rareparadise-5f7ef902-rotate-signer-before-migrating
format: 2
title: RareParadise whitelist mint stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner, the same account, can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  name: RareParadise
  code: verified
  code_url: https://etherscan.io/address/0x5f7ef902992f14c338a4271431bcc3825b1fa899#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b20a6392ad880141b243c20148e59bb3189e1e6'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Call setSigner with a new key before moving the signer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  file: RareParadise.sol
  line: 3354
  has: keccak256(abi.encode(msg.sender)).toEthSignedMessageHash().recover(signature) == signer
  says: a whitelist mint needs an ECDSA signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  file: RareParadise.sol
  lines:
  - 3405
  - 3408
  has: function setSigner(address value) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: signer()(address)
  is: '0x9b20a6392ad880141b243c20148e59bb3189e1e6'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: owner()(address)
  is: '0x9b20a6392ad880141b243c20148e59bb3189e1e6'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9b20a6392ad880141b243c20148e59bb3189e1e6'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x9b20a6392ad880141b243c20148e59bb3189e1e6'
  is: 30
  says: the owner account has sent 30 transactions, so it is live
  for:
  - notes
- id: supply
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens are minted
  for:
  - what
- id: maxsupply
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: maxSupply()(uint16)
  is: 5000
  says: the cap is 5,000, so the mint is sold out
  for:
  - what
- id: maxlocked
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: maxSupplyLocked()(bool)
  is: false
  says: the cap is not locked
  for:
  - what
- id: setmax
  source: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  file: RareParadise.sol
  lines:
  - 3383
  - 3384
  has: function setMaxSupply(uint16 value) external onlyOwner {
  says: the owner can change the cap while it is not locked
  for:
  - what
- id: withdraw
  source: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  file: RareParadise.sol
  lines:
  - 3431
  - 3432
  has: SafeTransferLib.safeTransferETH(msg.sender, address(this).balance);
  says: the owner withdraws all mint proceeds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: public-mint-line
  source: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  file: RareParadise.sol
  lines:
  - 3289
  - 3298
  has: requireExactPayment(_publicPriceUnits, quantity)
  says: publicMint has no signature modifier
  for:
  - what
- id: public-price-zero
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: publicPrice()(uint256)
  is: 0
  says: the public mint costs nothing
  for:
  - what
- id: not-paused
  call: '0x5f7ef902992f14c338a4271431bcc3825b1fa899'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f7ef902, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-happens: publicMint is open with no signature (not paused, price 0), so the card should
    say the same mint stays open without a signature if whitelist mints fail (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rare Paradise: whitelistMint requires an ECDSA signature from the stored signer, who is also
    the owner (account without code, nonce 30); setSigner replaces it. Sold out at 5,000 of 5,000, cap not locked.
    Migration notice, PQ-17, INFORMATIONAL (from LOW). Refuter objected that the free unsigned publicMint went unmentioned;
    reader''s correction: What happens names the free public mint (with the refuter''s three checks) and says both
    are sold out; ruled_out explains why the signed path still counts (whitelist price 0.009 ETH, both prices owner-set).'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and signer show whitelistMint requires the stored signer; the card names the free unsigned publicMint and the sold-out supply read at the block"
  claims: "623146b4f7f73ae5d248e7aea7e5548e0bc0f779509ce0cb28868527d4dbfb57"
related: []
---

## What happens

Its whitelist mint needs an ECDSA signature from one stored signer key, also the owner; a free public mint needs none. If that account moves to real code, whitelist mints fail; an EIP-7702 delegation keeps working. Both mints are sold out at 5,000 of 5,000; the owner can raise the cap.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5f7ef902992f14c338a4271431bcc3825b1fa899#code) requires that the recovered address equal the stored signer; setSigner (owner only) replaces it.
- The [signer and owner](https://etherscan.io/address/0x9b20a6392ad880141b243c20148e59bb3189e1e6) are one account without code.

## Reviewer notes

### Mechanism

whitelistMint (line 3300) runs requireSignature, which recovers an ECDSA signature over keccak256(abi.encode(msg.sender)) as an eth-signed message and requires it to equal the stored signer (line 3354). setSigner (lines 3405-3408, onlyOwner) replaces signer with any non-zero address. At the block signer and owner are the same plain account (no code, nonce 30). Because onlyOwner checks msg.sender, that account could still call setSigner after taking real code. The sale is not paused, but totalSupply equals maxSupply (5,000), so every mint reverts on the supply check today; setMaxSupply (line 3383) is owner-only and maxSupplyLocked is false, mintLocked is false, so the owner can reopen it. publicMint (line 3289) needs no signature and costs 0 at the block; airdrop lets the owner mint directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: requireSignature compares only the ECDSA-recovered address with signer (line 3354).
- Ruled out: path closed for good: the mint is sold out, but maxSupplyLocked is false and the owner, a live account with nonce 30, can call setMaxSupply.
- Ruled out: a rated issue: no fixed gas amount and no signature held by another party is rechecked later; the recovery is in the same call as the mint.
- Ruled out: a proxy or copies: the address is not a proxy and the dossier lists no copies.
- Ruled out: a direct twin for the buyer: publicMint (lines 3289-3298) has the same guards without a signature and costs 0 at the block, while the whitelist price is 0.009 ETH; the owner can set either price, so the signed path is kept as a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
