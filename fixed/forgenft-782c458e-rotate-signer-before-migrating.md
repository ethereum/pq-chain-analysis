---
id: forgenft-782c458e-rotate-signer-before-migrating
format: 2
title: ForgeNft minting stops if its backend signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer moves its account to real code; the owner can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  name: ForgeNft
  code: verified
  code_url: https://etherscan.io/address/0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61#code
  copies: 2
  family: ca37f482108cd37e980f5a290fe096ab
  upgradeable: 'no'
  admin: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the message signer with updateSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  line: 291
  has: return ecrecover(messageHash, v, r, s) == messageSigner;
  says: the signature check compares the ecrecover result with the stored message signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  lines:
  - 215
  - 218
  has: verifySignature(contractAddress, tokenId, cid, signature)
  says: mint requires a valid signature before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  lines:
  - 146
  - 149
  has: function updateSigner(address newAddress) public onlyOwner
  says: updateSigner replaces messageSigner and only the owner can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  line: 214
  has: validate signature was generated and signed by our backend
  says: the code calls the signer the team's own backend
  for:
  - action
  - justification
- id: owner
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: owner()(address)
  is: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  says: the owner that can call updateSigner and setMintWindow
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  is: 102
  says: the owner account has sent 102 transactions at the block
  for:
  - notes
- id: signer
  storage: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  slot: 12
  is: '0x0000000000000000000000005e599ca49a4fdfc0237b7185df31bdca9244e6e0'
  says: the stored message signer is 0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0
  for:
  - evidence-2
  - justification
- id: signercode
  code: '0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0'
  is: 0
  says: the signer account has sent no transactions
  for:
  - notes
- id: supply
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
- id: paused
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - evidence-3
- id: window
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  lines:
  - 82
  - 89
  has: uint256 feeAmount, address inputCurrency ) public onlyOwner
  says: setMintWindow sets a collection's mint window and only the owner can call it
  for:
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 still recovers a signer whose account holds only an EIP-7702 delegation
  for:
  - what
- id: mint-requires
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  lines:
  - 215
  - 218
  has: verifySignature(contractAddress, tokenId, cid, signature)
  says: mint requires verifySignature for every caller
  for:
  - what
- id: update-signer
  source: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  file: contracts/Forge.sol
  lines:
  - 146
  - 149
  has: function updateSigner(address newAddress) public onlyOwner
  says: updateSigner replaces the stored message signer and only the owner can call it
  for:
  - what
- id: owner-call
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: owner()(address)
  is: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  says: owner() returns the owner at the block
  for:
  - what
- id: owner-code
  code: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  min: 1
  says: the owner has sent transactions and is not a dead address
  for:
  - what
- id: signer-slot
  storage: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  slot: 12
  is: '0x0000000000000000000000005e599ca49a4fdfc0237b7185df31bdca9244e6e0'
  says: storage slot 12 holds the stored message signer
  for:
  - notes
- id: signer-code
  code: '0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - notes
- id: mint-reverts
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: mint(address,address,uint256,string,uint256,bytes)
  args:
  - '0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - ''
  - 1
  - 0x
  reverts_with: Minting has closed
  says: mint reverts at the mint window guard for a collection with no window set
  for:
  - evidence-3
  - what
