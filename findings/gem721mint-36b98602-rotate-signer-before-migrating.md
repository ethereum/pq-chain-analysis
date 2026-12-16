---
id: gem721mint-36b98602-rotate-signer-before-migrating
format: 2
title: NFT mint stops if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  name: GEM721Mint
  code: verified
  code_url: https://etherscan.io/address/0x36b98602fc86dfd32d3bc79b402971380e492235#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01cb023186cab05220554ee75b4d69921dd051f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSettings before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  file: src/GEM721Mint.sol
  line: 123
  has: if (s.signer != ECDSA.recover(digest, pd.signature)) revert InvalidSignature();
  says: each mint's signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  file: src/GEM721Mint.sol
  line: 132
  has: IERC721TL(s.nftAddress).externalMint(recipient, pd.uri);
  says: a purchase that passes the check mints on the NFT contract
  for:
  - what
- id: setter
  source: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  file: src/GEM721Mint.sol
  lines:
  - 183
  - 185
  has: function updateSettings(Settings calldata newSettings) external onlyOwner {
  says: the owner rewrites the settings, the signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  slot: '0x5'
  is: '0x00000000000000000000005ee21205230c219f0409534b48025cea4dbb721c01'
  says: settings.signer is 0x5ee21205230c219f0409534b48025cea4dbb721c, packed beside useUniqueMetadata = true
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x5ee21205230c219f0409534b48025cea4dbb721c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  fn: owner()(address)
  is: '0x01cb023186cab05220554ee75b4d69921dd051f1'
  says: the owner who can call updateSettings
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  nonce: '0x01cb023186cab05220554ee75b4d69921dd051f1'
  is: 3441
  says: the owner is a live account that has sent 3,441 transactions
  for:
  - action
  - justification
- id: paused
  call: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-2
- id: minted
  call: '0x36b98602fc86dfd32d3bc79b402971380e492235'
  fn: mintedSupply()(uint256)
  is: 54
  says: 54 tokens have been minted through this contract
  for:
  - evidence-2
- id: role
  call: '0xf4f4f54d9d2cf3825fca8a9dfe30f3b517944f45'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0178e81e3689af48153edf0e1b2d669fe2786ab9e21fdecf3e3771c70330af5'
  - '0x36b98602fc86dfd32d3bc79b402971380e492235'
  is: true
  says: the NFT contract grants this contract its approved-mint role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-36b98602, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: GEM721Mint purchase checks one stored signer; owner can updateSettings. LOW ->
    INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "860c30ed0f1efe8228fc5583d9a2970a594d5420fa9396f6970b64efc64bbccf"
related: []
---

## What happens

This contract sells mints of an NFT collection; each mint needs an ECDSA signature from one stored signer key. If that key's account moves to real code, mints stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0x36b98602fc86dfd32d3bc79b402971380e492235#code) recovers each mint's signature with ECDSA and reverts unless it is the stored signer.
- The [owner](https://etherscan.io/address/0x01cb023186cab05220554ee75b4d69921dd051f1) can replace the signer with updateSettings; the sale is not paused and has minted 54 tokens.

## Reviewer notes

### Mechanism

purchase (GEM721Mint.sol, lines 90-138) is guarded by whenNotPaused and nonReentrant, then checks supply, the recipient's allowance and the exact ETH price. For each item it builds an EIP-712 digest of the recipient, the URI hash and a nonce, and at line 123 compares ECDSA.recover(digest, signature) with settings.signer, reverting with InvalidSignature otherwise; then it calls externalMint on the NFT contract. updateSettings (lines 183-185, onlyOwner) rewrites the whole Settings struct, signer included. At the block: signer 0x5ee21205230c219f0409534b48025cea4dbb721c (storage slot 5) has no code and nonce 0; owner 0x01cb023186cab05220554ee75b4d69921dd051f1 is an EOA with an EIP-7702 delegation and nonce 3441, so it can call updateSettings directly; paused() is false; mintedSupply is 54; the NFT 0xf4f4f54d9d2cf3825fca8a9dfe30f3b517944f45 grants this contract APPROVED_MINT_CONTRACT. Under EIP-8151 a signer with real code recovers to nothing, OpenZeppelin's recover reverts, and every purchase fails until the owner installs a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: purchase uses ECDSA.recover only (line 123), and ECDSA.sol has no isValidSignature call.
- Ruled out: a closed path: paused() is false at the block, supply and allowance are set to the uint256 maximum, and the NFT still grants this contract its mint role.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin's ECDSA library, which calls the precompile with all remaining gas; nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the old note's claim that the trusted key is the owner: the recovered address is compared with settings.signer, a separate stored key, which only the owner can replace.
- Ruled out: a direct path on this contract: purchase is the only minting function here; the NFT's own owner can mint on the NFT contract, which is outside this card.
- Ruled out: funds at stake here: the contract holds 0 ETH; each purchase forwards its payment to the payment and fee recipients in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
