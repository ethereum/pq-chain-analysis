---
id: contract-b6f60256-rotate-signer-before-migrating
format: 2
title: NFT collection must replace its validator key before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the validator's account takes real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6f60256e54e0be8eb4754b8f4d46c62207445f0#code
  proxy_of: '0x3d12cd455f96f6f84ddedb40ae6e3dc42b26738b'
  copies: 175
  family: 7ddc257e3ad368b10f0012d787b78c55
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setValidator with a new key before the current validator's account moves to real code.
evidence_level: executed
checks:
- id: mint-real
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  data: '0x532a8521000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000041f0b57a5532e708ccc25892ead96e361f0504c03d243d442fb2ab78c060f90f0a7ac004a4b36857820c92658306fa21070d92fd3d16b3a01e9a77f8a84d8773871c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Sign
  says: lazyMint signed by a test key is rejected while the stored validator is the real one
  for:
  - evidence-1
  - justification
  - what
- id: mint-swapped
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  data: '0x532a8521000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000041f0b57a5532e708ccc25892ead96e361f0504c03d243d442fb2ab78c060f90f0a7ac004a4b36857820c92658306fa21070d92fd3d16b3a01e9a77f8a84d8773871c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
  is: 0x
  says: the same lazyMint succeeds once the validator slot holds the test key, so the signer is compared with the
    stored validator
  for:
  - evidence-1
  - justification
  - what
- id: verify-real
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  data: '0xd675d992000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ccb12a58bb4ec45f868ad81772a1228298960bb5a595f45b4f10565efb3f6e427885fb9da744045cf0d44c1519248458d9dba1db92e22760ab6b689b85a13a101c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid Sign
  says: verifySignature rejects the test signature against the real validator
  for:
  - notes
- id: slot
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  fn: getValidator()(address)
  override:
    '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
  is: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  says: slot 15 is the validator that getValidator returns
  for:
  - what
- id: validator
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  fn: getValidator()(address)
  is: '0x694e5c6c5092025644172fe2081188333960fe24'
  says: the stored validator at the block
  for:
  - what
- id: validator-eoa
  code: '0x694e5c6c5092025644172fe2081188333960fe24'
  is: empty
  says: the validator account has no code
  for:
  - notes
- id: validator-nonce
  nonce: '0x694e5c6c5092025644172fe2081188333960fe24'
  is: 0
  says: the validator key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  fn: owner()(address)
  is: '0x523dcf39fb7bef50e0a5201a3afbd3eea5524f95'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x523dcf39fb7bef50e0a5201a3afbd3eea5524f95'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x523dcf39fb7bef50e0a5201a3afbd3eea5524f95'
  min: 618
  says: the owner key has sent transactions
  for:
  - notes
- id: set-owner
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x523dcf39fb7bef50e0a5201a3afbd3eea5524f95'
  is: 0x
  says: the owner can call setValidator with a new address at the block
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x3d12cd455f96f6f84ddedb40ae6e3dc42b26738b'
  has: 1626ba7e
  absent: true
  says: the logic never asks an ERC-1271 signer
  for:
  - what
- id: supply
  call: '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6f60256e54e0be8eb4754b8f4d46c62207445f0'
  is: 0
  says: the collection holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6f60256, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-17, confirmed on executed evidence (simulated mints and setter calls on
    the deployed bytecode), which the refuter accepted as the second check for unverified code. 174 other addresses
    run this code.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by simulated calls on the deployed code: a lazyMint signed by a test key is rejected while slot 15 holds the real validator and succeeds once it holds the test key; setValidator works for the owner (a live account without code) and refuses others; the validator has no code; totalSupply and the ETH balance read 0; no ERC-1271 selector is present. Executed evidence plus the refuter's review is the second check that unverified code needs."
  claims: "87d5461f804f0f80bc0781d6761d4c403db1577e1c8813186347f70d39ac1e9b"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lazyMint reverts Invalid Sign for a test key's signature while the real validator is stored and succeeds once slot 15 holds that key, so the ECDSA-recovered signer is compared with getValidator's slot; setValidator is owner-only (Ownable revert from anyone else) with a live codeless owner (nonce 618) who can rotate the key first; the validator key is codeless and presumed live (nonce 0); 0x1626ba7e is absent from the implementation; totalSupply 0 and no ETH held"
  claims: "87d5461f804f0f80bc0781d6761d4c403db1577e1c8813186347f70d39ac1e9b"
related: []
---

## What happens

This NFT collection mints tokens through lazyMint only when the stored validator key signs the mint with ECDSA. If that key's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working. No token has been minted yet, and the collection holds no ETH.

## Evidence

- The [collection's code](https://etherscan.io/address/0xb6f60256e54e0be8eb4754b8f4d46c62207445f0#code) runs unverified logic that rejects a mint signed by any key other than the stored validator ("Invalid Sign").
- [setValidator](https://etherscan.io/address/0x3d12cd455f96f6f84ddedb40ae6e3dc42b26738b#code) replaces the validator and only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose own code has only implementation(), owner(), transferOwnership and renounceOwnership, and no upgrade function. The logic at 0x3d12cd45 (unverified, OpenZeppelin ERC721 with ECDSA) builds an EIP-712 digest of (to, tokenId, price, start, end), recovers it with the precompile and compares the result with the validator kept in slot 15 (shifted by 8 bits; the low byte is an initialized flag). On a mismatch it reverts "Invalid Sign" (batch paths: "Invalid Batch Sign"). With slot 15 replaced by the address of a test key that signed the digest, lazyMint succeeds; on a local fork it minted token 1 to the recipient. setValidator is owner-only and writes slot 15; the owner 0x523dcf39 is an EOA with nonce 618. The validator 0x694e5c6c has no code and nonce 0, so it is presumed live. The same validator is set in the implementation's own storage.

### Checks

- Header facts: this address alone, at block 26,438,999; 175 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: the final ERC-1271 selector 0x1626ba7e is absent from the logic's bytecode.
- Ruled out: an unused implementation: this address is an initialized collection (name chairman, max supply 1000) with its own owner and validator.
- Ruled out: a rated issue: the recovery is OpenZeppelin ECDSA with all gas forwarded, and no signature that another party already holds is checked later; nothing breaks unless the validator migrates.
- Ruled out: 174 other addresses run the same logic with their own owners and validators; each is its own row.
- Ruled out: a free-mint window: slot 19 sets a start time of 2023-08-01 and a quota, but no public mint function without a signature is in the selector list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
