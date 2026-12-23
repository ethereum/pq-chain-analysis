---
id: menacewarriors-db64884d-rotate-signer-before-migrating
format: 2
title: NFT presale mints fail if a signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key moves to real code, and the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  name: MenaceWarriors
  code: verified
  code_url: https://etherscan.io/address/0xdb64884dff5f4204e08e9c63b77d4d613e6180d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with changeVIPSignerAddress or changeWLSignerAddress before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  file: MenaceWarriors.sol
  line: 1037
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover returns the address ecrecover gives
  for:
  - what
- id: vip
  source: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  file: MenaceWarriors.sol
  lines:
  - 2424
  - 2429
  has: if(signerAddressVIP != keccak256(
  says: VIPMint reverts unless the recovered address is the stored VIP signer
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  file: MenaceWarriors.sol
  lines:
  - 2456
  - 2461
  has: if(signerAddressWL != keccak256(
  says: WLMint reverts unless the recovered address is the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setters
  source: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  file: MenaceWarriors.sol
  lines:
  - 2408
  - 2414
  has: function changeWLSignerAddress(address newSigner) external onlyOwner{
  says: the owner replaces either signer key
  for:
  - action
  - evidence-2
  - justification
- id: setstep
  source: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  file: MenaceWarriors.sol
  line: 2480
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale step
  for:
  - what
- id: owner
  call: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  fn: owner()(address)
  is: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
  is: 127
  says: the owner is a live account that has sent 127 transactions
  for:
  - action
  - justification
- id: owner-code
  code: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: step
  call: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  fn: sellingStep()(uint8)
  is: '0'
  says: 'the sale is at step Before: neither signed mint is open'
  for:
  - what
- id: supply
  call: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  fn: totalSupply()(uint256)
  is: '40'
  says: 40 tokens exist at the block
  for:
  - what
- id: vip-key
  storage: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  slot: 16
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: the stored VIP signer
  for:
  - notes
- id: wl-key
  storage: '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  slot: 17
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the stored whitelist signer
  for:
  - notes
- id: vip-key-code
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the VIP signer has no code at the block
  for:
  - notes
- id: wl-key-code
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdb64884dff5f4204e08e9c63b77d4d613e6180d2'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-db64884d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: MenaceWarriors VIP and whitelist mints check two stored signer keys; the live owner
    can replace either; sale not open (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c0e13c2859ef86f04d1a28631c40bb86bdc0aa8938426edad8c08c24e8f4690b"
related: []
---

## What happens

VIP and whitelist mints need the buyer's address signed by a stored signer key, recovered with ECDSA. If that signer's account moves to real code, the mints fail; an EIP-7702 delegation keeps working. At this block neither mint is open and 40 tokens exist; the owner can open them.

## Evidence

- [VIPMint and WLMint](https://etherscan.io/address/0xdb64884dff5f4204e08e9c63b77d4d613e6180d2#code) revert unless the recovered address equals the stored VIP or whitelist signer.
- [changeVIPSignerAddress and changeWLSignerAddress](https://etherscan.io/address/0xdb64884dff5f4204e08e9c63b77d4d613e6180d2#code) let the owner replace either signer.

## Reviewer notes

### Mechanism

VIPMint (lines 2421-2434) requires sellingStep == VIPSale, then hashes msg.sender as an eth_sign message, recovers it with OpenZeppelin ECDSA.recover (ecrecover at line 1037) and reverts unless it equals signerAddressVIP (storage slot 16). WLMint (lines 2449-2466) does the same against signerAddressWL (slot 17) when sellingStep == WhitelistSale and the price is paid. There is no ERC-1271 branch. The owner replaces either key with changeVIPSignerAddress / changeWLSignerAddress (lines 2408-2414, onlyOwner) and moves the sale with setStep (line 2480). At block 26,438,999 sellingStep is 0 (Before), totalSupply is 40 (the owner-only mintForOpensea amount), the owner 0x4c94...29a9 is an account without code with nonce 127, and both signers (0xd883...8917, 0x6d5c...addb) are accounts without code that have sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: VIPMint and WLMint compare only the ECDSA result (lines 2424-2429, 2456-2461).
- Ruled out: a path closed for good: the sale is at step Before, but the owner is a live account (nonce 127, no code) that can call setStep.
- Ruled out: a direct path to the same act: publicSaleMint mints without a signature but only at step PublicSale and at the public price; it is no VIP or whitelist mint.
- Ruled out: breaking by itself: the recovery goes through ECDSA.recover , whose ecrecover call forwards all gas; no fixed gas amount is in the source.
- Ruled out: value: the contract holds 0 ETH at the block, so whose is left empty; other token balances were not enumerated and the card claims nothing about them.
- Ruled out: a buyer whose account has real code is not recovered: the signature is the signer's, and msg.sender is only hashed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
