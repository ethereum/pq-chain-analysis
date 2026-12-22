---
id: zuzaluistanbul-46133826-fixed-signer
format: 2
title: Zuzalu Istanbul mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Every mint needs the lisaSigner key, which only the constructor sets; minters cannot make that key
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  name: ZuzaluIstanbul
  code: verified
  code_url: https://etherscan.io/address/0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca7681626e3f5542ac3806c88e5bfe916c7908cd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the lisaSigner account free of real code while mints are wanted; only a new deployment can change that
  key.
evidence_level: source
checks:
- id: recover
  source: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  file: contracts/ZuzaluIstanbul.sol
  line: 88
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  file: contracts/ZuzaluIstanbul.sol
  lines:
  - 26
  - 31
  has: ) == lisaSigner,
  says: mint requires the recovered address to equal lisaSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  file: contracts/ZuzaluIstanbul.sol
  line: 35
  has: _safeMint(msg.sender, tokenId);
  says: a passing mint gives the NFT to the caller
  for:
  - what
  - whose
- id: set-once
  source: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  file: contracts/ZuzaluIstanbul.sol
  line: 19
  has: lisaSigner = lisaSigner_;
  says: lisaSigner is assigned in the constructor, the only write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  fn: lisaSigner()(address)
  args: []
  is: '0x6ca17639104b5b06fad7a74e3315cc21eba3354f'
  says: the trusted key at the block
  for:
  - what
- id: signer-eoa
  code: '0x6ca17639104b5b06fad7a74e3315cc21eba3354f'
  is: empty
  says: the lisaSigner account has no code at the block
  for:
  - action
  - what
- id: supply
  call: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: no-1271
  bytecode: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46133826, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZuzaluIstanbul: mint requires the ECDSA signer to be lisaSigner, set only in the constructor with
    no setter (no ERC-1271); mint is free, so no party relies on a voucher with value (not PQ-15); no token minted
    yet and the signer account has no code (nonce 0). PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s
    PQ-17 ruling of 2026-12-19: minters cannot make the key vouch. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ZuzaluIstanbul: mint requires the ECDSA signer to be lisaSigner, set only in the constructor with no setter (no ERC-1271); mint is free, so no party relies on a voucher with value (not PQ-15); no token minted yet and the signer account has no code (nonce 0). PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19: minters cannot make the key vouch. Refuter agrees; no corrections."
  claims: "2af9e5e3c40b287cd2347973a4c3f1405a99a4079b0524580a5466bc554acc07"
related: []
---

## What happens

The contract mints an NFT to whoever calls mint with a signature that ECDSA recovers to the lisaSigner key. Only the constructor sets that key. If its account takes real code, every mint fails, and minters cannot make it vouch; an EIP-7702 delegation keeps working. No token was minted yet.

## Evidence

- [mint](https://etherscan.io/address/0x46133826bc15d20a8aeafa83d93d08b4da1dfcf8#code) requires the ECDSA-recovered address to equal lisaSigner, set only in the constructor.

## Reviewer notes

### Mechanism

mint(pcd, lisaSignature) (ZuzaluIstanbul.sol lines 23-38) hashes pcd, refuses a hash already minted, recovers the signer of its eth-signed hash with the ecrecover precompile (line 88) and requires it to equal lisaSigner (lines 26-31); then it mints the next token id to msg.sender (line 35). lisaSigner is assigned only in the constructor (line 19); the contract has no other write to it, and Ownable adds only transferOwnership and renounceOwnership. The code is not a proxy. Under EIP-8151 a lisaSigner account with real code makes ecrecover return nothing, so every mint reverts with Incorrect signature. Under the amended text the key's own code could vouch, but it must run first in the minter's transaction, which the minter cannot cause: the users who submit the key's signatures lose, so the amendment does not cover this contract. At the block lisaSigner is 0x6ca17639104b5b06fad7a74e3315cc21eba3354f, an account with no code and nonce 0, and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the bytecode holds neither isValidSignature selector, and mint has no other branch (lines 23-38).
- Ruled out: a setter for lisaSigner: the only assignment is line 19 in the constructor; the owner functions are Ownable's transferOwnership and renounceOwnership.
- Ruled out: an unset key that an empty recovery would match: lisaSigner is a nonzero address at the block.
- Ruled out: a direct path: no other function mints (the only _safeMint is in mint, line 35).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
