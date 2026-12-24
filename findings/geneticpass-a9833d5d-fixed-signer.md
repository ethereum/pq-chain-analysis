---
id: geneticpass-a9833d5d-fixed-signer
format: 2
title: 'GeneticPass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and can't make it vouch; nothing replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0"
  name: "GeneticPass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  file: contracts/GeneticChain721.sol
  line: 141
  has: return msgHash.recover(signature) == _signer;
  says: validateSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  file: contracts/GeneticChain721.sol
  line: 96
  has: _signer               = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  file: /contracts/GeneticChain721.sol
  line: 200
  has: require(validateHash(msgHash, msg.sender, allocation, count, nonce), "invalid hash");
  says: the signed data names the caller, so the user sends the call
  for:
  - what
  - justification
  - notes
- id: signer-slot
  storage: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  slot: 20
  is: '0x0000000000000000000000002ca4ae8aae171905ba632cf3bc932837c916cae5'
  says: the private _signer, in slot 20 as on the card's contract
  for:
  - evidence-3
  - what
- id: copy-signer-code
  code: '0x2ca4ae8aae171905ba632cf3bc932837c916cae5'
  is: empty
  says: this copy's signer account has no code
  for:
  - evidence-3
  - what
- id: copy-signer-nonce
  nonce: '0x2ca4ae8aae171905ba632cf3bc932837c916cae5'
  is: 0
  says: this copy's signer has sent 0 transactions
  for:
  - notes
- id: public-minted
  call: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  fn: publicMinted()(uint256)
  is: 1849
  says: 1,849 tokens have been minted by signature
  for:
  - what
- id: public-max
  call: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  fn: publicMax()(uint256)
  is: 4000
  says: the cap of signed mints is 4,000
  for:
  - what
- id: next-id-taken
  call: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  fn: ownerOf(uint256)(address)
  args:
  - 1285
  is: '0xcb6d20011ed3b97e57fa8f4589a239ae4cf94f7d'
  says: the next token id, totalSupply() + 1 = 1,285, already exists because burned tokens lowered the supply
  for:
  - what
- id: mint-blocked
  call: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  fn: galleryMintTo(address)()
  args:
  - '0x7171717171717171717171717171717171717171'
  from: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
  reverts_with: 'ERC721: token already minted'
  says: a mint reverts at the block, on the same id rule as the signed mint
  for:
  - what
- id: burn-frees
  call: '0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0'
  fn: burn(uint256)()
  args:
  - 1284
  from: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  is: ''
  says: one burn of token 1,284 by the burner account passes; it lowers the supply to 1,283, so the next id, 1,284, is free again
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constructor-set signer, no setter, no upgrade; the minter sends the signed mint; 1,849 of 4,000 used; mints revert now because the next id exists, and one burn reopens them, so it is dormant"
  claims: "b9a5e32a9a1cd78b329e3f206befc07be85c63bab541b6b8784880e0493a0e80"
related:
- geneticpass-1bc2f28f-fixed-signer
---

## What happens

GeneticPass mints only with the ECDSA signature of a fixed signer. If that account takes real code, mints stop. Minters can't make the key vouch; nothing replaces it. An EIP-7702 delegation still works. 1,849 of 4,000 signed mints are used. Mints are blocked until a burn frees the next id.

## Evidence

- [validateSigner](https://etherscan.io/address/0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0#code); the verified source has no function that writes it afterwards.
- This copy's signer, read from storage, is [0x2ca4...cae5](https://etherscan.io/address/0x2ca4ae8aae171905ba632cf3bc932837c916cae5), an account without code.

## Reviewer notes

### Mechanism

Same verified GeneticPass code as the card geneticpass-1bc2f28f-fixed-signer. validateSigner (GeneticChain721.sol 136-141) requires ECDSA recover to equal the private _signer, written only in the constructor (line 96); no function writes it afterwards and neither isValidSignature selector is in the code. This copy's _signer, in slot 20, is 0x2ca4ae8aae171905ba632cf3bc932837c916cae5 (no code, nonce 0). Minters send its signature and lose the mint when it is refused; they cannot make it vouch: unfixed third-party.

### Checks

- Dormant, not closed: a mint takes the id totalSupply() + 1 (GeneticChain721.sol, _mintTo). Burns lowered the supply to 1,284, and id 1,285 still exists, so every mint reverts at the block. The burner account (slot 29) can reopen it with one burn, and the owner can name another burner with setMidnightAddress.
- eth_getCode at block 26,690,000: 20,381 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee
- Sourcify for 0xa9833d5d3ff75a32709a8da2e66a7df9d2c83aa0: verified, name GeneticPass
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of geneticpass-1bc2f28f-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): mint counts and the blocked next id added.
