---
id: archetype-47c6ac05-fixed-signer
format: 2
title: AFFIRMATIONAL POSTERS referral mints stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x563fbc5181a6ca2970e94152c9969f19d0e37ad3#code
  proxy_of: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  copies: 621
  family: 95ca9b27856c62f78d3b5ebf3c50bc60
  upgradeable: 'no'
  admin: '0xd159ce0ce93c44ff71f1d6cd10e0d24ca1c3fdd2'
value:
  usd: 1830
  whose: mixed
  basis: held
activity:
  txs_90d: 21
impact: liveness
unfixed: third-party
action: Keep affiliate signer 0x1f28…9383 free of real code (an EIP-7702 delegation still recovers); nothing can
  replace it.
evidence_level: source
checks:
- id: clone
  bytecode: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  has: 363d3d373d3d3d363d73563fbc5181a6ca2970e94152c9969f19d0e37ad35af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone of 0x563f…7ad3 with no upgrade mechanism
  for:
  - evidence-2
  - justification
  - upgradeable
- id: gate
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  line: 196
  has: if (affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - action
  - justification
  - what
- id: callaff
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  line: 200
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - what
- id: recover
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  line: 431
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 433
  - 434
  has: "if (signer != affiliateSigner) {\n      revert InvalidSignature();"
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: init
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/Archetype.sol
  line: 88
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/Archetype.sol
  line: 63
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - evidence-2
- id: initslot
  storage: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's ERC721A initializable flag is set, so initialize cannot run again
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: config()(string,address,address,address,uint32,uint32,uint16,uint16,uint16)
  is:
  - ipfs://bafybeihxuliq2myjofuyyvf2dmfuhfeia7wnnsdyerwbs5ddqxs72d6w6u/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0xeba1db6e4a4a509051b577833fa82a82f0e74649'
  - '0x0000000000000000000000000000000000000000'
  - 4444
  - 100
  - 3000
  - 500
  - 500
  says: the affiliate signer is 0x1f28…9383 and the max supply 4,444
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account without code at the block
  for:
  - notes
- id: invite0
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 33300000000000000
  - 33300000000000000
  - 0
  - 1699210800
  - 4294967295
  - 30
  - 4294967295
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: the public invite key 0 sells at 0.0333 ETH from 2023 with no end
  for:
  - what
- id: supply
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: totalSupply()(uint256)
  is: 1570
  says: 1,570 tokens are minted
  for:
  - what
- id: obal
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: ownerBalance()(uint128,uint128)
  is:
  - 853290000000000000
  - 47400000000000000
  says: the owner's and platform's ETH shares are 0.85329 and 0.0474 ETH
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  is: 1014367500000000000
  says: the contract holds 1.0143675 ETH
  for:
  - whose
- id: aff1
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x27524bff4423404f4b516367bd6a67c71876aa7d'
  is: 9990000000000000
  says: a referrer is owed 0.00999 ETH
  for:
  - whose
- id: aff2
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x5174443d0c00d3a7fa15d20619dde39acb50336d'
  is: 30000000000000000
  says: a referrer is owed 0.03 ETH
  for:
  - whose
- id: aff3
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xbcfea7c894cbd0cf5fe654559268f2eb28c7c659'
  is: 18000000000000000
  says: a referrer is owed 0.018 ETH
  for:
  - whose
- id: aff4
  call: '0x47c6ac05cf695748e02a7a2685a0b3801dceb57a'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xf4ddec2ef8921fbbac90c317b92f58ad18c301f0'
  is: 55687500000000000
  says: a referrer is owed 0.0556875 ETH
  for:
  - whose
- id: wd
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  line: 388
  has: wad = _affiliateBalance[msgSender][tokenAddress];
  says: a referrer withdraws its own balance by its own call, with no signature
  for:
  - action
  - justification
  - what
- id: ownerwd
  source: '0x563fbc5181a6ca2970e94152c9969f19d0e37ad3'
  file: contracts/ArchetypeLogic.sol
  line: 378
  has: if (msgSender == owner || msgSender == config.ownerAltPayout || msgSender == PLATFORM) {
  says: the owner and the platform withdraw their shares by their own call
  for:
  - what
- id: "who-sends"
  source: "0x563fbc5181a6ca2970e94152c9969f19d0e37ad3"
  file: "contracts/Archetype.sol"
  line: 107
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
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
- who: r-47c6ac05, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: nobody can replace the signer, so the one party that can act first is the affiliate signer''s
    holder. The card should say: ''Keep affiliate signer 0x1f28…9383 free of real code (an EIP-7702 delegation still
    recovers); nothing in the contract can replace it.'' Referrers'' withdrawals need nothing before a migration;
    justification: give the INFORMATIONAL reason, e.g. ''Breaks only if the affiliate signer moves its own account
    to code; nothing can replace it, but plain mints stay open.''; facts:  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archetype v0.6.0 clone AFFIRMATIONAL POSTERS (621 addresses; richest): referral mints need the
    affiliate signer 0x1f28...9383, written once at initialization, checked by plain ECDSA; no setter, no upgrade.
    Public mint open (1,570 of 4,444); plain mints and all withdrawals need no signature. 1.0144 ETH: owner, platform
    and four referrers (mixed). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected to the action, the justification
    and the upgradeable fact; the reader applied the fixes (action addressed to the signer''s holder) and resubmitted
    ACCEPTED.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the referral mint stops (public mint needs no signature); referrers and owner withdraw by their own calls; key fixed, no setter, so third-party."
  claims: "7f2a1def1a0c239e8a14e3202bf3d305a46fde28e59e129cf30bd0b0008daf70"
related: []
---

## What happens

This NFT clone accepts a mint naming a referrer only if its affiliate signer, fixed at deployment, signed for the referrer with ECDSA. If that signer's account takes real code, referral mints revert and buyers can't make it vouch. Its public mint is open and needs no signature.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x563fbc5181a6ca2970e94152c9969f19d0e37ad3#code) recovers the signer with ECDSA and reverts unless it equals the affiliate signer set at initialization.
- This address is an [EIP-1167](https://etherscan.io/address/0x47c6ac05cf695748e02a7a2685a0b3801dceb57a#code) clone of 0x563f…7ad3, already initialized, with no upgrade path and no setter for the signer.

## Reviewer notes

### Mechanism

0x47c6…b57a is an EIP-1167 minimal proxy (no admin or ERC-1967 slot) delegatecalling Archetype v0.6.0 at 0x563f…7ad3, which calls the ArchetypeLogic library. mint, mintTo and batchMintTo call validateMint; when the affiliate argument is non-zero (ArchetypeLogic.sol line 196) it calls validateAffiliate(affiliate, signature, config.affiliateSigner) (line 200), which recovers the signer of the eth-signed hash of the affiliate address with solady ECDSA.recover (all remaining gas) and reverts InvalidSignature unless it equals config.affiliateSigner (lines 431-434). config is written whole only by initialize (Archetype.sol line 88), guarded by initializerERC721A; the clone's initializable slot is 1. No other function writes affiliateSigner (setters exist for baseUri, maxSupply, affiliateFee, discounts, ownerAltPayout, maxBatchSize, superAffiliatePayout and royalty, not the signer). config() reads affiliateSigner 0x1f28…9383, an account without code (nonce 1), affiliateFee 3000 bps. Invite key 0 (public, keys up to 0xff need no proof) has price 0.0333 ETH, start 1699210800, end 4294967295, limit 30: the public mint is open, totalSupply 1,570 of maxSupply 4,444. The contract holds 1.0143675 ETH: owner share 0.85329, platform share 0.0474, and 0.1136775 owed to four referrers (affiliateBalance of 0x2752…aa7d, 0x5174…336d, 0xbcfe…c659, 0xf4dd…01f0). All three withdraw with withdrawTokens, which needs no signature (ArchetypeLogic.sol lines 378-390). Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 621 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: validateAffiliate has none (ArchetypeLogic.sol lines 423-436); solady ECDSA.recover yields the zero address when the precompile returns nothing, and initialize refuses a zero affiliate signer.
- Ruled out: a way to replace the signer: affiliateSigner is written only by initialize, which already ran on this clone; the clone has no upgrade mechanism.
- Ruled out: a fixed gas amount: solady ECDSA.recover passes gas() to the precompile.
- Ruled out: locked funds: owner, platform and referrers withdraw their shares by their own call with no signature; plain mints need no signature.
- Ruled out: an unused address: the public mint is open, 1,570 tokens are minted and it holds 1.0143675 ETH; it is the richest of the 621 addresses running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
