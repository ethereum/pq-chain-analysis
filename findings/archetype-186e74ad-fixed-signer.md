---
id: archetype-186e74ad-fixed-signer
format: 2
title: Referral mints stop if the affiliate signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0xe654652f59082b9f16ee26019333844de7178415#code
  proxy_of: '0xe654652f59082b9f16ee26019333844de7178415'
  copies: 11
  family: 4961acec8ad2517d0b8605018f101141
  upgradeable: 'no'
  admin: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 61
impact: liveness
unfixed: third-party
action: Keep the affiliate signer 0x1f28…9383 without real code (an EIP-7702 delegation still recovers); nobody
  can replace it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  line: 476
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the referral signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  lines:
  - 478
  - 480
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: the mint reverts unless the recovered address is the affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: branch
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  line: 171
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: mint checks the referral against the stored affiliate signer
  for:
  - what
- id: optional
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  line: 167
  has: if (affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - what
- id: init
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  line: 148
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - action
  - justification
  - what
- id: clone
  code: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone with no upgrade path
  for:
  - action
  - justification
- id: cfg
  call: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  fn: config()(string,string,address,address,address,uint32)
  is:
  - ipfs://bafybeiepr2ohbnexbrihpy2ucpgec47lh533maarul52uqc3kdbd2hkfwm/
  - ipfs://bafybeic5in4it4rsocajjvzn3zs5scsci4a7hhpbpd5fulqca42vqtjs2q/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x096ca8f85d813d7e670e4ee2d786176292ffab52'
  - '0x0000000000000000000000000000000000000000'
  - 2601
  says: the affiliate signer is 0x1f28...9383 and the supply cap is 2,601
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code at the block
  for:
  - what
  - action
- id: supply
  call: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  fn: totalSupply()(uint256)
  is: 2600
  says: 2,600 tokens are minted
  for:
  - what
- id: start
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  lines:
  - 279
  - 281
  has: return 1;
  says: token ids start at 1, so the next id is 2,601
  for:
  - what
- id: cap
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  line: 198
  has: if ((_nextTokenId() + quantity) > config.maxSupply) {
  says: a mint that passes the cap reverts
  for:
  - what
- id: setmax
  source: '0xe654652f59082b9f16ee26019333844de7178415'
  file: contracts/Archetype.sol
  lines:
  - 304
  - 314
  has: function setMaxSupply(uint32 maxSupply_) public onlyOwner {
  says: the owner can raise the supply cap while it is unlocked
  for:
  - what
- id: unlocked
  call: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  fn: maxSupplyUnlocked()(bool)
  is: true
  says: the supply cap is not locked
  for:
  - what
- id: owner
  call: '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  fn: owner()(address)
  is: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c'
  min: 804
  says: the owner key is in use
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x186e74ad45bf81fb3712e9657560f8f6361cbbef'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: "who-sends"
  source: "0xe654652f59082b9f16ee26019333844de7178415"
  file: "contracts/Archetype.sol"
  line: 212
  has: "_mint(msg.sender, quantity);"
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
- who: r-186e74ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL, as the author found.
    0x186e74ad is a 45-byte Archetype NFT clone that cannot be upgraded; mint checks a referral signature against
    affiliateSigner (Archetype.sol lines 167-171 and 476-480), which only initialize writes (line 148), so the key
    cannot be rotated: if its account takes real code, mints with a referral fail while mints without one and withdrawals
    keep working. Solady recover forwards all gas, so nothing breaks with nobody migrating. Minting is closed at
    the block (2,600 of a cap of 2,601), but the live owner can raise the cap, so the path is not closed for good.
    Action and whose are empty: who holds the signer key is an open question, so the card stays a candidate. The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate (Archetype.sol:468-481) requires ECDSA.recover == config.affiliateSigner, which only initialize (line 148) writes; signer has no code; cap reopenable by setMaxSupply"
  claims: "6f404032fd354d49820d069051470bcfdeee818fcdcefbc3028683c23d870624"
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim backed and re-read ok on Sourcify source; who-sends/init/clone show buyers (not the signer) send the mint and can't make the fixed signer vouch, matching unfixed:third-party."
  claims: "7574999a1050914b75585b5e0e4bf41ee61bf3eaa7a1dddbbca3a4d4da244406"
related: []
---

## What happens

This NFT collection takes a mint with a referral only if one affiliate signer key, set at deployment, signed the referrer with ECDSA. If that key's account takes real code, referral mints fail; plain mints still work. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xe654652f59082b9f16ee26019333844de7178415#code) recovers the signature with ECDSA and reverts unless it returns the stored affiliate signer.

## Reviewer notes

### Mechanism

The address is a minimal clone of Archetype v0.3.1 (not upgradeable). mint (lines 159-171): when an affiliate is named, validateAffiliate (lines 468-481) recovers an EIP-191 signature over the affiliate's address with Solady ECDSA.recover (which forwards all gas to the precompile) and reverts with InvalidSignature unless the result equals config.affiliateSigner. config is written in full only by initialize (line 148), guarded by initializerERC721A; no other function writes affiliateSigner (setters touch unrevealedUri, baseUri, maxSupply, affiliateFee, discounts, ownerAltPayout only). At the block the affiliate signer is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account without code. Under EIP-8151, if it takes real code, every referral mint reverts for good; a mint with affiliate = 0 skips the check, and affiliates and the owner withdraw by direct call (lines 411-442). Minting is currently closed by the supply cap: totalSupply 2,600, maxSupply 2,601, first token id 1, so _nextTokenId() + quantity exceeds the cap (line 198); the owner (an EOA with nonce 804) can raise maxSupply, which is still unlocked. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateAffiliate has none (lines 468-481).
- Ruled out: a fixed gas amount for the recovery: Solady ECDSA.recover passes gas() to the precompile.
- Ruled out: a setter for the affiliate signer: only initialize writes config whole (line 148), and the clone has no upgrade path, so the issue is a fixed signer rather than one to rotate.
- Ruled out: loss of funds: withdraw (lines 411-442) needs no signature, and the address holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6036: the action was empty; filled.
- 2026-12-28: the open question answered: the holder's name doesn't change the rating (#6036); only that key's
  account can break referral mints, and no money waits on the signature.
- 2026-12-28: closed for good (#6093): this signer is the same address already confirmed on four sibling cards
  (archetype-0511ab09, -13b58991, -47c6ac05, archetypeerc721a-9743fa6f), a platform-level key, not a per-project
  one. Action matches those cards' wording. Confirmed INFORMATIONAL.
