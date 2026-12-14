---
id: protomonkeysnft-0c4846a0-rotate-signer-before-migrating
format: 2
title: ProtoMonkeys mint stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  name: ProtoMonkeysNFT
  code: verified
  code_url: https://etherscan.io/address/0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204#code
  copies: 2
  family: fe3689c0d4373297ac3458cf9085142f
  upgradeable: 'no'
  admin: '0xdab3429d3501f9c71c74ea457689e51465b971ac'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 173
  has: if (_recoverSigner(ethSignedMessageHash, signature) != currentSigner) revert InvalidSignature();
  says: mint reverts unless the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: dependencies/@openzeppelin-contracts-5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: dependencies/@openzeppelin-contracts-5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery comes back as zero with the InvalidSignature error
  for:
  - what
- id: tozero
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 277
  has: 'return err == ECDSA.RecoverError.NoError ? recovered : address(0);'
  says: a recovery error makes _recoverSigner return zero
  for:
  - what
- id: nonzero
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 217
  has: if (newSigner == address(0)) revert InvalidSigner();
  says: the stored signer can never be set to zero
  for:
  - what
- id: setter
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 219
  has: signer = newSigner;
  says: setSigner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: setterowner
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 216
  has: function setSigner(address newSigner) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: safemint
  source: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  file: src/nft/ProtoMonkeysNFT.sol
  line: 206
  has: _safeMint(to, tokenId);
  says: the token goes to the recipient named in the pass
  for:
  - whose
- id: owner
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: owner()(address)
  is: '0xdab3429d3501f9c71c74ea457689e51465b971ac'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xdab3429d3501f9c71c74ea457689e51465b971ac'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xdab3429d3501f9c71c74ea457689e51465b971ac'
  is: 3
  says: the owner has sent 3 transactions
  for:
  - action
  - justification
- id: ownernoncethen
  nonce: '0xdab3429d3501f9c71c74ea457689e51465b971ac'
  is: 3
  at: 24436400
  says: the owner had already sent its 3 transactions by block 24,436,400
  for:
  - notes
- id: create1
  code: '0x70114ff7ce72cda56e1f2bf189540499f062646c'
  is: empty
  says: the address the owner's nonce 1 would create holds no code
  for:
  - notes
- id: create2
  code: '0x15ee4b0ce333d0931b11cb52ab79d6f1abccac76'
  is: empty
  says: the address the owner's nonce 2 would create holds no code
  for:
  - notes
- id: signer
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: signer()(address)
  is: '0xff0942e9ab590d84f9a679c811d740571ec96e3e'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xff0942e9ab590d84f9a679c811d740571ec96e3e'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xff0942e9ab590d84f9a679c811d740571ec96e3e'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: available
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: availableSupply()(uint256)
  is: '92'
  says: 92 tokens remain to mint
  for:
  - what
- id: maxsupply
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: MAX_SUPPLY()(uint256)
  is: '100'
  says: the collection has 100 tokens
  for:
  - what
- id: minted
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: totalMinted()(uint96)
  is: '8'
  says: 8 tokens are minted at the block
  for:
  - what
- id: mintedthen
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: totalMinted()(uint96)
  is: '8'
  at: 24436400
  says: 8 tokens were already minted at block 24,436,400
  for:
  - what
- id: holder
  call: '0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204'
  fn: ownerOf(uint256)(address)
  args:
  - '45'
  is: '0xde2dbf2252e4d08d3abf655736fe22644c8cb779'
  says: token 45 belongs to a user account
  for:
  - whose
- id: holdercode
  code: '0xde2dbf2252e4d08d3abf655736fe22644c8cb779'
  is: delegation
  says: that holder's account holds an EIP-7702 delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0c4846a0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProtoMonkeysNFT: mint accepts only a pass signed by the stored signer 0xff09 (no code); a failed
    recovery returns zero, and the signer can never be zero, so mint reverts InvalidSignature. The owner (EOA, nonce
    3) can setSigner first. Live: 92 of 100 left, no pause; totalMinted has been 8 since block 24,436,400. Holds
    0 ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified mint guards and pinned reads establish a live signer-only mint with 92 remaining; recovery rejects real-code signers under EIP-8151, and onlyOwner setSigner permits rotation; no duplicate."
  claims: "8b4fd3693c1397aa7ada93d8dfdc697530c9807b8895c832f8b365ae72b54ac8"
related: []
---

## What happens

ProtoMonkeys mints an NFT only with a pass signed by one stored signer key; 92 of 100 tokens remain. No token was minted after block 24,436,400. If the signer's account takes real code, every pass is refused; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x0c4846a0918fb8648ba150d3e7cb9ef9acdaa204#code) reverts unless ECDSA recovers the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

mint (lines 148-208) checks the recipient, the supply, the deadline, the nonce and one mint per address, then recovers the signer of the eth-signed hash of (to, deadline, nonce, chain id, this address) through OpenZeppelin 5.4 tryRecover, which calls ecrecover. Under EIP-8151 a signer with real code recovers as zero; tryRecover then returns zero with InvalidSignature, _recoverSigner returns zero (line 277), and mint reverts with InvalidSignature (line 173), because the stored signer can never be zero (lines 123 and 217). At the block the signer is 0xff09...6e3e, an account with no code and nonce 0; setSigner (onlyOwner, lines 216-220) replaces it, and the owner 0xdab3...71ac is an account with no code that has sent 3 transactions. Nothing pauses mint: 8 tokens are minted, 92 remain, and the count was already 8 at block 24,436,400. Minted tokens go to the users named in the passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _recoverSigner (lines 267-297) only runs ECDSA recovery.
- Ruled out: path closed for good: the signer is set to an account with no code and the owner is a live account, so passes can still be signed and the key replaced.
- Ruled out: a direct path: mint is the only function that mints (line 206); the owner has no mint of its own.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the recipient's account: a recipient with code is not checked by signature; token 45 belongs to an account holding an EIP-7702 delegation.
- Ruled out: a later deployment by the owner: its account sent no transaction after block 24,436,400, and the addresses its nonces 1 and 2 would create hold no code.
- Ruled out: the row names 2 copies, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
