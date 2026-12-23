---
id: archetype-ac12d449-fixed-signer
format: 2
title: Snip ReBASE referral mints stop if its fixed affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed affiliate signer's account takes real code; nothing replaces it and referral
  mints revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x7dc6ea610c7323f556489b692c9937172ab3e119#code
  proxy_of: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  copies: 1
  upgradeable: 'no'
  admin: '0x6f94c46de2c5631d4a354bf00ae0d3b482feaca4'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account free of real code (an EIP-7702 delegation still recovers); no function
  or upgrade can replace it.
evidence_level: source
checks:
- id: clone-code
  code: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  is: contract
  bytes: 45
  says: the address is a 45-byte contract
  for:
  - notes
- id: clone-target
  bytecode: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  has: 363d3d373d3d3d363d737dc6ea610c7323f556489b692c9937172ab3e1195af43d82803e903d91602b57fd5bf3
  says: the clone is an EIP-1167 proxy with implementation 0x7dc6ea61 fixed in its code
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: arch
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 2
  has: // Archetype v0.6.0
  says: the verified source is Archetype v0.6.0
  for:
  - what
- id: gate
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  line: 203
  has: if (affiliate != address(0)) {
  says: the affiliate signature is checked only when an affiliate is named
  for:
  - justification
  - what
  - whose
- id: callaff
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  line: 207
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a mint naming an affiliate checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  line: 448
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 450
  - 451
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: a mint reverts unless the recovered signer is the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: empty
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 57
  - 60
  has: if iszero(returndatasize()) { mstore(0x00, 0x8baa579f)
  says: the recovery reverts InvalidSignature when the precompile returns no data
  for:
  - justification
  - what
- id: forwards
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: solady/src/utils/ECDSA.sol
  line: 48
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all gas to ecrecover
  for:
  - what
- id: init
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 104
  has: config = config_;
  says: initialize writes the whole configuration, the affiliate signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 77
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initslot
  storage: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: 1
  says: the clone's initializable flag is set, so initialize cannot run again
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfg
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: config()(string,address,address,address,uint32,uint32,uint16,uint16,uint16,(uint16,(uint16,uint16)[]))
  is:
  - https://snippool.infura-ipfs.io/ipfs/QmNxfRoEeNVdaxEhXcXX2cPpurE9nKEiXSUtmef2mpQhS1/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 100000
  - 100
  - 0
  - 500
  - 0
  - - 0
    - []
  says: 'config: affiliate signer 0x1f28...9383, fee 0, discount 0, max supply 100,000'
  for:
  - evidence-3
  - what
- id: signer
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
- id: nosetter
  selector: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  fn: setAffiliateSigner(address)
  absent: true
  says: the implementation has no setAffiliateSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noupgrade
  selector: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: owner()(address)
  is: '0x6f94c46de2c5631d4a354bf00ae0d3b482feaca4'
  says: the owner is 0x6F94...eaca4
  for:
  - notes
- id: ownernonce
  nonce: '0x6f94c46de2c5631d4a354bf00ae0d3b482feaca4'
  is: 79
  says: the owner has sent transactions
  for:
  - notes
- id: options
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: options()(bool,bool,bool,bool,bool,bool,bool)
  is:
  - false
  - false
  - false
  - false
  - false
  - false
  - false
  says: no option is locked at the block
  for:
  - notes
- id: supply
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: totalSupply()(uint256)
  is: 13812
  says: 13,812 tokens are minted at the block
  for:
  - evidence-3
- id: name
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: name()(string)
  is: Snip ReBASE Collection
  says: the collection's name is Snip ReBASE Collection
  for:
  - what
- id: invite0
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  - 0
  - 1695402000
  - 4294967295
  - 7
  - 10000
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: 'public invite key 0: price 0, limit 7, cap 10,000, no end'
  for:
  - evidence-3
  - what
- id: list0
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: listSupply(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 10000
  says: 10,000 mints were made under invite key 0, its cap
  for:
  - evidence-3
  - what
- id: mint-sig
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  lines:
  - 117
  - 124
  has: mintTo(auth, quantity, _msgSender(), affiliate, signature);
  says: the minter supplies the affiliate and signature in the mint call
  for:
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouches
  for:
  - action
  - justification
  - what
- id: wd
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 395
  - 407
  has: wad = _affiliateBalance[msgSender][tokenAddress];
  says: a referrer withdraws its own balance by its own call, with no signature
  for:
  - whose
- id: updatebal
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 356
  - 361
  has: affiliateWad = (value * config.affiliateFee) / 10000;
  says: the affiliate fee is credited to the affiliate named in the mint
  for:
  - whose
- id: setfee
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 383
  has: config.affiliateFee = affiliateFee;
  says: the owner can set the affiliate fee
  for:
  - notes
- id: setdisc
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 417
  has: config.discounts = discounts;
  says: the owner can set the referral discount
  for:
  - notes
- id: setinvite
  source: '0x7dc6ea610c7323f556489b692c9937172ab3e119'
  file: contracts/Archetype.sol
  line: 450
  has: function setInvite(bytes32 _key, bytes32 _cid, Invite calldata _invite) external _onlyOwner {
  says: the owner can set a new invite
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac12d449223f86ea912d086e092bccd6197a12b6'
  is: 0
  says: the clone holds 0 ETH at the block
  for:
  - notes
  - whose
- id: ownerbal
  call: '0xac12d449223f86ea912d086e092bccd6197a12b6'
  fn: ownerBalance()((uint128,uint128))
  is:
  - 0
  - 0
  says: the owner's and platform's balances are 0 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac12d449, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Archetype clone Snip ReBASE (45-byte minimal proxy to 0x7dc6ea61, initialized): mints naming an affiliate
    need a signature from the affiliate signer set only at initialize (slot 0 = 1, no setter, no upgrade). PQ-17
    fixed-signer, INFORMATIONAL, liveness, unfixed: third-party, whose users: the minter submits the signature and
    cannot make the signer vouch. The affiliate fee and discount are 0 and the first public list is full; the owner
    can set new invites, fees and discounts. Refuter agreed with no objection (noted a second public list at key
    255 is open with 419 minted, so the signed path is live); no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: referral mints need the fixed affiliate signer's ECDSA signature, set only at initialization in a fixed clone; the minter submits it and cannot make the signer vouch."
  claims: "505e9f975ce052dbe77b549feae06df410fb44ab03df26cca71bc9f27cf3434f"
- who: "siriusthemaster:grok-20261223-4616, Grok"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,438,999: Archetype clone uses fixed ECDSA affiliateSigner, holds 0 ETH with affiliate fee 0, and mint proceeds credit owner and platform, so value.whose is operator."
  claims: "13a6212232d8c263381eb4fc5dff856c8b42747566da3469fae82cfcb67c90bf"
related: []
---

## What happens

Snip ReBASE is an Archetype NFT collection. A mint naming an affiliate needs one fixed key's signature. If that key's account takes real code, referral mints revert; the minter cannot make it vouch, and warming does not help. The affiliate fee and discount are 0; the first public list is full.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x7dc6ea610c7323f556489b692c9937172ab3e119#code) recovers the signer with ECDSA and reverts unless it is the stored affiliate signer.
- [The clone](https://etherscan.io/address/0xac12d449223f86ea912d086e092bccd6197a12b6#code) delegates to fixed code; its one-time setup writes the signer, and nothing replaces it.
- [This address](https://etherscan.io/address/0xac12d449223f86ea912d086e092bccd6197a12b6#code) at the block: 13,812 tokens minted, the first public list full, the affiliate fee and discount 0.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Archetype implementation 0x7dc6ea61 (verified source), so its code cannot change. mint, mintTo and batchMintTo call ArchetypeLogic.validateMint; when affiliate != address(0) (ArchetypeLogic.sol line 203) it calls validateAffiliate(affiliate, signature, config.affiliateSigner) (line 207). validateAffiliate (lines 440-453) recovers the signer of the eth-signed hash of the affiliate address with solady ECDSA.recover (line 448) and reverts InvalidSignature unless it equals config.affiliateSigner (lines 450-452). ECDSA.recover forwards all gas to ecrecover (ECDSA.sol line 48) and reverts InvalidSignature when the precompile returns nothing (lines 57-60). config is written whole only by initialize (Archetype.sol line 104), guarded by initializerERC721A (line 77); the clone's initializable slot is 1; no setter writes affiliateSigner and the implementation has no upgrade function. State at the block: config.affiliateSigner 0x1f285dD5...9383 (no code, nonce 1); affiliateFee 0 and affiliateDiscount 0, both unlocked; owner 0x6F94...eaca4 (nonce 79) can set invites, fees and discounts; totalSupply 13,812; public invite key 0 full (listSupply 10,000); ownerBalance (0,0). The minter sends the mint and supplies the signature; the signer is a separate account and cannot be made to vouch, warm or cold; unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: validateAffiliate only recovers with ECDSA and compares the address.
- Ruled out: a way to replace the signer: config.affiliateSigner is set only by initialize (slot 1 set); no setter, upgrade, or mutable clone target.
- Ruled out: a fixed gas amount: ECDSA.recover passes gas() to ecrecover; the failure is the empty return, not gas.
- Ruled out: the address is not in use: 13,812 tokens are minted, the owner and config are set; implementation 0x7dc6ea61 is not the card's address.
- Ruled out: the path closed for good: public invite key 0 is full, but the owner (nonce 79) can set a new invite and the fee and discount are unlocked.
- Ruled out: a direct call for the same act: a mint naming no affiliate needs no signature but credits no referrer; the fee and discount are 0 at the block and both unlocked.
- Ruled out: rechecked later: validateAffiliate runs in the same call that uses the signature (PQ-15 does not apply); no replay in the dossier.
- Ruled out: amended text: the minter submits the signature and the signer is a separate account; only the signer's own code can vouch and the minter cannot make it do so; the key is fixed with no upgrade.
- Ruled out: copies: the dossier lists one address running this code; no other card names this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: set value.whose to operator (#4616).
