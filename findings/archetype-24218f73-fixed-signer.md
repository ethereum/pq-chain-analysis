---
id: archetype-24218f73-fixed-signer
format: 2
title: Mint referrals stop for good if the referral signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key''s account takes real code, affiliates lose their fee; they cannot make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24218f732d5df76f9354269cb648e211907dea64'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x96aca437dadcfd7cb0242254c9f87f1896674a1f#code
  proxy_of: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  copies: 6
  family: 70b391fd75e01c441ef2b302565e0d11
  upgradeable: 'no'
  admin: '0xb0a3266a91e6844a29aa14a7119cd19eff962b94'
value:
  usd: 2150
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the referral signing key's account free of real code while referral mints are wanted; the key cannot
  be replaced.
evidence_level: source
checks:
- id: recover
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  line: 321
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the referral signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 322
  - 323
  has: if (signer != affiliateSigner) {
  says: the mint reverts unless the recovered address is the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 125
  - 130
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when the buyer names an affiliate
  for:
  - what
- id: fee
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 178
  - 181
  has: affiliateBalance[affiliate] += affiliateWad;
  says: a referral mint credits the affiliate a fee
  for:
  - justification
  - notes
  - what
- id: init
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 100
  - 110
  has: config = config_;
  says: the config, which holds the affiliate signer, is written in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  storage: '0x24218f732d5df76f9354269cb648e211907dea64'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone is initialized, so initialize cannot run again
  for:
  - action
  - evidence-2
- id: signer
  call: '0x24218f732d5df76f9354269cb648e211907dea64'
  fn: config()(string,string,address,uint32,uint32,uint32,uint32)
  is:
  - /
  - ipfs://bafybeiapj6ck2nz47f2ln5275mal7b434i3dwbf2bjoh6gpnxccmqq2wky/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - 5000
  - 20
  - 500
  - 500
  says: the stored affiliate signer is 0x1f285dd5..., max supply 5,000
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code at the block, so it signs today
  for:
  - action
- id: invite
  call: '0x24218f732d5df76f9354269cb648e211907dea64'
  fn: invites(bytes32)(uint128,uint64,uint64)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 100000000000000000
  - 1651280400
  - 5000
  says: the public sale costs 0.1 ETH, started in April 2022 and allows up to 5,000
  for:
  - evidence-3
- id: supply
  call: '0x24218f732d5df76f9354269cb648e211907dea64'
  fn: totalSupply()(uint256)
  is: 238
  says: 238 tokens are minted
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24218f732d5df76f9354269cb648e211907dea64'
  is: 1191250000000000000
  says: the contract holds 1.19125 ETH
  for:
  - whose
- id: ownerbal
  call: '0x24218f732d5df76f9354269cb648e211907dea64'
  fn: ownerBalance()(uint128,uint128)
  is:
  - 1187500000000000000
  - 0
  says: 1.1875 ETH of it is owed to the owner
  for:
  - whose
- id: affbal
  call: '0x24218f732d5df76f9354269cb648e211907dea64'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x7b33e65a682cc5c106b8b859bd6703e1548d65d8'
  is: 3750000000000000
  says: 0.00375 ETH of it is owed to a referrer
  for:
  - whose
- id: "who-sends"
  source: "0x96aca437dadcfd7cb0242254c9f87f1896674a1f"
  file: "contracts/Archetype.sol"
  lines: [117, 122]
  has: ") external payable {"
  says: "mint is external: the buyer sends it with the referral signature"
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
- who: r-24218f73, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Archetype clone: referral mints check an ECDSA signature from a signer key that no function can
    replace (config written only in initialize, clone already initialized, not upgradeable). Moved to fixed-signer,
    PQ-17 INFORMATIONAL: referrers withdraw earned fees without a signature, so a migration stops only future referral
    mints. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate reverts unless ECDSA.recover is config.affiliateSigner (Archetype.sol:321-323); config is written only in initialize (110), already run; owner setters touch only URIs and invites"
  claims: "ad0544cfe3abf304c37b8f8c83c426b57c0dd57d8e815725abd588f905346b71"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the referral mint; the config is written only in initialize; they cannot make the key vouch"
  claims: "e3c45612aaf37d40f0b32fe5c26f9e9883c809e98f037ed31895cdf75fcda772"
related: []
---

## What happens

This NFT sale credits a referral fee only when the buyer gives a signature from one ECDSA key set at initialization. If that key's account takes real code, referral mints revert: affiliates lose the fee and cannot make it vouch. Mints without a referral still work; nothing replaces the key.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x96aca437dadcfd7cb0242254c9f87f1896674a1f#code) recovers the referral signature with ECDSA and reverts unless it is the stored affiliateSigner.
- The signer is written in [initialize](https://etherscan.io/address/0x96aca437dadcfd7cb0242254c9f87f1896674a1f#code), which already ran at this address.
- The [public sale](https://etherscan.io/address/0x24218f732d5df76f9354269cb648e211907dea64) is open at 0.1 ETH per token, with 238 of 5,000 minted.

## Reviewer notes

### Mechanism

This address is a minimal clone of Archetype v0.2.0. mint (Archetype.sol lines 117-191) calls validateAffiliate (lines 313-325) only when the buyer names an affiliate (lines 125-130). validateAffiliate recovers the signer of the eth-signed hash of the affiliate address with OpenZeppelin ECDSA.recover (line 321) and reverts with InvalidSignature unless it equals config.affiliateSigner (line 322). A valid referral credits affiliateBalance (lines 178-181). config is written only in initialize (line 110), guarded by the initializer modifier; the initialized flag in slot 0 is 1. The owner setters (lines 223-233, 280-295) write only URIs and invites, and the clone has no upgrade path. At the block affiliateSigner is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account without code and with nonce 1; it is the address recovered in the one referral mint seen, in May 2022. Under EIP-8151, if that account takes real code, every mint that names an affiliate reverts; a buyer can still mint with affiliate set to zero, and withdrawals need no signature (lines 253-278). Amended text: affiliates and their buyers send the key's signature and lose the referral mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a setter for affiliateSigner: no function besides initialize writes config (lines 110, 223-233); OwnableUpgradeable and ERC721A add none, and the clone cannot be upgraded.
- Ruled out: re-initialization: the initialized flag in storage slot 0 is 1 at the block.
- Ruled out: an ERC-1271 path for a signer with code: validateAffiliate has none (lines 313-325).
- Ruled out: a signature others relied on and that is checked later: an affiliate's credited balance is withdrawn without any signature (lines 265-267), so migrating voids only future referral fees, not earned ones.
- Ruled out: funds locked: the owner and affiliates withdraw by a direct call (lines 253-278); no step of withdraw recovers a signature.
- Ruled out: a gas amount fixed in code: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
