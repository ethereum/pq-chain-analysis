---
id: linksdao-69611576-rotate-signer-before-migrating
format: 2
title: LinksDAO's whitelist mint stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x696115768bbef67be8bd408d760332a7efbee92d'
  name: LinksDAO
  code: verified
  code_url: https://etherscan.io/address/0x696115768bbef67be8bd408d760332a7efbee92d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4bd21a6cfb4b2063a690d17fba5372785b25528'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 288
impact: liveness
action: Replace the whitelist signing key with setWhitelistSigningAddress before the key's account takes real code
  or the sale reopens.
evidence_level: source
checks:
- id: recover
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 63
  - 68
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist key, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/EIP712Whitelisting.sol
  line: 51
  has: modifier requiresWhitelist(bytes calldata signature) {
  says: the signature check is a modifier, so each function that carries it checks the signature
  for:
  - what
- id: ecrecover
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile, which EIP-8151 changes
  for:
  - evidence-1
  - what
- id: mint-prem
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 265
  has: function mintPremiumWhitelist(uint256 count, bytes calldata signature) public payable requiresWhitelist(signature)
    nonReentrant {
  says: the premium whitelist mint is the function that carries the signature check
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x696115768bbef67be8bd408d760332a7efbee92d'
  slot: '0x8'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored whitelist key is 0xd05f9d82c76076d0af50d14ad7273984d25fa9e4
  for:
  - what
- id: signer-code
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the key's account holds no code at the block, so its signatures count today
  for:
  - action
  - justification
  - what
- id: setter
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 47
  - 49
  has: whitelistSigningKey = newSigningKey;
  says: setWhitelistSigningAddress replaces the stored key
  for:
  - action
  - evidence-1
  - justification
- id: setter-owner
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/EIP712Whitelisting.sol
  line: 47
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: only the owner can replace the stored key
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: owner()(address)
  is: '0xf4bd21a6cfb4b2063a690d17fba5372785b25528'
  says: the owner at the block is 0xf4bd21a6cfb4b2063a690d17fba5372785b25528
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xf4bd21a6cfb4b2063a690d17fba5372785b25528'
  is: empty
  says: the owner account holds no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xf4bd21a6cfb4b2063a690d17fba5372785b25528'
  is: 89
  says: the owner account has sent 89 transactions, so it is live
  for:
  - action
  - justification
  - what
- id: sale-off
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: whitelistSaleIsActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - what
- id: sale-flip
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  lines:
  - 78
  - 80
  has: function flipWhitelistSaleState() external onlyOwner {
  says: the owner can switch the whitelist sale back on
  for:
  - what
- id: prem-count
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: totalPremiumSupply()(uint256)
  is: 2455
  says: 2,455 premium tokens are minted at the block
  for:
  - what
- id: prem-cap
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_PREMIUM_SUPPLY()(uint256)
  is: 2727
  says: the premium supply cap is 2,727
  for:
  - what
- id: prem-reserved
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_PREMIUM_RESERVED_SUPPLY()(uint256)
  is: 272
  says: 272 premium tokens are held back from the public cap
  for:
  - what
- id: prem-require
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 268
  has: require(totalPremiumSupply() < MAX_PREMIUM_SUPPLY - MAX_PREMIUM_RESERVED_SUPPLY + count - 1, "Exceeds max
    supply");
  says: the premium whitelist mint compares the premium count with 2,727 minus 272 plus the quantity minus one
  for:
  - what
- id: prem-wl-count
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: totalPremiumWhitelistMints()(uint256)
  is: 932
  says: 932 premium tokens were minted in the whitelist sale
  for:
  - what
- id: prem-wl-cap
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_PREMIUM_WHITELIST_SUPPLY()(uint256)
  is: 1363
  says: the premium whitelist cap is 1,363 tokens
  for:
  - what
- id: prem-wl-require
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 267
  has: require(totalPremiumWhitelistMints() + count - 1 < MAX_PREMIUM_WHITELIST_SUPPLY, "Exceeds whitelist supply");
  says: a premium whitelist mint needs 932 plus the quantity minus one below 1,363
  for:
  - what
- id: prem-id
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 281
  has: _safeMint(_msgSender(), MAX_STANDARD_SUPPLY + MAX_PREMIUM_RESERVED_SUPPLY + totalPremiumSupply());
  says: each premium token minted gets id 6,363 + 272 + the premium count
  for:
  - what
- id: prem-price
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: PREMIUM_PRICE()(uint256)
  is: 720000000000000000
  says: a premium token costs 0.72 ETH
  for:
  - notes
- id: prem-price-require
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 270
  has: require(msg.value >= PREMIUM_PRICE * count, "Insufficient payment");
  says: the buyer pays the premium price for each token
  for:
  - notes
- id: multimint
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_MULTIMINT()(uint256)
  is: 3
  says: one mint takes up to three tokens
  for:
  - what
- id: token-9090
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: ownerOf(uint256)(address)
  args:
  - 9090
  is: '0x7254ed35a5d049d19feea46a625353fd7fca8605'
  says: token 9,090 exists
  for:
  - what
- id: token-9091
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: ownerOf(uint256)(address)
  args:
  - 9091
  reverts: true
  says: token 9,091 does not exist at the block
  for:
  - what
- id: prem-mint-passes
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  data: '0x567ec097000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cb5e05d5326a5eacfb99053e39ba492eacc52bdf2c8b9d77cfae6d335f4f14a170b9416c7b6000319ca2a34e1a8bad577aef4332f3de87ce27bd411a5489ec251b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  is: 0x
  override:
    '0x696115768bbef67be8bd408d760332a7efbee92d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000f6c5c49db527873c2b905cf7468a32749ac81e0e'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000001002900b4d15f77bac83c4cbdacbda280fd0a11dc3c'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the sale on, the key replaced by the signing key and the price zero, a mint of two premium tokens returns
    without reverting
  for:
  - what
- id: prem-mint-one-reverts
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  data: '0x567ec097000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cb5e05d5326a5eacfb99053e39ba492eacc52bdf2c8b9d77cfae6d335f4f14a170b9416c7b6000319ca2a34e1a8bad577aef4332f3de87ce27bd411a5489ec251b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Exceeds max supply
  override:
    '0x696115768bbef67be8bd408d760332a7efbee92d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000f6c5c49db527873c2b905cf7468a32749ac81e0e'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000001002900b4d15f77bac83c4cbdacbda280fd0a11dc3c'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: under the same hypothetical, a mint of one premium token still reverts on the supply cap
  for:
  - what
- id: std-count
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: totalStandardSupply()(uint256)
  is: 5727
  says: 5,727 standard tokens are minted at the block
  for:
  - notes
- id: std-cap
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_STANDARD_SUPPLY()(uint256)
  is: 6363
  says: the standard supply cap is 6,363
  for:
  - notes
- id: std-reserved
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: MAX_STANDARD_RESERVED_SUPPLY()(uint256)
  is: 636
  says: 636 standard tokens are held back from the public cap
  for:
  - notes
- id: std-require
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 246
  has: require(totalStandardSupply() < MAX_STANDARD_SUPPLY - MAX_STANDARD_RESERVED_SUPPLY + count - 1, "Exceeds
    max supply");
  says: the standard whitelist mint compares the standard count with 6,363 minus 636 plus the quantity minus one
  for:
  - notes
- id: std-id
  source: '0x696115768bbef67be8bd408d760332a7efbee92d'
  file: contracts/linksdao.sol
  line: 259
  has: _safeMint(_msgSender(), MAX_STANDARD_RESERVED_SUPPLY + totalStandardSupply());
  says: each standard token minted gets id 636 plus the standard count
  for:
  - notes
- id: token-6364
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  fn: ownerOf(uint256)(address)
  args:
  - 6364
  is: '0xf4bd21a6cfb4b2063a690d17fba5372785b25528'
  says: token 6,364 already exists
  for:
  - notes
- id: std-mint-reverts
  call: '0x696115768bbef67be8bd408d760332a7efbee92d'
  data: '0x610c1597000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cb5e05d5326a5eacfb99053e39ba492eacc52bdf2c8b9d77cfae6d335f4f14a170b9416c7b6000319ca2a34e1a8bad577aef4332f3de87ce27bd411a5489ec251b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'ERC721: token already minted'
  override:
    '0x696115768bbef67be8bd408d760332a7efbee92d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000f6c5c49db527873c2b905cf7468a32749ac81e0e'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000001002900b4d15f77bac83c4cbdacbda280fd0a11dc3c'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a standard whitelist mint of two tokens reverts because the token id it would mint already exists
  for:
  - notes
- id: no-proxy
  storage: '0x696115768bbef67be8bd408d760332a7efbee92d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: this-code
  code: '0x696115768bbef67be8bd408d760332a7efbee92d'
  is: contract
  bytes: 15844
  says: this address runs 15,844 bytes of its own contract code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69611576, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LinksDAO, verified source: the premium whitelist mint checks an ECDSA signature recovering to the
    whitelistSigningKey, which only the owner''s setWhitelistSigningAddress writes (slot 8 holds 0xd05f9d82…a9e4,
    no code), so the key must be rotated before its account takes real code. The path is dormant, not closed: whitelistSaleIsActive
    is false, but flipWhitelistSaleState is onlyOwner and the owner is a live codeless EOA (nonce 89), and a two-token
    premium mint still passes the supply checks (2,455 < 2,727-272+1 and 932+1 < 1,363) while a one-token mint reverts
    Exceeds max supply. Only the premium mint survives: the standard one reverts because token 6,364 already exists.
    The two override calls zero the price and stub the key because a check cannot send ETH, while with the real
    0.72 ETH price and a funded sender the mint also returns. Nothing breaks by itself: signer and owner have no
    code, the only recovery is ECDSA.recover to ecrecover, no ERC-1271 selector, no fixed gas amount. The author
    first drafted a removal and changed to a finding when the refuter''s reading showed the mint still passes. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The whitelist modifier recovers with ECDSA and requires the stored key, which only the owner's setWhitelistSigningAddress writes, and a two-token premium mint still passes the supply checks while the sale is off."
  claims: "0c3c3d1c97108d54661d271db09882f5484812371295e76cc50b36c1e598ba4b"
related: []
---

## What happens

LinksDAO sells premium tokens in a whitelist sale only with a pass signed by one stored key. The sale is off and the owner can switch it on; a mint of two premium tokens still fits the supply checks. If the key's account takes real code, passes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintPremiumWhitelist](https://etherscan.io/address/0x696115768bbef67be8bd408d760332a7efbee92d#code) takes a pass only if ECDSA recovers the stored whitelist key, which setWhitelistSigningAddress replaces.

## Reviewer notes

### Mechanism

mintPremiumWhitelist (linksdao.sol 265-285) carries requiresWhitelist (EIP712Whitelisting.sol 51-70): it rebuilds keccak(0x1901, DOMAIN_SEPARATOR, keccak(abi.encode(MINTER_TYPEHASH, msg.sender))), recovers it with OpenZeppelin ECDSA (ecrecover, ECDSA.sol 173) and requires the recovered address to equal whitelistSigningKey, an internal address in storage slot 8 (0xd05f9d82c76076d0af50d14ad7273984d25fa9e4, no code, nonce 10), which onlyOwner setWhitelistSigningAddress (47-49) can replace. At block 26,438,999 whitelistSaleIsActive is false and the owner (0xf4bd21a6cfb4b2063a690d17fba5372785b25528, no code, nonce 89) can flip it with flipWhitelistSaleState (78-80). The mint then passes its supply checks for a count of two: line 267 requires 932 + count - 1 < 1,363 and line 268 requires 2,455 < 2,455 + count - 1, which holds for two; the ids it mints, 9,091 and 9,092, are free (token 9,090 exists, 9,091 does not). The standard whitelist mint cannot mint: line 246 fails for one token, and for two it would mint id 6,364, already a premium token. EIP-8151 makes ecrecover return nothing for an account with real code, so every whitelist mint reverts once the stored key's account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: no. The premium whitelist mint reverts for one token, but a call with the sale on, the stored key replaced by the key that signed it and the price set to zero returns without reverting for two tokens; with the real price and a funded sender (0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045, 5.79 ETH at the block) it also returns.
- Ruled out: the standard whitelist mint: it cannot mint. A mint of one token fails the supply check (5,727 against 6,363 minus 636); two or three pass it but the first id they would mint, 6,364, is already a premium token, so the call reverts with 'ERC721: token already minted'.
- Ruled out: an ERC-1271 path for a signer with code: none; the modifier only compares the ECDSA recovery with the stored key (lines 63-68), and neither source file calls isValidSignature.
- Ruled out: a direct path without a signature: the owner's reserved mints need none, but both reserved caps are full (636 of 636 and 272 of 272).
- Ruled out: a dead or absent owner: the owner is an account with no code that has sent 89 transactions, and setWhitelistSigningAddress and flipWhitelistSaleState are onlyOwner.
- Ruled out: another address running this code: the dossier lists this address alone in its family, and the EIP-1967 implementation slot is empty.
- Ruled out: a rated issue beside the notice: the dossier holds no replay of a real transaction (scan.families.*.replays is empty), so nothing is claimed about sender gas limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
