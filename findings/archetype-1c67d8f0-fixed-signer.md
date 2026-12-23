---
id: archetype-1c67d8f0-fixed-signer
format: 2
title: Affiliate mints stop if the fixed affiliate signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key''s account takes real code, affiliates lose their fee; they cannot make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  name: Archetype
  label: 'FU STUDIO MEMBERSHIP: FU Token'
  code: verified
  code_url: https://etherscan.io/address/0xea724d3b05cf59d3c8924b091fe6ed97568a685a#code
  proxy_of: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  copies: 8
  family: f6f2e13cb97b3b9a718c36be52124de4
  upgradeable: 'no'
  admin: '0xebf9facd420fca0592d365381824c59b2b6a92fb'
value:
  usd: 2640
  whose: users
  basis: held
activity:
  txs_90d: 94
impact: liveness
unfixed: third-party
action: 'Keep the affiliate signer''s account free of real code (a delegation is fine): no function here can replace
  that key.'
evidence_level: source
checks:
- id: recover
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  line: 614
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 616
  - 618
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: the recovered address must equal the stored affiliate signer, else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: path
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 199
  - 204
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a mint that names an affiliate checks the affiliate signer's signature
  for:
  - what
- id: fee
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 253
  - 255
  has: affiliateBalance[affiliate] += affiliateWad;
  says: the named affiliate is credited a fee
  for:
  - justification
  - notes
  - what
- id: init
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  line: 163
  has: config = config_;
  says: the whole config, with the affiliate signer, is written in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  fn: config()(string,string,address,address,address,uint32,uint32,uint16,uint16,uint16)
  is:
  - ipfs://bafybeietxhl52hwunpiswhlibxkyg2qkhilyx5rx4ozwi4b2u7lrcu65pi/
  - ipfs://QmbYgM9y1ee16QMekEcSXhfvt6bQjie8PhZiQxFHDYSSUK/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 6000
  - 6000
  - 700
  - 500
  - 544
  says: the stored affiliate signer is 0x1f285dd5...; maxSupply is 6,000
  for:
  - action
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code today
  for:
  - action
- id: supply
  call: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  fn: totalSupply()(uint256)
  is: 6000
  says: 6,000 tokens are in circulation, the whole cap
  for:
  - what
- id: maxsrc
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 439
  - 452
  has: config.maxSupply = maxSupply;
  says: the owner's setMaxSupply changes the cap while it is unlocked
  for:
  - evidence-2
  - what
- id: unlocked
  call: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  fn: maxSupplyUnlocked()(bool)
  is: true
  says: the cap is not locked
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  fn: owner()(address)
  is: '0xebf9facd420fca0592d365381824c59b2b6a92fb'
  says: the owner is 0xebf9facd...
  for:
  - what
- id: ownernonce
  nonce: '0xebf9facd420fca0592d365381824c59b2b6a92fb'
  min: 362
  says: the owner is a live account that has sent transactions
  for:
  - what
- id: invite
  call: '0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267'
  fn: invites(bytes32)(uint128,uint64,uint64)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 50000000000000000
  - 1667606400
  - 6000
  says: 'the open invite list is set: 0.05 ETH, limit 6,000'
  for:
  - notes
- id: "who-sends"
  source: "0xea724d3b05cf59d3c8924b091fe6ed97568a685a"
  file: "contracts/Archetype.sol"
  lines: [177, 183]
  has: "mintTo(auth, quantity, msg.sender, affiliate, signature);"
  says: "mint is external: the buyer sends it with the affiliate signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  call: "0x1c67d8f07d7ef2d637e61ed3fbc3fa9aaf7a6267"
  data: "0xbedcf003"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "nothing held is owed to the owner or the platform"
  for:
  - whose
- id: "money-affiliates"
  source: "0xea724d3b05cf59d3c8924b091fe6ed97568a685a"
  file: "contracts/Archetype.sol"
  line: 356
  has: "wad = affiliateBalance[msg.sender];"
  says: "the only other balance the contract pays is what each affiliate earned"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c67d8f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Archetype clone (verified implementation): affiliate mints need a signature from a stored affiliate
    signer written only by initialize, with no setter, so the issue is fixed-signer: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. All 6,000 tokens are minted but the live owner can raise the unlocked cap,
    so dormant. Mints without an affiliate keep working. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers and compares with config.affiliateSigner (Archetype.sol:614-616); config is written whole only in initialize (:163); totalSupply 6000 = maxSupply, unlocked"
  claims: "e11522f8175b7efc3dac7c96829e4aaf403af2aec3cdd9157140256dcd1515c7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the referral mint; affiliateSigner is written only in initialize; they cannot make the key vouch"
  claims: "c16162964c3d6f06247c997bc2acda1648f4a700858b0c7e0eb40883583380c4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the referral mint; affiliateSigner is written only in initialize; they cannot make the key vouch"
  claims: "99426309faf99e474aecf0f3ffd8929effb304570375b29525fb2722ac51e0c5"
related: []
---

## What happens

Mints that name an affiliate need the affiliate signer key's signature; the affiliate earns a fee. If that key's account takes real code, those mints revert: affiliates lose the fee and cannot make it vouch. No function replaces the key. All 6,000 tokens are minted; the owner can raise the cap.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xea724d3b05cf59d3c8924b091fe6ed97568a685a#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [initialize](https://etherscan.io/address/0xea724d3b05cf59d3c8924b091fe6ed97568a685a#code) stores the signer once with the settings; setMaxSupply lets the owner raise the cap.

## Reviewer notes

### Mechanism

mintTo (Archetype.sol lines 186-272) calls validateAffiliate only when an affiliate is named (lines 199-204), passing config.affiliateSigner. validateAffiliate (lines 606-619) hashes the affiliate address as an eth-signed message, recovers it with Solady ECDSA.recover (line 614), and reverts with InvalidSignature unless it equals affiliateSigner (line 616). config, including affiliateSigner, is written whole only in initialize (line 163, guarded by initializerERC721A); the owner setters write other fields of config, and no function writes affiliateSigner. The address is a clone (no upgrade path). At the block config().affiliateSigner is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account with no code; the open invite list (key zero) has limit 6,000 and started in November 2022. totalSupply is 6,000, equal to maxSupply, so every mint reverts with MaxSupplyExceeded today; maxSupplyUnlocked is true and the owner 0xebf9facd420fca0592d365381824c59b2b6a92fb (an account with no code and 362 transactions) can raise the cap with setMaxSupply (lines 439-453), which reopens minting. A mint without an affiliate needs no signature and keeps working; what a migrated signer stops is the affiliate fee and the buyer's affiliate discount. Amended text: affiliates and their buyers send the key's signature and lose the referral mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateAffiliate (lines 606-619) has none, and Solady's recover only calls the precompile.
- Ruled out: a fixed gas amount: Solady's recover forwards gas() to the precompile, so nothing fails with nobody migrating.
- Ruled out: a setter for the signer: config is assigned whole only in initialize (line 163); setDiscounts, setAffiliateFee, setMaxSupply, setOwnerAltPayout, setBaseURI, setUnrevealedURI and setSuperAffiliatePayout each write one other field.
- Ruled out: the recovered address on record: the dossier's 445 recoveries up to block 18,586,418 all returned 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, the stored signer.
- Ruled out: whose the 1.463 ETH held is: ownerBalance() is (0, 0), so it is not the owner's or platform's tracked share; affiliate balances need logs to list, so whose stays not established.
- Ruled out: other copies: 8 addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
