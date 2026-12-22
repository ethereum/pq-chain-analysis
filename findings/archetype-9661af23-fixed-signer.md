---
id: archetype-9661af23-fixed-signer
format: 2
title: Pepemigos404 referral mints stop if its affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the affiliate signer moves its account to real code; no function or upgrade can replace
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af#code
  proxy_of: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  copies: 1
  upgradeable: 'no'
  admin: '0xaaef79412c5e22035b2b6a69203e9bbb6e753fc4'
value:
  usd: 35
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the affiliate signer 0x1f28…9383 without real code (an EIP-7702 delegation still recovers); no function
  or upgrade can replace it.
evidence_level: source
checks:
- id: clone-code
  code: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  is: contract
  bytes: 45
  says: the address is a 45-byte contract
  for:
  - notes
- id: clone-target
  bytecode: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  has: 363d3d373d3d3d363d730113b2a76d1fd70bbdd1f46d20b5a73b7db513af5af43d82803e903d91602b57fd5bf3
  says: the clone fixes implementation 0x0113b2a7 in its code with no upgrade function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: gate
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 201
  has: if (args.affiliate != address(0)) {
  says: the affiliate signature is checked only when a referrer is named
  for:
  - what
- id: callaff
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 207
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 376
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 378
  - 379
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: empty
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 33
  - 36
  has: mstore(0x60, 0)
  says: an empty ecrecover return reads as address zero, failing the comparison
  for:
  - what
- id: forwards
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: solady/src/utils/ECDSA.sol
  line: 25
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all gas to ecrecover
  for:
  - what
- id: init
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  line: 91
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - action
  - evidence-2
  - justification
- id: initonce
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  line: 62
  has: ) external initializer {
  says: initialize is guarded by the one-time initializer
  for:
  - action
  - evidence-2
  - justification
- id: initslot
  storage: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  slot: '0x0'
  is: 1
  says: the clone's initializable flag is set, so initialize cannot run again
  for:
  - action
  - evidence-2
  - justification
- id: cfg
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa9383000000000000000000000000aaef79412c5e22035b2b6a69203e9bbb6e753fc40000000000000000000000000000000000000000000000000000000000000d050000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000036697066733a2f2f516d527a655670355a486f7a367567364d43454e557533745777564167394368383745666e41634a704e436a42372f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: 'config: affiliate signer 0x1f28…9383, max supply 3,333, platform fee 10%, affiliate fee 0, no referral
    discount'
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account without code at the block
  for:
  - action
  - what
- id: signernonce
  nonce: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: 1
  says: the affiliate signer has sent a transaction
  for:
  - notes
- id: owner
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: owner()(address)
  is: '0xaaef79412c5e22035b2b6a69203e9bbb6e753fc4'
  says: the owner is 0xaaef…3fc4, a separate account from the affiliate signer
  for:
  - notes
- id: ownernonce
  nonce: '0xaaef79412c5e22035b2b6a69203e9bbb6e753fc4'
  is: 49
  says: the owner has sent transactions and can still set invites and fees
  for:
  - notes
- id: supply
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: numMinted()(uint256)
  is: 161
  says: 161 tokens are minted at the block
  for:
  - what
- id: invite0
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  - 0
  - 1720890873
  - 4294967295
  - 1
  - 300
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - false
  says: 'public invite key 0 is open: price 0, one per address, max 300, no end'
  for:
  - what
- id: listsupply
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: listSupply(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 47
  says: 47 mints were made under public invite key 0
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  is: 19200000000000000
  says: the clone holds 0.0192 ETH
  for:
  - whose
- id: ownerbal
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: ownerBalance()(uint128,uint128)
  is:
  - 0
  - 9600000000000000
  says: the platform's unwithdrawn fee is 0.0096 ETH; the owner's share is zero
  for:
  - whose
- id: devbal
  call: '0x9661af23316d6b2ff81b4e03ab17d58ea67240ec'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0xe9191e06eaa1b32997ffafb9a2abbab525518fa8'
  is: 9600000000000000
  says: the dev vault's unwithdrawn fee is 0.0096 ETH
  for:
  - whose
- id: mintcall
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  line: 222
  has: ArchetypeLogic.validateMint(i, config, auth, _minted, signature, args, cost);
  says: the minter's call passes the signature into validateMint
  for:
  - what
- id: sigarg
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  lines:
  - 188
  - 194
  has: bytes calldata signature
  says: mintTo takes the affiliate signature from the caller
  for:
  - what
- id: nosetter
  selector: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  fn: setAffiliateSigner(address)
  absent: true
  says: the implementation has no setAffiliateSigner function
  for:
  - action
  - justification
- id: noupgrade
  selector: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - justification
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9661af23, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: this EIP-1167 clone runs Archetype implementation 0x0113b2a7; config.affiliateSigner
    is written only by initialize (one-time) and no setter or upgrade replaces it. validateAffiliate recovers the
    signer with ECDSA and requires it to equal that signer; the minter sends the mint and supplies the signature,
    so the signer cannot vouch and the amended text does not cover it: PQ-17 INFORMATIONAL, unfixed third-party.
    Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the clone runs ArchetypeLogic.validateAffiliate, which recovers the signer with ECDSA and requires the configured affiliate signer; initialize is one-time and no setter or upgrade replaces it; the minter submits the signature and cannot make the signer vouch, so unfixed third-party fits; no other card covers this contract."
  claims: "68a9dcd6b76c50352e5993fba28277ef902a029492ce2c1411554695f8f466eb"
related: []
---

## What happens

Minted 161 of 3,333 tokens; the public invite is open. A referral mint needs the fixed affiliate signer's signature. If that account takes real code, referral mints revert: the minter submits the signature, cannot make it vouch, and warming it still returns nothing. Plain mints need none.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af#code) recovers the signer with ECDSA and reverts unless it is the configured affiliate signer.
- [The clone](https://etherscan.io/address/0x9661af23316d6b2ff81b4e03ab17d58ea67240ec#code) delegates to fixed code; the signer is written only once, by initialize.

## Reviewer notes

### Mechanism

EIP-1167 clone of Archetype implementation 0x0113b2a7 (verified source). mint, mintTo and batchMintTo call ArchetypeLogic.validateMint; when affiliate != address(0) it calls validateAffiliate (ArchetypeLogic.sol lines 201-208), which recovers the signer of keccak256(abi.encodePacked(affiliate)) with Solady ECDSA.recover (line 376) and reverts InvalidSignature unless it equals config.affiliateSigner (lines 378-379). ECDSA.recover forwards all gas to ecrecover and reads an empty return as address zero (ECDSA.sol lines 24-36). The clone's 45-byte code fixes implementation 0x0113b2a7; Archetype has no upgrade function. config.affiliateSigner is written only by initialize (Archetype.sol line 91), guarded by the one-time initializer (line 62; slot 0 = 1); no setter writes it afterwards. Affiliate signer 0x1f285dD5…9383 has no code and nonce 1; owner 0xAAef7941…3Fc4 (no code, nonce 49) is separate. At the block numMinted is 161 of 3,333; public invite key 0 is open (price 0, limit 1, max 300, no end); affiliateFee and affiliateDiscount are 0, both unlocked; the clone holds 0.0192 ETH = platform fee 0.0096 + DEVVAULT fee 0.0096. The minter sends the mint and supplies the signature; the signer is a different account and the minter cannot make it vouch, so under the amended EIP-8151 this is unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: validateAffiliate uses ECDSA only and compares the address (ArchetypeLogic.sol lines 368-381).
- Ruled out: Address in use: 161 tokens minted, invite open, holds 0.0192 ETH; implementation 0x0113b2a7 is not the card's address.
- Ruled out: Key state: config.affiliateSigner is 0x1f285dD5…9383, an account without code, nonce 1; the code compares that value.
- Ruled out: Setter and upgrade: clone target fixed in its EIP-1167 code; no upgrade function; no function writes config.affiliateSigner; initialize cannot run again (slot 0 = 1).
- Ruled out: Path closed: invite key 0 open (price 0, limit 1, max 300, no end; listSupply 47), 161 of 3,333 minted, owner nonce 49; setInvite, setAffiliateFee and setDiscounts are owner-only and unlocked.
- Ruled out: Direct path: a plain mint needs no signature but is a different act; affiliateFee and affiliateDiscount are 0 now, both unlocked.
- Ruled out: Rechecked later: same-call check (PQ-15 does not apply); no replay in the dossier.
- Ruled out: Gas: ECDSA.recover forwards all gas; no fixed gas amount in the code.
- Ruled out: Amended text: the minter submits the signature; the signer is a separate account and cannot be made to vouch; the key is fixed with no upgrade, so unfixed: third-party.
- Ruled out: Whose: platform fee 0.0096 ETH + dev vault fee 0.0096 ETH = the 0.0192 ETH held; operator's own; owner share zero.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