- id: window-zero
  call: '0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61'
  fn: getMintWindow(address)((uint256,uint256,uint256,uint256,address))
  args:
  - '0x000000000000000000000000000000000000dead'
  is:
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: getMintWindow returns no active window at the block for a collection with no window
  for:
  - evidence-3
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
- who: r-782c458e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: at the block the signed path is dormant, not merely waiting on the signer: no mint window
    has ever been set (the owner''s post-deployment transactions, nonces 91-101, never call this contract; getMintWindow
    returns zeros and mint reverts ''Minting has closed''), so calling updateSigner alone does not make minting
    work; the card should say the owner must also call setMintWindow.; what-3/evidence-3: the card says total supply
    is 0 and ''Minting is not paused'' but does not state the dormancy: n (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: ForgeNft 0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61 gates mint on ecrecover
    == messageSigner (Forge.sol 291), stored in slot 12 (0x5e599c...e6e0, no code); updateSigner (146-149) and setMintWindow
    (82-119) are onlyOwner and the owner 0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19 (no code, nonce 102) can call
    them. The signed path is not active at the block: no mint window is set (getMintWindow returns zeros) and mint
    reverts ''Minting has closed''; total supply is 0. Resolved the refuter''s objections: What happens and the
    evidence now state the dormancy (no mint window is set, mint reverts until the owner calls setMintWindow) and
    that updateSigner alone does not make minting work.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint gates on ecrecover==messageSigner (Forge.sol:291), updateSigner/setMintWindow are onlyOwner; checks show no window set and mint reverting \"Minting has closed\"."
  claims: "634e8ec728f3b55f26416467de0d6d8438567fc289b375a72145a0cf7c06e362"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint gates on ecrecover==messageSigner (Forge.sol:291), updateSigner/setMintWindow are onlyOwner; checks show no window set and mint reverting \"Minting has closed\"."
  claims: "634e8ec728f3b55f26416467de0d6d8438567fc289b375a72145a0cf7c06e362"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint gates on ecrecover==messageSigner (Forge.sol:291), updateSigner/setMintWindow onlyOwner; card states the path is dormant (no window set, mint reverts) \u2014 every check ok."
  claims: "bcd4f5c537f0217bc2def58966af09d43605151ee1246901b5ed4a96e0aa7423"
related: []
---

## What happens

ForgeNft mints only when a signature recovers to its stored message signer. If that signer's account takes real code, minting fails until the owner calls updateSigner (EIP-7702 delegations work). The path is not active at the block: no mint window is set; the owner opens one with setMintWindow.

## Evidence

- [mint](https://etherscan.io/address/0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61#code) checks the ECDSA recovery against the stored message signer; [updateSigner](https://etherscan.io/address/0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61#code) replaces it.
- The stored signer [0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0](https://etherscan.io/address/0x5e599ca49a4fdfc0237b7185df31bdca9244e6e0) has no code; the owner is [0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19](https://etherscan.io/address/0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19).
- No mint window is set and mint reverts "Minting has closed"; total supply is 0 ([code](https://etherscan.io/address/0x782c458e12f4e4bbf5e7142ec96ca6c2add72f61#code)).

## Reviewer notes

### Mechanism

mint (Forge.sol 160-223) requires verifySignature(contractAddress, tokenId, cid, signature) at 215-218 before _safeMint. verifySignature (269-292) splits the 65-byte signature, builds keccak256(abi.encode(contractAddress, tokenId, cid)) with the Ethereum signed-message prefix, and returns ecrecover(messageHash, v, r, s) == messageSigner (291). There is no ERC-1271 check and no other caller of verifySignature. messageSigner is declared with the default 0x5e599CA49A4fDFc0237b7185DF31bDCa9244E6E0 (55) and is held in storage slot 12 at the block; updateSigner(newAddress) (146-149) is onlyOwner and writes it. The owner at the block is 0x7a0132fedf5a3c543bcdee38ba2f085d0f5c6d19, an EOA with nonce 102. mint also needs a mint window for the collection, set by the owner through setMintWindow (82-119), and reverts while paused; paused() is false and totalSupply() is 0 at the block, and no mint window is set (getMintWindow returns zeros), so mint reverts "Minting has closed" until the owner calls setMintWindow. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so the comparison fails for every signature until updateSigner stores a signer whose account has no real code; an account holding only an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only compares ecrecover with messageSigner (269-292).
- Ruled out: a direct mint path without a signature: mint is the only function calling verifySignature, and it requires the result (215-218).
- Ruled out: a closed or dormant path: the path is not active at the block (no mint window is set, getMintWindow returns zeros, mint reverts "Minting has closed"), and the live owner (EOA, nonce 102) can open one at any time with setMintWindow (onlyOwner, 82-89).
- Ruled out: a fixed gas amount on the recovery: ecrecover is called directly at line 291 with the remaining gas, not through a capped call.
- Ruled out: a signature another party already holds and acts on: the minter supplies the signature in its own call, so nothing breaks until the signer's account moves to real code.
- Ruled out: a fixed or immutable signer: messageSigner is storage slot 12 and updateSigner replaces it.
- Ruled out: the signer account already having code: its code at the block is empty and it has sent no transaction; a key that has never sent a transaction is presumed live.
- Ruled out: another address running this code: this address is not a proxy and is the one this card describes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
