---
id: archetype-f86a0114-fixed-signer
format: 2
title: NFT referral mints stop if the affiliate signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code
  proxy_of: '0x6aad73c8ca98b8e34f314f74875f88f9bdbee339'
  copies: 1
  upgradeable: 'no'
  admin: '0x9d263c49920ff75501bb675a12b944595c4fd96c'
value:
  usd: 1101
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: 'None in the contract: mint without naming a referrer; referrers withdraw their commissions by their own
  call.'
evidence_level: source
checks:
- id: clone
  bytecode: '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  has: 363d3d373d3d3d363d736aad73c8ca98b8e34f314f74875f88f9bdbee3395af43d82803e903d91602b57fd5bf3
  says: 0xf86a…3189 is an EIP-1167 clone of 0x6aad…f339 with no upgrade mechanism
  for:
  - evidence-2
  - justification
  - upgradeable
- id: gate
  source: '0x6aad73c8ca98b8e34f314f74875f88f9bdbee339'
  file: contracts/ArchetypeLogic.sol
  line: 214
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - action
  - justification
  - what
- id: cmp
  source: '0x6aad73c8ca98b8e34f314f74875f88f9bdbee339'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 398
  - 401
  has: "address signer = ECDSA.recover(signedMessagehash, signature);\n\n    if (signer != affiliateSigner) {\n\
    \      revert InvalidSignature();"
  says: a mint with a referrer reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x6aad73c8ca98b8e34f314f74875f88f9bdbee339'
  file: contracts/ArchetypeLogic.sol
  line: 398
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: signer
  call: '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  fn: config()(string,address,address,address,uint32,uint16,uint16,uint16,uint16,uint16)
  is:
  - ipfs://bafybeihzqv5hkasxga73y5kkwsnik4ww35xh3qqzbe3sey45ryv7zxqgpe/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 4000
  - 100
  - 0
  - 500
  - 0
  - 448
  says: the affiliate signer field of config is 0x1f28…9383
  for:
  - what
- id: minted
  call: '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  fn: totalSupply()(uint256)
  is: 71
  says: the collection has 71 tokens minted
  for:
  - notes
- id: obal
  call: '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  fn: ownerBalance()(uint128,uint128)
  is:
  - 579500000000000000
  - 30500000000000000
  says: the owner's and platform's withdrawable ETH shares are 579500000000000000 and 30500000000000000 wei
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf86a01143eedecd880aa2cbf4b3c7b125b583189'
  is: 610000000000000000
  says: the contract's ETH equals those two shares together, so none of it is a referrer's
  for:
  - whose
- id: "who-sends"
  source: "0x6aad73c8ca98b8e34f314f74875f88f9bdbee339"
  file: "contracts/Archetype.sol"
  line: 119
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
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
- who: r-f86a0114-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT referral mints stop if the affiliate signer''s account takes real code. This NFT clone pays
    a referral commission on a mint only if its affiliate signer, fixed at deployment, signed the referrer. If that
    signer''s account takes real code, referral mints revert until it is redeployed; plain mints and withdrawals
    keep working. ''None in the contract: mint without naming a referrer; referrers withdraw their commissions by
    their own INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only referral mints refuse; plain mints and withdrawals work, and no referrer's money is held (ethbal equals owner and platform shares). Clone and no-setter checks back it."
  claims: "5d3193cb1809773a549342258a76c400dc360922275972da95fdcf3e33d3a09b"
related: []
---

## What happens

This NFT clone pays a referral commission on a mint only if its affiliate signer, fixed at deployment, signed the referrer. If that signer's account takes real code, referral mints revert until it is redeployed; plain mints and withdrawals keep working. Buyers cannot make it vouch.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code) recovers the signer with ECDSA and reverts unless it equals the stored affiliate signer.
- This clone has no proxy or admin slot: it is an [EIP-1167](https://etherscan.io/address/0xf86a01143eedecd880aa2cbf4b3c7b125b583189#code) minimal proxy with no way to replace the signer.

## Reviewer notes

### Mechanism

0xf86a…3189 is an EIP-1167 minimal proxy that delegatecalls Archetype 0x6aad…f339 (bytecode 363d3d373d...5af43d82803e903d91602b57fd5bf3), with no ERC-1967 or admin slot: nothing here can repoint the delegate. mintTo -> validateMint calls validateAffiliate(affiliate, signature, config.affiliateSigner) only when a referrer is named (args.affiliate != 0); it recovers the signer of the eth-signed hash of the affiliate address with solady ECDSA.recover (all remaining gas) and reverts InvalidSignature unless it equals config.affiliateSigner. config is set once at initialize and has no setter in Archetype.sol or ArchetypeLogic.sol (only setAffiliateFee, which changes the fee, not the signer). config() reads affiliateSigner = 0x1f28…9383, an account without code. Mints without a referrer (affiliate == address(0)) skip validateAffiliate entirely, so minting itself never stops; a referrer withdraws its accrued commission with affiliateBalance/withdrawTokens, which needs no signature. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: no ERC-1967 or admin slot exists on this clone (bytecode is the standard EIP-1167 stub); only the sibling proxy 0x750ee352…af3 of the same family can be upgraded, and is its own row.
- Ruled out: a setter for affiliateSigner: it is written only once, in initialize; no other function in Archetype.sol or ArchetypeLogic.sol assigns config.affiliateSigner.
- Ruled out: locked funds: a mint without a referrer needs no signature (totalSupply 71 at the block), and referrers withdraw their own balance directly.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all remaining gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
