---
id: pumples-6fb5d244-fixed-signer
format: 2
title: Pumples whitelist and public mints stop if a signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  name: Pumples
  code: verified
  code_url: https://etherscan.io/address/0x6fb5d24447a668963315d7a614b1710458ef6bb5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55255a664925053a884a0013f4aff6150e6638e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
unfixed: third-party
action: Keep both mint signer accounts as plain accounts or EIP-7702 delegations while mints are open; no function
  can replace them.
evidence_level: source
checks:
- id: wl-recover
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 2416
  - 2421
  has: if(signerAddressWL != keccak256(
  says: the whitelist mint accepts only a signature that recovers to signerAddressWL
  for:
  - evidence-1
  - justification
  - what
- id: pub-recover
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 2444
  - 2449
  has: if(signerAddressPublic != keccak256(
  says: the public mint accepts only a signature that recovers to signerAddressPublic
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 2395
  - 2396
  has: signerAddressWL = _signerAddressWL; signerAddressPublic = _signerAddressPublic;
  says: both signers are assigned in the constructor, the only assignment in the source
  for:
  - action
  - justification
  - what
- id: signer-wl
  storage: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  slot: '0x10'
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: signerAddressWL is 0x6d5cffbcbef82b9e7e302a195ffdb282c188addb at the block
  for:
  - evidence-2
- id: signer-pub
  storage: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  slot: '0x11'
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: signerAddressPublic is 0xd88306b19a660836379dab1845624b3a87998917 at the block
  for:
  - evidence-2
- id: wl-code
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the whitelist signer holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: pub-code
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the public signer holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: step
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: sellingStep()(uint8)
  is: '1'
  says: the sale is in its general-sale step at the block
  for:
  - action
  - what
- id: supply
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: totalSupply()(uint256)
  is: '5360'
  says: 5,360 tokens are minted at the block
  for:
  - what
- id: supply-cap
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2378
  has: uint private constant MAX_SUPPLY = 10000;
  says: the supply cap is a constant of 10,000
  for:
  - what
- id: wl-used
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: amountWLMinted()(uint256)
  is: '1174'
  says: 1,174 whitelist mints are used at the block
  for:
  - what
- id: wl-max
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: MAX_WL()(uint256)
  is: '2000'
  says: the whitelist cap is 2,000
  for:
  - what
- id: price
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: publicSalePrice()(uint256)
  is: '1000000000000000'
  says: the public sale price is 0.001 ETH, above zero
  for:
  - what
- id: tx-cap
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: maxAmountPerTxnPublic()(uint256)
  is: '10'
  says: a public mint is capped at ten tokens per transaction
  for:
  - notes
- id: wl-per-wallet
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: maxMintAmountPerWhitelist()(uint256)
  is: '1'
  says: a whitelist wallet is capped at one token
  for:
  - what
- id: wl-counter
  call: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  fn: getNumberWLMinted(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0'
  says: an address that never minted has a whitelist counter of 0
  for:
  - what
- id: wl-fn
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2410
  has: function WLMint(address _account, uint _quantity, bytes calldata signature) external {
  says: the whitelist mint takes no payment
  for:
  - what
- id: wl-step
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2413
  has: if(sellingStep != Step.GeneralSale) revert Unauthorized();
  says: the whitelist mint requires the general-sale step
  for:
  - what
- id: wl-cap
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2414
  has: if(amountWLMinted + _quantity > MAX_WL) revert Unauthorized();
  says: the whitelist mint requires room under the whitelist cap
  for:
  - what
- id: wl-supply
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2415
  has: if(totalSupply() + _quantity > MAX_SUPPLY) revert Unauthorized();
  says: the whitelist mint requires room under the supply cap
  for:
  - what
- id: wl-wallet
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2423
  has: if(mintedAmountNFTsperWalletWhitelistSale[msg.sender] + _quantity > maxMintAmountPerWhitelist) revert Unauthorized();
  says: the whitelist mint caps each wallet's count
  for:
  - what
- id: pub-price
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2433
  has: if(price <= 0) revert("Price is 0");
  says: the public mint requires a price above zero
  for:
  - what
- id: pub-txcap
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2436
  has: if(_quantity > maxAmountPerTxnPublic) revert Unauthorized();
  says: the public mint caps each transaction
  for:
  - what
- id: pub-step
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2438
  has: if(sellingStep != Step.GeneralSale) revert Unauthorized();
  says: the public mint requires the general-sale step
  for:
  - what
- id: pub-supply
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2439
  has: if(totalSupply() + _quantity > MAX_SUPPLY) revert Unauthorized();
  says: the public mint requires room under the supply cap
  for:
  - what
- id: wl-qty
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2412
  has: if(_quantity <= 0) revert("Quantity is 0");
  says: the whitelist mint requires a quantity above zero
  for:
  - notes
- id: pub-qty
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  line: 2434
  has: if(_quantity <= 0) revert("Quantity is 0");
  says: the public mint requires a quantity above zero
  for:
  - notes
- id: pub-value
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 2440
  - 2443
  has: if(msg.value < price * _quantity) revert InsufficientValue({
  says: the public mint requires payment of the price times the quantity
  for:
  - notes
- id: oz-zero
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 1030
  - 1033
  has: address signer = ecrecover(hash, v, r, s);
  says: a recovery that yields no address is an error, so a signer with real code fails the mint
  for:
  - what
- id: opensea
  source: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  file: Pumples.sol
  lines:
  - 2401
  - 2403
  has: if(totalSupply() != 0) revert Unauthorized();
  says: the only other mint needs an empty supply, so there is no unsigned mint path
  for:
  - notes
- id: tx-mint
  tx: '0x566c04bc997661166cc06a0ac357a2ef440fe144abad6a0a8f02a381952d1639'
  to: '0x6fb5d24447a668963315d7a614b1710458ef6bb5'
  ok: true
  says: a public mint through this contract succeeded in 2023
  for:
  - evidence-3
- id: "who-sends"
  source: "0x6fb5d24447a668963315d7a614b1710458ef6bb5"
  file: "Pumples.sol"
  line: 2419
  has: "bytes32(uint256(uint160(msg.sender)))"
  says: "WLMint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fb5d244, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Pumples mints NFTs against two keys written only in the constructor, so the old root issue (a signer
    a function replaces) is wrong: it is fixed-signer, still PQ-17, INFORMATIONAL (was LOW). Both mints are live
    at the block (sellingStep 1, 5,360 of 10,000, 1,174 of 2,000 whitelist places), the signers hold no code, and
    no function, proxy or upgrade replaces either key, so the card''s action is to keep them plain accounts or delegations.
    Refuter agreed after checking the constructor-only writes, both caps and the unsigned mintForOpensea path; no
    corrections. Checked with verify_card.py (accept) for the card as filed.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLMint and publicSaleMint compare ECDSA recoveries with two constructor-only keys (Pumples.sol 2395-2416, 2431-2452); no setter, proxy or 1271; both mints open at 5,360 of 10,000"
  claims: "ea0ff165fa69e00fb427f458d68ccdf6f8223ffc067efa592ee5cc5d10455694"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: both mints require the recovery to equal a constructor-set signer, both signer accounts hold no code, and the sale is live (step 1, supply 5,360 of 10,000)."
  claims: "ea0ff165fa69e00fb427f458d68ccdf6f8223ffc067efa592ee5cc5d10455694"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signers read from storage and codeless; assigned only in the constructor; mints only, no funds behind the signature; INFORMATIONAL and unfixed third-party hold; all checks ok"
  claims: "19361b16c0578a8b77d87baa7aef05c76e03af2f664015bba2c87b59300f0538"
related: []
---

## What happens

Pumples mints NFTs at 0.001 ETH, one free per whitelisted buyer, each with a signature from one of two fixed keys. Both mints are open at the block: 5,360 of 10,000 minted, 1,174 of 2,000 whitelist places used. If a signer takes real code its mint stops for good. Buyers cannot make it vouch.

## Evidence

- [Both mints](https://etherscan.io/address/0x6fb5d24447a668963315d7a614b1710458ef6bb5#code) accept only a signature recovering to signerAddressWL or signerAddressPublic.
- Both signers are plain accounts at the block: [0x6d5cffbc](https://etherscan.io/address/0x6d5cffbcbef82b9e7e302a195ffdb282c188addb) and [0xd88306b1](https://etherscan.io/address/0xd88306b19a660836379dab1845624b3a87998917).
- [A 2023 public mint](https://etherscan.io/tx/0x566c04bc997661166cc06a0ac357a2ef440fe144abad6a0a8f02a381952d1639) bought ten tokens with such a signature.

## Reviewer notes

### Mechanism

WLMint (Pumples.sol, lines 2410-2428) requires a quantity above zero, sellingStep == GeneralSale, amountWLMinted + quantity <= MAX_WL, totalSupply() + quantity <= MAX_SUPPLY, the caller's whitelist counter + quantity <= maxMintAmountPerWhitelist, and signerAddressWL == the address recovered from the caller's signed message. publicSaleMint (2431-2452) requires a price above zero, quantity <= maxAmountPerTxnPublic, the same step and supply guards, msg.value >= price * quantity, and signerAddressPublic == the same recovery. Both signers are private addresses written only in the constructor (2395-2396); no other line of the verified source assigns them, and the contract is neither a proxy nor upgradeable. At block 26,438,999: sellingStep 1, totalSupply 5,360, amountWLMinted 1,174, MAX_WL 2,000, publicSalePrice 1e15 wei, maxAmountPerTxnPublic 10, maxMintAmountPerWhitelist 1; both signers hold no code. ECDSA.recover (1029-1033) treats a zero recovery as an error, so a signer with real code makes the mint revert. mintForOpensea (2401-2403) needs totalSupply() == 0, so it is no unsigned mint path. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: both mints compare the ecrecover result only (lines 2416-2421 and 2444-2449).
- Ruled out: a setter for either signer: the only writes in the verified source are the declarations (2364-2365) and the constructor (2395-2396); no function assigns them.
- Ruled out: the owner as the trusted key (the old row's lead): neither mint compares anything with owner(); the owner-only functions change the step, price, caps and base URI only (2401-2471).
- Ruled out: an upgrade: the contract is not a proxy and its code is not upgradeable, so the two signers cannot change after deployment.
- Ruled out: an unsigned mint path: mintForOpensea (2401-2403) needs totalSupply() == 0 and the supply is 5,360; every other mint needs one of the two signatures.
- Ruled out: a closed sale: sellingStep is 1 (GeneralSale), 5,360 of 10,000 minted, 1,174 of 2,000 whitelist places used, and the price is above zero at the block.
- Ruled out: a minter's own account taking real code: the recovery returns the signer, not the caller, so only a signer's migration matters (lines 2416-2421).
- Ruled out: funds at stake: the contract holds 1 wei and no priced tokens, so a stopped mint locks nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
