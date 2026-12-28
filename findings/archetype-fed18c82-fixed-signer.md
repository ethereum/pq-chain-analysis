---
id: archetype-fed18c82-fixed-signer
format: 2
title: NFT referral mints stop if the affiliate signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfed18c828277e3bd8610f9bae432e65a651706f7'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code
  proxy_of: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  copies: 12
  family: 3ef193336628dc0d89735dec220df758
  admin: '0xd91c8fe4ce51e400cee8a4ad49b774e7f2668200'
value:
  usd: 2988
  whose: users
  basis: held
activity:
  txs_90d: 148
impact: liveness
unfixed: third-party
action: 'Tell the affiliate signer''s holder to keep a plain account: no function replaces the signer, set once at initialization.'
evidence_level: source
checks:
- id: validate
  source: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 177
  - 182
  has: if (affiliate != address(0)) {
  says: the signature is checked only when the mint names an affiliate
  for:
  - justification
  - what
- id: recover
  source: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 298
  - 311
  has: address signer = ECDSA.recover(signedMessagehash, signature); if (signer != affiliateSigner) { revert InvalidSignature();
  says: the recovered address must equal the configured affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: noset
  source: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  file: contracts/Archetype.sol
  line: 87
  has: config = config_;
  says: the configuration, with its signer, is written in initialize
  for:
  - action
  - justification
- id: signer
  call: '0xfed18c828277e3bd8610f9bae432e65a651706f7'
  fn: config()(uint256,address,address,address,uint256)
  args: []
  is:
  - 320
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 5656
  says: the affiliate signer and the max supply of 5,656
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code
  for:
  - notes
- id: supply
  source: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 215
  - 216
  has: if ((curSupply + quantity) > config.maxSupply) { revert MaxSupplyExceeded();
  says: no mint can pass the max supply
  for:
  - justification
  - what
- id: total
  call: '0xfed18c828277e3bd8610f9bae432e65a651706f7'
  fn: totalSupply()(uint256)
  args: []
  is: 5656
  says: 5,656 tokens exist
  for:
  - what
- id: setmax
  source: '0x4f855a1db3038d0ce37b99da2a555ad8fceace3d'
  file: contracts/Archetype.sol
  lines:
  - 332
  - 347
  has: function setMaxSupply(uint32 maxSupply, string memory password) external onlyOwner {
  says: the owner can raise the max supply unless locked
  for:
  - what
- id: options
  call: '0xfed18c828277e3bd8610f9bae432e65a651706f7'
  fn: options()(bool,bool)
  args: []
  is:
  - false
  - false
  says: the max supply is not locked
  for:
  - what
- id: ownernonce
  nonce: '0xd91c8fe4ce51e400cee8a4ad49b774e7f2668200'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: "who-sends"
  source: "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d"
  file: "contracts/Archetype.sol"
  line: 106
  has: "mintTo(auth, quantity, msg.sender, affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  source: "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d"
  file: "contracts/Archetype.sol"
  line: 236
  has: "wad = _affiliateBalance[msg.sender][tokenAddress];"
  says: "a referrer withdraws its own balance by its own call, with no signature"
  for:
  - notes
  - what
- id: "whose-money"
  call: "0xfed18c828277e3bd8610f9bae432e65a651706f7"
  fn: "ownerBalance()(uint128,uint128)"
  is: [0, 0]
  says: "the owner's and the platform's shares are zero, so the ETH held is the referrers'"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fed18c82, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archetype clone (45-byte clone of 0x4f855a1d, verified): a mint naming an affiliate needs a signature
    from the affiliate signer set once at setup, which no function or upgrade can replace; mints without an affiliate
    need none. Minted out (5,656 of 5,656) but the cap is not locked and the owner is live. Re-rated from LOW to
    INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass on the node: the affiliate signer is fixed in initialize (the verified source has no other write to affiliateSigner), is recovered only for referral mints, and the sale is minted out but can still be reopened. PQ-17, INFORMATIONAL and liveness follow the rules."
  claims: "bdf49a167bcb4ab91990b7a9386994c22bb09638b04a38a953bca89adbac82f7"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers ECDSA and compares to affiliateSigner written only in initialize (lines 87, 298-311), no setter; supply 5656 = maxSupply, owner can raise; signer no code; buyers lose, unfixed third-party"
  claims: "ae1fd7f5f18dd493ff1fd1b035b9c47ffc77639a610d34701eef41d03625ab32"
related: []
---

## What happens

Mints that name an affiliate need a signature from one key set at deployment. If that key's account takes real code, those mints fail, and mints without an affiliate need no signature. Buyers cannot make it vouch. All 5,656 tokens are minted; the owner can raise the cap.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code) recovers the signer of the affiliate's address and requires the configured affiliate signer.

## Reviewer notes

### Mechanism

mint, mintTo and batchMintTo call ArchetypeLogic.validateMint; when affiliate is non-zero it calls validateAffiliate (ArchetypeLogic.sol 177-182), which recovers the eth-signed hash of the affiliate address with solady ECDSA and reverts unless it equals config.affiliateSigner (lines 298-311). config is written only in initialize (Archetype.sol line 87); no setter writes affiliateSigner. config() at the block returns affiliateSigner 0x1f285dd5...9383, an account with no code, and maxSupply 5656; totalSupply is 5656, so validateMint's supply check (lines 215-216) refuses any mint until the owner (an account with 240 sent transactions) raises maxSupply with setMaxSupply, which options().maxSupplyLocked = false still allows. Affiliate balances are withdrawn by the affiliate's own direct call (withdrawTokens), with no signature. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: validateAffiliate only compares the recovered address (lines 298-311).
- Ruled out: a setter for the signer: affiliateSigner is written only through config = config_ in initialize.
- Ruled out: a fixed gas amount: the recovery is solady ECDSA staticcall forwarding all gas (no constant noted by the scanner).
- Ruled out: who holds the signer key: not established and not needed, because mint checks the key's signature in a buyer's own call. The owner's and platform's shares are zero (whose-money), so the 1.656 ETH held is the referrers'.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: added the check that shows the way out that needs no signature (#6011).
- 2026-12-28: recorded whose money the contract holds (#6011).
- 2026-12-28: #6036: the action was empty; filled.
