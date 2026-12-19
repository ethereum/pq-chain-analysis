---
id: nft-07b7cdd7-rotate-signer-before-migrating
format: 2
title: NFT mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the allocator account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43ef457fbc411e908c7ad84608d7f60a7f9d05fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call setAllocator with a new key before the allocator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  file: contracts/nft/NFT.sol
  line: 407
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  file: contracts/nft/NFT.sol
  line: 439
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the stored allocator
  for:
  - evidence-1
  - what
- id: setter
  source: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  file: contracts/nft/NFT.sol
  lines:
  - 91
  - 94
  has: function setAllocator(address _allocator) public onlyOwner {
  says: the owner replaces the allocator
  for:
  - action
  - justification
  - what
- id: alloc
  call: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  fn: allocator()(address)
  is: '0x23728eCe18D9E81C312a3E6121DE83601117f1b6'
  says: the allocator is set to this address
  for:
  - justification
  - what
- id: owner
  call: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  fn: owner()(address)
  is: '0x43Ef457FBc411E908C7Ad84608d7f60a7F9D05FE'
  says: the owner is a non-zero address that can call setAllocator
  for:
  - action
  - justification
  - what
- id: allowmint
  call: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  fn: allowMint()(bool)
  is: true
  says: minting is switched on at the block
  for:
  - what
- id: supply
  call: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  fn: totalSupply()(uint256)
  is: 3252
  says: 3,252 tokens exist
  for:
  - what
- id: cap
  call: '0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda'
  fn: maxSupply()(uint256)
  is: 10000
  says: the supply cap is 10,000, so there is room
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07b7cdd7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT signed mint: any buyer but the owner or an allowlisted address needs a signature from the
    stored allocator key (owner-replaceable by setAllocator); minting is on and the supply is under the cap at the
    block. PQ-17 INFORMATIONAL, was LOW. Corrected after the reviewer''s first rejection (the live state needed
    checks: allowMint, supply, cap). Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (NFT.sol 206-219) needs allowMint (true at block) and room under maxSupply (3252 of 10000); non-allowlisted callers need verifyMintSig with the allocator; no ERC-1271 path; setAllocator is owner-only."
  claims: "67e1a814eaf182108c589e70f76cab5331562270a8ecd4bf7dc46b9d05802fae"
related: []
---

## What happens

This NFT lets a buyer mint with a signature from the stored allocator key, checked with ECDSA; minting is on, under the cap. If the allocator's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setAllocator.

## Evidence

- [verifyMintSig](https://etherscan.io/address/0x07b7cdd77e18ac2b0f0a0b529f2ea86200c9ebda#code) compares the ECDSA-recovered address with the stored allocator.

## Reviewer notes

### Mechanism

mint (NFT.sol 200-232) lets the owner or an allowlisted address mint without a signature; any other caller needs verifyMintSig(allocator, ...) to pass (line 219). verifyMintSig (436-439) returns recoverSigner(...) == _signer, and recoverSigner (405-408) is a bare ecrecover with no ERC-1271 path. allocator is one stored address, set in the constructor and by setAllocator (91-94, onlyOwner). allocate uses the same check but allowAlloc is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: recoverSigner is a bare ecrecover (lines 405-408).
- Ruled out: direct path: the owner and allowlisted addresses mint without a signature (lines 211-215), so only other buyers depend on the allocator.
- Ruled out: key state: the allocator is an account with no code and nonce 0 at the block, so it is set and presumed live.
- Ruled out: no fixed gas: ecrecover is called without a gas amount, so this is not a PQ-14 case.
- Ruled out: allocate is disabled at the block (allowAlloc false).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
