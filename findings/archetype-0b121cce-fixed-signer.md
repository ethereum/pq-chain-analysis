---
id: archetype-0b121cce-fixed-signer
format: 2
title: Merikuri referral mints stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0xef9377d15234f97688788c9317f80c3f071615eb#code
  proxy_of: '0xef9377d15234f97688788c9317f80c3f071615eb'
  copies: 16
  family: 453ab2c90d3471e299b99593700fb92b
  upgradeable: 'no'
  admin: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account off real code while referrals are wanted; no function can replace this
  key.
evidence_level: source
checks:
- id: path
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  lines:
  - 588
  - 593
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a mint that names an affiliate checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  line: 642
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the referral signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  lines:
  - 644
  - 646
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: the mint reverts unless the recovered address is the affiliate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 24
  - 31
  has: 0x01, // Address of `ecrecover`.
  says: the library calls the ecrecover precompile and asks the signer nothing else
  for:
  - what
- id: initwrite
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  lines:
  - 143
  - 165
  has: config = config_;
  says: initialize writes the whole config, the affiliate signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  storage: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: 1
  says: the initializer flag (keccak256 of ERC721A.contracts.storage.initializable.facet) is set, so initialize
    cannot run again
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosetter
  selector: '0xef9377d15234f97688788c9317f80c3f071615eb'
  fn: setAffiliateSigner(address)
  absent: true
  says: the implementation has no setAffiliateSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: clone
  bytecode: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  has: 73ef9377d15234f97688788c9317f80c3f071615eb5af4
  says: the address is an EIP-1167 clone that delegates to a constant implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config
  call: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  fn: config()(string,string,address,address,address,uint32,uint32,uint16,uint16,(uint16,(uint16,uint16)[]))
  is:
  - ''
  - ipfs://bafybeicmg2uugvhsw36nsi3yft6ihdch2u3amqthh7t6xjrpcacmuokhsu/
  - '0x1f285dD528cf4cDE3081C6d48D9df7A4F8FA9383'
  - '0x3D57901A489E176537065A97e8D5e531E31395ed'
  - '0x0000000000000000000000000000000000000000'
  - 125
  - 1
  - 0
  - 500
  - - 0
    - []
  says: the affiliate signer is 0x1f285dd5..., max supply 125, affiliate fee 0 and affiliate discount 0
  for:
  - evidence-3
  - justification
  - what
- id: minted
  storage: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  slot: '0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c40'
  is: 126
  says: ERC721A's next token id is 126; tokens start at 1, so 125 are minted
  for:
  - evidence-3
  - justification
  - what
