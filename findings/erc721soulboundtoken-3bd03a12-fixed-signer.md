---
id: erc721soulboundtoken-3bd03a12-fixed-signer
format: 2
title: RADAR Holidaze claims stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims need the fixed signer's ECDSA signature; if that account takes real code, mint reverts until
  a new deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  name: ERC721SoulboundToken
  code: verified
  code_url: https://etherscan.io/address/0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x149d46ec060e75ae188876adb6b24024637003c7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer before signer 0x3459793a moves its account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  lines:
  - 79
  - 83
  has: function mint(
  says: mint(r, s, v) is the public, signature-based mint
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  line: 93
  has: if (ECDSA.recover(digest, v, r, s) != trustedAddress) {
  says: mint recovers the signature with ECDSA and reverts unless it equals trustedAddress
  for:
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  line: 97
  has: _mintToken(msg.sender, tokenId);
  says: a valid signature mints the token to the caller
  for:
  - what
  - whose
- id: immutable
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  line: 45
  has: address internal immutable trustedAddress;
  says: the signer is an immutable, fixed in the code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  line: 73
  has: trustedAddress = _trustedAddress;
  says: the constructor sets the signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cap
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: contracts/tokens/erc721/ERC721SoulboundToken.sol
  line: 178
  has: if (tokenId > maxSupply) revert ExceedsMaxSupply();
  says: minting stops only when tokenId passes maxSupply
  for:
  - what
- id: ecdsa-zero
  source: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, so recover reverts instead of matching
  for:
  - justification
  - what
- id: signer-bytes
  bytecode: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  has: 7f0000000000000000000000003459793a4f7e0879054cb1c7fe53e896a9afe2646001600160a01b03166104988285888861065156
  says: the runtime code embeds 0x3459793a as the immutable trustedAddress compared with the recovered address in
    mint
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x3459793a4f7e0879054cb1c7fe53e896a9afe264'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x3459793a4f7e0879054cb1c7fe53e896a9afe264'
  is: 8
  says: the signer account has sent 8 transactions
  for:
  - evidence-2
- id: next
  call: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  fn: nextTokenId()(uint256)
  is: '26'
  says: 25 tokens are minted at the block
  for:
  - what
- id: max
  call: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  fn: maxSupply()(uint256)
  is: '500'
  says: the supply cap is 500, so minting is open
  for:
  - what
- id: no-1271
  selector: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: token-name
  call: '0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7'
  fn: name()(string)
  is: RADAR Holidaze 2022
  says: the token's on-chain name is RADAR Holidaze 2022
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bd03a12, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721SoulboundToken RADAR Holidaze 2022 (verified, not a proxy): mint gives the caller a soulbound
    token only when ECDSA recovers the immutable trustedAddress 0x3459793a (no code, nonce 8); 25 of 500 minted.
    PQ-17 fixed-signer, INFORMATIONAL, impact liveness, whose users. Kept with unfixed: third-party under the owners''
    PQ-17 ruling of 2026-12-19 (#3442, #3437): users submit the fixed key''s signatures and cannot make it vouch.
    The lead''s interim of 2026-12-21 (#4194, #209) concerns a signer who loses its own entry and does not change
    this. Author and refuter agreed; my only correction is whose users (check mint-to).'
- who: "reader-192"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: mint recovers the signature with ECDSA and reverts unless it equals the immutable trustedAddress embedded in the runtime code (0x3459793a, no code, nonce 8), the token goes to the caller, 25 of 500 are minted and there is no ERC-1271 path. Claimants send every mint, which is the owners' PQ-17 ruling of 2026-12-19 (patterns.md, #3442/#3437): users who submit a fixed key's signatures cannot make that key vouch, so unfixed: third-party."
  claims: "a7f501a35e72f0a89a3a9537d565ae54a843fb0478a1e9ab3b1e52da20f987b9"
related: []
---

## What happens

This soulbound NFT mints a token to whoever submits a signature from a signer fixed at deployment; 25 of 500 tokens are minted and minting is open. If the signer's account takes real code, every claim reverts; claimants cannot make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7#code) mints only when the ECDSA-recovered signer equals trustedAddress, an immutable set once in the constructor.
- [The contract](https://etherscan.io/address/0x3bd03a12700da82b0c2fdcad277d4d2a221fc3b7#code) has no ERC-1271 path; its signer 0x3459793a is an account without code at the block, nonce 8.

## Reviewer notes

### Mechanism

mint (lines 79-98) reverts if the caller already claimed, builds an EIP-712 digest of Mint(tokenId, msg.sender) with tokenId = nextTokenId, and reverts with InvalidAddress unless ECDSA.recover(digest, v, r, s) equals trustedAddress (line 93); it then mints the token to msg.sender (line 97), capped by the immutable maxSupply (line 178). trustedAddress is an internal immutable (line 45) assigned only in the constructor (line 73); the runtime code embeds it as 0x3459793a4f7e0879054cb1c7fe53e896a9afe264, the value compared before the InvalidAddress revert. OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol 152-154), so an empty answer under EIP-8151 is a revert, not a match. The contract has no owner functions: owner is an informational immutable (0x149d46ec). At the block nextTokenId is 26 and maxSupply 500, so 475 tokens remain claimable, and no pause exists. The signer account has no code and nonce 8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint calls ECDSA.recover only, and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a way to replace the signer: trustedAddress is immutable, assigned only in the constructor (line 73); the contract is not a proxy and has no owner-only function.
- Ruled out: a closed path: nextTokenId is 26 and maxSupply 500 at the block, and mint has no pause or window.
- Ruled out: an empty answer taken as a match: ECDSA.recover reverts on a zero recovery (ECDSA.sol 153-154).
- Ruled out: a rated issue that breaks by itself: recovery goes through Solidity's ecrecover with all remaining gas, no fixed gas amount.
- Ruled out: a signature another party already acted on: a claim voucher is checked in the same call that mints, and nobody has delivered anything against it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
