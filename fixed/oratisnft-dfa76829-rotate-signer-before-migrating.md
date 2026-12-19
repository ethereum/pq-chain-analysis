---
id: oratisnft-dfa76829-rotate-signer-before-migrating
format: 2
title: Oratis NFT mints stop if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  name: OratisNFT
  code: verified
  code_url: https://etherscan.io/address/0xdfa768291a3390939d7439b81c07e66aa3cd5517#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ee4e9f1d30589015996904c0cdab134b9870a9b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with updateSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  file: src/OratisNFT.sol
  lines:
  - 161
  - 162
  has: address hashSigner = _hashTransaction(addr, "kyc_valid").recover(_signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  file: src/OratisNFT.sol
  line: 172
  has: require(isValidSignature(recipient, signature), "HASH_FAIL");
  says: mint requires the signature check
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  file: src/OratisNFT.sol
  lines:
  - 214
  - 216
  has: function updateSigningAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  fn: owner()(address)
  is: '0x2ee4e9f1d30589015996904c0cdab134b9870a9b'
  says: the owner who can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x2ee4e9f1d30589015996904c0cdab134b9870a9b'
  is: 13
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  storage: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  slot: '0xb'
  is: '0x000000000000000000000000f7a5f7939088dbbbe9b30e939ff986f925e8da7f'
  says: the stored signing key is set
  for:
  - what
- id: signer-code
  code: '0xf7a5f7939088dbbbe9b30e939ff986f925e8da7f'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: sale
  call: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the sale is open
  for:
  - what
- id: supply
  call: '0xdfa768291a3390939d7439b81c07e66aa3cd5517'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is minted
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
- who: r-dfa76829, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OratisNFT: every mint needs an ECDSA signature recovered to one stored signing key, no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s account takes real
    code, and the owner (live, no code) can replace it with updateSigningAddress. The sale is open at the block
    with nothing minted. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (OratisNFT.sol:169-172) requires isValidSignature, which compares the ECDSA-recovered signer with signerAddress; updateSigningAddress (214-216, onlyOwner) can replace it; sale open"
  claims: "2cc1bdf0701b50ad51436d3e1a994a0075699784c0e127e00c55b092cc2eef9f"
related: []
---

## What happens

Each mint of Oratis NFT needs an ECDSA signature over the recipient from one stored signing key. The sale is open and no token is minted yet. If that key's account moves to real code, mints stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xdfa768291a3390939d7439b81c07e66aa3cd5517#code) recovers the signer with ECDSA and compares it with the stored key; mint requires it.
- [updateSigningAddress](https://etherscan.io/address/0xdfa768291a3390939d7439b81c07e66aa3cd5517#code) lets the owner replace the key.

## Reviewer notes

### Mechanism

mint (OratisNFT.sol lines 169-185) requires isPublicSaleActive, then isValidSignature(recipient, signature) (lines 160-163), which recovers with OpenZeppelin ECDSA the signer of keccak256(recipient, 'kyc_valid') as an eth-signed message and compares it with signerAddress (storage slot 11, 0xf7a5...da7f at the block, an account with no code and nonce 0). The buyer then pays 103 USDC per token. mint is the only function that mints. updateSigningAddress (lines 214-216, onlyOwner) replaces signerAddress; the owner 0x2ee4...0a9b is an account with no code and nonce 13.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature here is the contract's own view, recover has no code branch (lines 160-163).
- Ruled out: a closed path: isPublicSaleActive is true and totalSupply is 0 of 1000 at the block.
- Ruled out: a proxy or another copy: the dossier reads no proxy slots and lists no copies.
- Ruled out: a rated issue: OpenZeppelin ECDSA uses the ecrecover precompile with all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