- id: cap
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  line: 619
  has: if ((_totalMinted() + quantity) > config.maxSupply) {
  says: a mint reverts once the minted count would pass the max supply
  for:
  - evidence-3
  - what
- id: fee
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  line: 560
  has: affiliateWad = (value * config.affiliateFee) / 10000;
  says: a referral's share is the affiliate fee of the payment
  for:
  - what
- id: setmax
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  lines:
  - 388
  - 401
  has: config.maxSupply = maxSupply;
  says: the owner can set a new max supply unless it is locked
  for:
  - evidence-3
  - what
- id: setfee
  source: '0xef9377d15234f97688788c9317f80c3f071615eb'
  file: contracts/Archetype.sol
  lines:
  - 413
  - 421
  has: config.affiliateFee = affiliateFee;
  says: the owner can set the affiliate fee unless it is locked
  for:
  - what
- id: owner
  call: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  fn: owner()(address)
  is: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
  says: the owner
  for:
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
  min: 804
  says: 'the owner has sent transactions: it is live'
  for:
  - what
- id: ownercode
  code: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: maxlock
  call: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  fn: maxSupplyLocked()(bool)
  is: false
  says: the max supply is not locked
  for:
  - evidence-3
  - what
- id: feelock
  call: '0x0b121ccefc74f350b1e6cc8d5f9e2223e0859d85'
  fn: affiliateFeeLocked()(bool)
  is: false
  says: the affiliate fee is not locked
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer's account has no code, so it can sign today
  for:
  - notes
- id: signernonce
  nonce: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: 1
  says: the affiliate signer's account has sent one transaction
  for:
  - notes
- id: "who-sends"
  source: "0xef9377d15234f97688788c9317f80c3f071615eb"
  file: "contracts/Archetype.sol"
  line: 186
  has: "mintTo(auth, quantity, msg.sender, affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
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
- who: r-0b121cce, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: Merikuri clone whose affiliate signer (slot 57) is written only by the closed
    initialize and cannot be replaced. Referral mints are dormant (125 of 125 minted, fee 0) but the live owner
    can raise the cap and fee. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate requires ECDSA.recover == config.affiliateSigner (Archetype.sol:642-646), written only by initialize (line 165, flag set) in a fixed EIP-1167 clone"
  claims: "d28603c1cc4ff7c12c9f76914223535a0667ade1d2e378252eedea3d7fb35c50"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 22 checks re-ran ok; the referral mint is a refused act, no funds held (fee 0), and the signer has no setter, no re-init and no upgrade, so the loser cannot make it vouch."
  claims: "94c3fba0c6b20ab8489c56ff24174bb54861a56b1f49887fa2dc591f4ed83687"
related: []
---

## What happens

Merikuri's mint accepts a referral only with an ECDSA signature of one signer that no function replaces. All 125 tokens are minted and referrals pay nothing; the owner can raise the cap and fee. If its account takes real code, referral mints revert. Buyers cannot make it vouch.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xef9377d15234f97688788c9317f80c3f071615eb#code) recovers the referral signature with ECDSA and reverts unless it is the stored affiliate signer.
- [initialize](https://etherscan.io/address/0xef9377d15234f97688788c9317f80c3f071615eb#code) stores the signer once; no other function writes it, and this clone cannot be upgraded.
- [setMaxSupply](https://etherscan.io/address/0xef9377d15234f97688788c9317f80c3f071615eb#code) lets the owner raise the 125-token cap, which is reached.

## Reviewer notes

### Mechanism

mintTo and batchMintTo call validateMint. When an affiliate is named, validateMint calls validateAffiliate (lines 588-593) before any other guard; validateAffiliate (lines 634-647) recovers an eth-signed hash of the affiliate address with solady's ECDSA.recover, a plain call to the ecrecover precompile, and reverts InvalidSignature unless the result equals config.affiliateSigner. Under EIP-8151 a signer account with real code recovers to zero, so every referral mint reverts. config.affiliateSigner is written only by initialize (line 165, guarded by initializerERC721A, whose flag is set at this address); the other writes to config (lines 374, 401, 421, 452, 487, 545) set the base URI, max supply, affiliate fee, discounts, alternative payout and super-affiliate payout. The address is an EIP-1167 clone with a constant implementation, so no upgrade can change this. At the block _currentIndex is 126 (125 minted from token 1) and maxSupply is 125, so line 619 reverts every mint; the affiliate fee and the affiliate discount are 0, so a referral moves no ETH. The owner, a live EOA, can reopen with setMaxSupply and setAffiliateFee (neither locked). Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateAffiliate and solady's recover have none (lines 634-647; ECDSA.sol lines 9-40).
- Ruled out: re-initializing to set a new signer: the initializer flag is 1 at this address.
- Ruled out: a setter for the signer: none of the seven writes to config touches affiliateSigner, and setAffiliateSigner(address) is absent from the implementation.
- Ruled out: an upgrade: the address is a 45-byte EIP-1167 clone that delegates to a constant implementation.
- Ruled out: the signer already unable to sign: its account has no code and has sent one transaction.
- Ruled out: an unused address: it is initialized, has minted 125 tokens and has a live owner; the 15 other addresses running this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
