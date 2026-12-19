---
id: forged00ds-66ed922c-rotate-signer-before-migrating
format: 2
title: Dormant ForgeD00ds stops minting if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the active owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  name: ForgeD00ds
  code: verified
  code_url: https://etherscan.io/address/0x66ed922cf032366e9b751063818d1265a18c3b05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: ForgeD00ds.sol
  line: 49
  has: require(ECDSA.recover(digest, signature) == trustedSigner, "Invalid signature");
  says: mint requires the ECDSA recovery of the signed digest to equal the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: safemint
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: ForgeD00ds.sol
  line: 55
  has: _safeMint(msg.sender, tokenId);
  says: the only mint call, inside mint after the signature check
  for:
  - what
- id: setsigner
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: ForgeD00ds.sol
  lines:
  - 68
  - 72
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces trustedSigner with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: counter
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: ForgeD00ds.sol
  line: 51
  has: uint256 tokenId   = _nextTokenId++;
  says: the token counter rises in mint
  for:
  - what
- id: counter2
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: ForgeD00ds.sol
  lines:
  - 81
  - 83
  has: return _nextTokenId - 1;
  says: totalMinted is the number of tokens minted
  for:
  - what
- id: ozzero
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: ozthrow
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: ecr
  source: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount
  for:
  - notes
- id: signer
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: trustedSigner()(address)
  is: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  says: the stored signer key
  for:
  - action
  - what
- id: signercode
  code: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: owner
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: owner()(address)
  is: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  says: the owner who can call setSigner
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: 761
  says: the owner has sent 761 transactions by block 26,438,999
  for:
  - justification
- id: ownernonce90
  nonce: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: 722
  at: 25790999
  says: the owner had sent 722 at block 25,790,999, so 39 in the last 90 days
  for:
  - justification
- id: ownernonce-deploy
  nonce: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: 369
  at: 24976341
  says: the owner had sent 369 transactions at the deployment block
  for:
  - justification
- id: paused
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: paused()(bool)
  is: false
  says: mint is not paused
  for:
  - what
- id: minted
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: totalMinted()(uint256)
  is: 15
  says: 15 tokens minted at block 26,438,999
  for:
  - evidence-2
  - what
- id: minted14
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: totalMinted()(uint256)
  is: 14
  at: 25326640
  says: 14 tokens minted at block 25,326,640
  for:
  - evidence-2
  - what
- id: minted15
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: totalMinted()(uint256)
  is: 15
  at: 25326641
  says: the 15th token was minted at block 25,326,641
  for:
  - evidence-2
  - what
- id: lasttx
  tx: '0xb8b119c518126eb30a680596f1c64bc9e2f571c9e93e9226e7c6b823b51d4582'
  to: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  ok: true
  says: the owner's successful mint call at block 25,326,641
  for:
  - evidence-2
- id: tok15
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: ownerOf(uint256)(address)
  args:
  - 15
  is: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  says: token 15 is held by the owner
  for:
  - evidence-2
- id: before
  code: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  is: empty
  at: 24976340
  says: no code at block 24,976,340
  for:
  - notes
- id: deployed
  code: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  is: contract
  at: 24976341
  says: the contract exists from block 24,976,341
  for:
  - notes
- id: earlier
  code: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  is: contract
  at: 24975934
  says: the other ForgeD00ds existed before this one
  for:
  - notes
- id: earlier-minted
  call: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  fn: totalMinted()(uint256)
  is: 0
  says: the earlier ForgeD00ds has minted nothing
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66ed922cf032366e9b751063818d1265a18c3b05'
  is: 0
  says: the contract holds no ETH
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
- who: r-66ed922c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ForgeD00ds 0x66ed (added in review): mint needs an ECDSA signature from the stored trustedSigner
    0xb66a (no code); the only _safeMint is inside the signed mint (PQ-17, no direct path); the owner (no code,
    39 txs in 90 days) can setSigner. Dormant: totalMinted 14 at block 25,326,640 and 15 at 25,326,641 and at the
    block; not paused. The later copy (0x09540c3c is the earlier one, nothing minted); the card corrects the note''s
    order. INFORMATIONAL, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ForgeD00ds.sol:33-55 requires the trusted signer's ECDSA signature; pinned checks confirm minting remains open and owner-controlled setSigner permits rotation; no duplicate exists."
  claims: "2d0f539d087ec2c6b5ba8b4464b41987ff97acc2a46486310a2029312908179f"
related: []
---

## What happens

ForgeD00ds mints an NFT only with an ECDSA signature from its stored signer; 15 were minted, the last at block 25,326,641, and minting stays open. If the signer's account takes real code, mint reverts until the owner sets a new signer.

## Evidence

- [mint](https://etherscan.io/address/0x66ed922cf032366e9b751063818d1265a18c3b05#code) needs ECDSA to recover the stored trustedSigner; setSigner, owner only, replaces it.
- The last mint, token 15, is the owner's signed mint at block 25,326,641 ([tx](https://etherscan.io/tx/0xb8b119c518126eb30a680596f1c64bc9e2f571c9e93e9226e7c6b823b51d4582)).

## Reviewer notes

### Mechanism

mint (lines 33-57) is whenNotPaused, requires an unexpired expiry and an unused dnaHash, builds an eth-signed digest of the caller, dnaHash, expiry, chain id and this address, and requires ECDSA.recover of it to equal trustedSigner (line 49); it then mints the next token id to the caller. No other function mints. Under EIP-8151 a signer with real code makes ecrecover return zero, and OpenZeppelin's tryRecover turns a zero recovery into ECDSAInvalidSignature(), so every mint reverts; an EIP-7702 delegation at the signer still recovers. setSigner (lines 68-72, onlyOwner) replaces the key. At block 26,438,999 paused is false, trustedSigner is 0xb66a...ed03, an account with no code and nonce 0, and the owner 0x3c8a...13ed is an account with no code whose nonce rose from 369 at deployment (block 24,976,341) and 722 at block 25,790,999 to 761. totalMinted is 14 at block 25,326,640 and 15 at 25,326,641, where the owner called mint (selector 0x631c1c5a) and succeeded, and stays 15 at the block: no mint since.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint compares only the ECDSA recovery with trustedSigner (line 49).
- Ruled out: a mint without a signature, by the owner or anyone: _safeMint is called only at line 55, inside mint.
- Ruled out: an unset key or a key already with code: trustedSigner is 0xb66a...ed03, an account with no code.
- Ruled out: a closed path: paused is false and the owner is an account with no code that sent transactions in the last 90 days.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (ECDSA line 190).
- Ruled out: the row's note calls 0x0954...4786 the later copy: it is the earlier one (code at block 24,975,934; this address has none until 24,976,341), with nothing minted, the same owner and signer; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
