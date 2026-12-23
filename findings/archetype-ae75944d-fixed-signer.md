---
id: archetype-ae75944d-fixed-signer
format: 2
title: 'REMISANS: Inferno referral mints stop if the affiliate signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if the fixed affiliate signer's account takes real code; referral mints then revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0xe513f5abf2d75d44eda48d6e661571082175cce8#code
  proxy_of: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  copies: 1
  admin: '0x9b5ff4d39732ac90f71d562f9ae8469198644a65'
value:
  usd: 156
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account off real code, or redeploy the collection with a new signer before that
  account takes real code.
evidence_level: source
checks:
- id: mint-takes-sig
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/Archetype.sol
  lines:
  - 106
  - 113
  has: mintTo(auth, quantity, msg.sender, 0, affiliate, signature);
  says: the minter supplies the affiliate and the signature in the mint call
  for:
  - what
- id: mint-affiliate
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 189
  - 196
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a mint that names an affiliate checks the signature against the configured affiliate signer
  for:
  - evidence-1
  - what
- id: signer-field
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  line: 69
  has: address affiliateSigner;
  says: the affiliate signer is a field of the stored config
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  line: 394
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA over the affiliate address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 396
  - 398
  has: if (signer != affiliateSigner) {
  says: a recovered signer other than the configured affiliate signer reverts the mint
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 33
  - 36
  has: result := mload(sub(0x60, returndatasize()))
  says: recover yields zero when ecrecover returns no data
  for:
  - justification
  - what
- id: init-config
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/Archetype.sol
  line: 90
  has: config = config_;
  says: initialization stores the whole config, including the affiliate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-nonzero
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/Archetype.sol
  line: 76
  has: config_.affiliateSigner == address(0) ||
  says: initialization rejects a zero affiliate signer
  for:
  - notes
- id: init-once
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 83
  - 89
  has: 'Initializable: contract is already initialized'
  says: the initializer modifier rejects a second initialization
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  slot: '0x0'
  is: 1
  says: the clone's initialization slot is set, so initialize cannot run again
  for:
  - evidence-2
  - what
- id: clone-code
  code: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  is: contract
  bytes: 45
  says: the row address is a 45-byte minimal proxy contract
  for:
  - evidence-2
  - what
- id: clone-target
  bytecode: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  has: 73e513f5abf2d75d44eda48d6e661571082175cce8
  says: the proxy hard-codes implementation 0xe513f5abf2d75d44eda48d6e661571082175cce8, with no upgrade path
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  slot: '0x102'
  is: '0x0000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  says: the clone's config holds 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 as the affiliate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account with no code at the block
  for:
  - justification
  - what
- id: no-set-signer
  selector: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  fn: setAffiliateSigner(address)
  absent: true
  says: the implementation has no setAffiliateSigner function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 signature check selector
  for:
  - what
- id: name
  call: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  fn: name()(string)
  is: 'REMISANS: Inferno'
  says: 'the collection''s on-chain name is REMISANS: Inferno'
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  fn: totalSupply()(uint256)
  is: 3493
  says: the collection has minted 3,493 tokens
  for:
  - evidence-3
- id: owner
  call: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  fn: owner()(address)
  is: '0x9b5ff4d39732ac90f71d562f9ae8469198644a65'
  says: the collection's owner at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x9b5ff4d39732ac90f71d562f9ae8469198644a65'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - evidence-3
- id: set-invite
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/Archetype.sol
  lines:
  - 482
  - 486
  has: function setInvite(
  says: the owner can set a mint list with setInvite
  for:
  - evidence-3
- id: owner-balance
  call: '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  fn: ownerBalance()((uint128,uint128))
  is:
  - 138333986100000000000
  - 3330000000000000
  says: the owner's recorded balance alone exceeds the ETH the contract holds
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36'
  is: 86716100000000000
  says: the contract holds 0.0867161 ETH
  for:
  - whose
- id: split
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 319
  - 325
  has: uint128 ownerWad = value - affiliateWad - platformWad - superAffiliateWad;
  says: mint payments accrue to owner and platform balances
  for:
  - whose
- id: payout
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 344
  - 352
  has: if (msg.sender == owner || msg.sender == config.ownerAltPayout || msg.sender == PLATFORM)
  says: the owner and the platform withdraw the sale proceeds in their balances
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches
  for:
  - what
- id: validate-fn
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 386
  - 399
  has: function validateAffiliate(
  says: validateAffiliate hashes the affiliate, recovers with ECDSA and compares, never calling the signer
  for:
  - evidence-1
  - justification
  - what
- id: affiliate-fee
  source: '0xe513f5abf2d75d44eda48d6e661571082175cce8'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 306
  - 311
  has: _affiliateBalance[affiliate][tokenAddress] += affiliateWad;
  says: a mint that names an affiliate credits that affiliate a share of the payment
  for:
  - evidence-1
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae75944d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Archetype clone (45-byte minimal proxy to 0xe513f5ab, initialized): mints take an affiliate and a
    signature from the affiliate signer stored in config slot 258, written only by initialize (slot 0 = 1, no setter,
    no upgrade). PQ-17 INFORMATIONAL, impact liveness, unfixed: third-party, whose operator (the contract''s 156
    USD is the owner''s; ownerBalance 138.33 ETH exceeds the 0.0867 ETH held plus the owner/platform withdrawal):
    minters and affiliates submit the signature and cannot make the signer vouch; if its account takes real code,
    mints naming an affiliate revert. Invite keys cannot be enumerated without logs, so the card does not claim
    a mint is open at the block. Refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: referral mints need the fixed affiliate signer's ECDSA signature, set only at initialization; minters and affiliates cannot make it vouch, so third-party applies."
  claims: "11140fe2cc8f8969bf77aeea25a25ed54a4071bb1eabcaba494e0051c000d13a"
related: []
---

## What happens

This collection's mints take an affiliate and a signature from its signer. The signer is set at initialization, with no setter or upgrade. If its account takes real code, mints naming an affiliate revert and affiliates lose fees; minters cannot make it vouch. EIP-7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0xe513f5abf2d75d44eda48d6e661571082175cce8#code) recovers an affiliate's signer with ECDSA and requires the configured affiliate signer.
- The signer is written once at initialization; no function replaces it, and the [clone's bytecode](https://etherscan.io/address/0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36#code) fixes its implementation.
- The [collection](https://etherscan.io/address/0xae75944d73cef4e0078ab0e1908d7aaa5f5fea36) has minted 3,493 tokens, and its owner can set mint lists at any time.

## Reviewer notes

### Mechanism

mint, mintToken, mintTokens, mintTo and batchMintTo (Archetype.sol) take an affiliate and a signature and call ArchetypeLogic.validateMint. When the affiliate is nonzero and is not PLATFORM, the owner or msg.sender, validateMint calls validateAffiliate(affiliate, signature, config.affiliateSigner) (ArchetypeLogic.sol 189-196). validateAffiliate hashes the affiliate, recovers the signer with solady ECDSA.recover (394) and reverts InvalidSignature unless it equals config.affiliateSigner (396-398). affiliateSigner is a Config field (69) written only by initialize (Archetype.sol 90; nonzero check at 76). The clone is initialized (slot 0 = 1), no function in Archetype.sol writes config.affiliateSigner, and the 45-byte EIP-1167 clone hard-codes implementation 0xe513f5abf2d75d44eda48d6e661571082175cce8, so there is no upgrade. At block 26,438,999 config.affiliateSigner is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (slot 258), an account with empty code. Under EIP-8151, ecrecover returns empty output for an account with real code; solady recover yields address(0) (ECDSA.sol 33-36), which cannot equal the nonzero signer, so validateAffiliate reverts. The minter supplies the signature and sends the mint (Archetype.sol 106-113); validateAffiliate never calls the signer, so the signer's account cannot vouch. An EIP-7702 delegation indicator still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no 0x1626ba7e selector in the implementation, and validateAffiliate calls only ECDSA.recover; a signer with real code is not asked through ERC-1271.
- Ruled out: No replacement function: no function in Archetype.sol writes config.affiliateSigner (the setters write baseUri, affiliateFee, discounts, ownerAltPayout, maxBatchSize, superAffiliatePayout and defaultRoyalty); initialize is spent (slot 0 = 1) and the clone hard-codes its implementation.
- Ruled out: An empty recovery passing: initialize rejects a zero affiliate signer (line 76) and the stored signer is nonzero, so address(0) reverts rather than matching.
- Ruled out: Closed for good: the owner 0x9b5ff4d39732ac90f71d562f9ae8469198644a65 is an EOA with nonce 55 at the block and can set mint lists with setInvite or setDutchInvite (Archetype.sol 482-514); 3,493 tokens are minted.
- Ruled out: Dormancy: invites are keyed by bytes32 and cannot be enumerated without logs; no mint list was read, and the owner can open one.
- Ruled out: No fixed gas: the recovery forwards all remaining gas (ECDSA.sol 24-31); the dossier has no replay and no transaction of this contract.
- Ruled out: Other copies: none in the dossier (copies 1); the implementation is not the row address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
