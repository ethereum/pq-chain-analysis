---
id: erc721tokenimpl-78c5be0e-fixed-signer
format: 2
title: Nafarow NFT mints stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78c5be0e413d774f9060a8581e6e7463b708a1ec'
  name: ERC721TokenImpl
  code: verified
  code_url: https://etherscan.io/address/0x89f49adac603b645863d8bfc36627ea293abd04a#code
  proxy_of: '0x89f49adac603b645863d8bfc36627ea293abd04a'
  copies: 12
  family: ebdf1bf8001c027d818df18a5211415c
  upgradeable: 'no'
  admin: '0x3d02b87ae906f1d6f130832f67e5c10c9f869205'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a new collection with a new signer before it
  moves.
evidence_level: source
checks:
- id: mint
  source: '0x89f49adac603b645863d8bfc36627ea293abd04a'
  file: contracts/tokens/erc721/clones/ERC721TokenImpl.sol
  line: 115
  has: function mint(bytes32 r, bytes32 s, uint8 v) external payable nonReentrant {
  says: mint is public and payable, minting to the caller
  for:
  - what
  - whose
- id: recover
  source: '0x89f49adac603b645863d8bfc36627ea293abd04a'
  file: contracts/tokens/erc721/clones/ERC721TokenImpl.sol
  line: 137
  has: if (ECDSAUpgradeable.recover(digest, v, r, s) != trustedAddress) {
  says: mint reverts unless the ECDSA signer is the trusted address
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x89f49adac603b645863d8bfc36627ea293abd04a'
  file: contracts/tokens/erc721/clones/ERC721TokenImpl.sol
  line: 109
  has: trustedAddress = _trustedAddress;
  says: the trusted address is set in initialize, the only place it is written
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x78c5be0e413d774f9060a8581e6e7463b708a1ec'
  slot: '0x102'
  is: '0x0000000000000000000000003459793a4f7e0879054cb1c7fe53e896a9afe264'
  says: the trusted signer at the block
  for:
  - action
  - justification
- id: signercode
  code: '0x3459793a4f7e0879054cb1c7fe53e896a9afe264'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: next
  call: '0x78c5be0e413d774f9060a8581e6e7463b708a1ec'
  fn: nextTokenId()(uint256)
  is: '1'
  says: no token minted yet
  for:
  - what
- id: max
  call: '0x78c5be0e413d774f9060a8581e6e7463b708a1ec'
  fn: maxSupply()(uint256)
  is: '10'
  says: cap of 10 tokens
  for:
  - what
- id: "who-sends"
  source: "0x89f49adac603b645863d8bfc36627ea293abd04a"
  file: "contracts/tokens/erc721/clones/ERC721TokenImpl.sol"
  line: 145
  has: "_mintToken(msg.sender, tokenId);"
  says: "mint acts for its sender: minters send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-78c5be0e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nafarow NFT clone (proxy of ERC721TokenImpl 0x89f49ada, verified): mint accepts only a signature
    from the key set at initialisation (storage slot 258, 0x3459...e264, plain, live), which nothing can change
    or re-initialise; never minted (nextTokenId 1, cap 10), the fee goes straight to the fee recipient. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (ERC721TokenImpl.sol:137) requires ECDSA recovery equal to trustedAddress, written only in initialize (:109); no setter, other mint path or 1271; node reads match"
  claims: "6cf1ef9689c4ed7cb9499d6ffcea6ff5a610d80096829c49c01d4548ff78104b"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers ECDSA and compares trustedAddress set only in initialize (lines 109, 137), no setter, 1167 clone; signer slot 0x102 no code; nextTokenId 1 of 10; minters lose, unfixed third-party"
  claims: "e13977f1ba7af99c20cf9f6fc091f07652194a0d048ee6dbb1a403f8a795bd27"
related: []
---

## What happens

The Nafarow NFT mints a token to a caller only with a signature from one key set at initialisation, and no function replaces that key. If that key's account takes real code, minting stops. Minters cannot make it vouch; a 7702 delegation still works. No token has been minted yet, out of a cap of 10.

## Evidence

- [mint](https://etherscan.io/address/0x89f49adac603b645863d8bfc36627ea293abd04a#code) recovers the signature with ECDSA and reverts unless it matches the trusted address.

## Reviewer notes

### Mechanism

mint(r,s,v) (ERC721TokenImpl.sol 115-148) hashes Mint(msg.sender) under EIP-712, recovers with ECDSAUpgradeable.recover (Solidity ecrecover, all gas) and reverts InvalidAddress unless it equals trustedAddress. trustedAddress is written only in initialize (line 109); the contract has no setter and is a non-upgradeable EIP-1167 clone. Storage slot 258 holds trustedAddress 0x3459793a…e264, an account with no code and nonce 8. nextTokenId is 1 and maxSupply 10, so nothing has been minted. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: a direct mint path for the owner or the signer: the only mint is mint() (lines 115-148), which always checks the signature.
- Ruled out: an ERC-1271 path: none; recover only.
- Ruled out: a fixed gas amount: ECDSAUpgradeable uses Solidity's ecrecover, which forwards all gas.
- Ruled out: funds held: the fee goes straight to MINT_FEE_RECIPIENT in the same call (line 189).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
