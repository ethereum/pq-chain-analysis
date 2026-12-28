---
id: archetype-13b58991-fixed-signer
format: 2
title: 'Kawamii Teens, sold out: referral mints stop if its signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33#code
  proxy_of: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  copies: 346
  family: bcb4c5f061f4582d0d632cf0b1680782
  upgradeable: 'no'
  admin: '0xf6bd4768e672a7c98c3f76860d355e9bca566bee'
value:
  usd: 3916
  whose: users
  basis: held
activity:
  txs_90d: 119
impact: liveness
unfixed: third-party
action: Keep the affiliate signer 0x1f28…9383 without real code (an EIP-7702 delegation still recovers); nobody
  can replace it.
evidence_level: source
checks:
- id: clone
  bytecode: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  has: 363d3d373d3d3d363d7347957cf51808f0b0f5c5b953a2a2b6b2b228ca335af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone of 0x4795…ca33 with no upgrade mechanism
  for:
  - evidence-2
  - justification
  - upgradeable
- id: gate
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  line: 189
  has: if (affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - action
  - what
- id: callaff
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  line: 193
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - what
- id: recover
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  line: 416
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 418
  - 419
  has: "if (signer != affiliateSigner) {\n      revert InvalidSignature();"
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: init
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 86
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 64
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - evidence-2
- id: initslot
  storage: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's ERC721A initializable flag is set, so initialize cannot run again
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: config()(string,address,address,address,uint32,uint32,uint16,uint16,uint16)
  is:
  - ipfs://bafybeiayo6oxdo5bdvkw7qp4igrrccfdfdwe7ul7evdhkst53wv77evssm/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 3000
  - 3000
  - 4000
  - 500
  - 500
  says: the affiliate signer is 0x1f28…9383, no super affiliate, max supply 3,000
  for:
  - justification
  - what
  - whose
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account without code at the block
  for:
  - notes
- id: supply
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: totalSupply()(uint256)
  is: 3000
  says: 3,000 tokens are minted, the whole max supply
  for:
  - justification
  - what
- id: supplylater
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: totalSupply()(uint256)
  is: 3000
  at: 26538000
  says: still 3,000 tokens minted at block 26,538,000
  for:
  - what
- id: setmax
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 315
  has: function setMaxSupply(uint32 maxSupply, string memory password) external onlyOwner {
  says: the owner can set the max supply
  for:
  - what
- id: setmaxlock
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 320
  has: if (options.maxSupplyLocked) {
  says: setting the max supply is refused only once it is locked
  for:
  - what
- id: setmaxfloor
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 324
  has: if (maxSupply < _totalMinted()) {
  says: the new max supply only has to be at least what is minted
  for:
  - what
- id: setmaxwrite
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/Archetype.sol
  line: 328
  has: config.maxSupply = maxSupply;
  says: setMaxSupply writes the new cap
  for:
  - what
- id: options
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: options()(bool,bool,bool,bool,bool,bool,bool,bool)
  is:
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  says: no option is locked, including maxSupplyLocked
  for:
  - what
- id: owner
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: owner()(address)
  is: '0xf6bd4768e672a7c98c3f76860d355e9bca566bee'
  says: the owner is 0xf6bd…6bee
  for:
  - what
- id: ownernonce
  nonce: '0xf6bd4768e672a7c98c3f76860d355e9bca566bee'
  is: 1830
  says: the owner is a live account with nonce 1830
  for:
  - what
- id: invite0
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 50000000000000000
  - 50000000000000000
  - 0
  - 1686531600
  - 4294967295
  - 20
  - 4294967295
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: the public invite key 0 sells at 0.05 ETH with no end date
  for:
  - what
- id: obal
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: ownerBalance()(uint128,uint128)
  is:
  - 0
  - 0
  says: the owner's and platform's ETH shares are zero
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  is: 2170000000000000000
  says: the contract holds 2.17 ETH
  for:
  - whose
- id: aff1
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x2a467b8f134122c8b94035713e0f1160b160c157'
  is: 170000000000000000
  says: a referrer is owed 0.17 ETH
  for:
  - whose
- id: aff2
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x3aa66d4597f98130c7a319024591762d772fdb33'
  is: 460000000000000000
  says: a referrer is owed 0.46 ETH
  for:
  - whose
- id: aff3
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x9d332d75cdaaf71a34781ad347036236fd490866'
  is: 800000000000000000
  says: a referrer is owed 0.8 ETH
  for:
  - whose
- id: aff4
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xa4f95d10869c9e848bf0011b99e463d670aa3eb8'
  is: 180000000000000000
  says: a referrer is owed 0.18 ETH
  for:
  - whose
- id: aff5
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xa64c3a1949d743fd08092489d880f3b9cfb76c1c'
  is: 100000000000000000
  says: a referrer is owed 0.1 ETH
  for:
  - whose
- id: aff6
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xa6b0ada74ada37f4151e548c79099816af065636'
  is: 40000000000000000
  says: a referrer is owed 0.04 ETH
  for:
  - whose
- id: aff7
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xf703dfe714ce2f071f48b72a6fcf066a2b721a00'
  is: 420000000000000000
  says: a referrer is owed 0.42 ETH
  for:
  - whose
- id: wd
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  line: 376
  has: wad = _affiliateBalance[msg.sender][tokenAddress];
  says: a referrer withdraws its own balance by its own call, with no signature
  for:
  - action
  - justification
  - what
- id: ownerwd
  source: '0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33'
  file: contracts/ArchetypeLogic.sol
  line: 366
  has: if (msg.sender == owner || msg.sender == config.ownerAltPayout || msg.sender == PLATFORM) {
  says: the owner and the platform withdraw their shares by their own call
  for:
  - what
- id: ownercode
  code: '0xf6bd4768e672a7c98c3f76860d355e9bca566bee'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: referral-logs
  logs: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  topic: '0x8abfbe92bb62ff992ef6347c68d007f25a6e5aea2ad2f05e89f3486947cc0b20'
  from: 17460000
  to: 17461999
  count: 235
  says: 235 Referral events in June 2023, all in blocks 17,460,578-17,460,584
  for:
  - what
- id: options-today
  call: '0x13b58991ded462090229427ecbbb7e7f99571a6d'
  fn: options()(bool,bool,bool,bool,bool,bool,bool,bool)
  args: []
  is:
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  at: 26538999
  says: no option is locked today, maxSupplyLocked included
  for:
  - what
- id: lib-referral
  bytecode: '0x70e69720a86847eb50da040fadc88c34eece442f'
  has: 8abfbe92bb62ff992ef6347c68d007f25a6e5aea2ad2f05e89f3486947cc0b20
  says: the library emits ArchetypeLogic's Referral event
  for:
  - what
- id: "who-sends"
  source: "0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33"
  file: "contracts/Archetype.sol"
  line: 105
  has: "mintTo(auth, quantity, msg.sender, affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-13b58991, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 (dormancy): it does not say since when it is sold out. Fix: ''This NFT clone sold out
    in June 2023 (3,000 of 3,000; last referral mint found at block 17,460,584); its owner can raise the cap and
    reopen minting.''; action: ''None in the contract: ...'' does not start with a verb and speaks to minters and
    referrers. Fix: ''Keep the affiliate signer 0x1f28…9383 without real code (an EIP-7702 delegation still recovers);
    nobody can replace it.''; justification: it does not give the reason for INFORM (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archetype v0.5.1 clone Kawamii Teens (346 addresses; richest): referral mints need the fixed
    affiliate signer 0x1f28...9383 (plain ECDSA; no setter, no upgrade). Sold out in June 2023 (last referral mint
    found at 17,460,584); the owner (no code) can raise the unlocked cap and reopen. 2.17 ETH owed to seven referrers,
    withdrawn without signatures (users). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected to dormancy dating,
    action, justification and the upgradeable fact; the reader applied the fixes with the refuter''s checks and
    resubmitted ACCEPTED.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; referral mint needs the signer, referrers' 2.17 ETH is withdrawn by their own call, so no funds sit behind the signature; unfixed third-party holds (buyer sends, signer is another key)."
  claims: "faca784ff2c8f735b2f7b045fd56d76c533288328645aabab51ea5db454c1d7b"
related: []
---

## What happens

A mint that names a referrer needs an ECDSA signature from an affiliate signer fixed at deployment. If that signer takes real code, those mints revert and buyers can't make it vouch; plain mints need no signature. The drop is sold out, and its owner can raise the cap.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x47957cf51808f0b0f5c5b953a2a2b6b2b228ca33#code) recovers the signer with ECDSA and reverts unless it equals the affiliate signer set at initialization.
- This address is an [EIP-1167](https://etherscan.io/address/0x13b58991ded462090229427ecbbb7e7f99571a6d#code) clone of 0x4795…ca33, already initialized, with no upgrade path and no setter for the signer.

## Reviewer notes

### Mechanism

0x13b5…1a6d is an EIP-1167 clone (no admin or ERC-1967 slot) of Archetype v0.5.1 at 0x4795…ca33, which calls the ArchetypeLogic library. mint, mintTo and batchMintTo call validateMint; for a non-zero affiliate (ArchetypeLogic.sol line 189) it calls validateAffiliate (line 193), which recovers the signer of the eth-signed hash of the affiliate address with solady ECDSA.recover (all remaining gas) and reverts InvalidSignature unless it equals config.affiliateSigner (lines 416-419). config is written whole only by initialize (Archetype.sol line 86); the clone's initializable slot is 1, and no function writes affiliateSigner afterwards. config() reads affiliateSigner 0x1f28…9383 (no code), affiliateFee 4000 bps, maxSupply 3,000; totalSupply is 3,000 (also at block 26,538,000), so every mint reverts MaxSupplyExceeded (line 231). setMaxSupply (Archetype.sol lines 315-328) lets the owner 0xf6bd…6bee (no code, nonce 1830) raise the cap while maxSupplyLocked is false, which it is; public invite key 0 (0.05 ETH, end 4294967295) would then sell again. The contract holds 2.17 ETH; ownerBalance is 0 for owner and platform and no super affiliate is set; seven referrers are owed 0.17, 0.46, 0.8, 0.18, 0.1, 0.04 and 0.42 ETH (affiliateBalance), which they withdraw by their own call to withdrawTokens with no signature (ArchetypeLogic.sol lines 366-390). Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 346 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: validateAffiliate has none (ArchetypeLogic.sol lines 408-421); solady ECDSA.recover yields the zero address when the precompile returns nothing, and initialize refuses a zero affiliate signer.
- Ruled out: a way to replace the signer: affiliateSigner is written only by initialize, which already ran on this clone; the clone has no upgrade mechanism.
- Ruled out: a path closed for good: minting is sold out, but the max supply is not locked and the owner, an account without code with nonce 1830, can raise it.
- Ruled out: a fixed gas amount: solady ECDSA.recover passes gas() to the precompile.
- Ruled out: locked funds: the 2.17 ETH is owed to seven referrers, who withdraw by their own call with no signature.
- Ruled out: an unused address: it holds 2.17 ETH owed to others and its 3,000 tokens are held by others; it is the richest of the 346 addresses running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
