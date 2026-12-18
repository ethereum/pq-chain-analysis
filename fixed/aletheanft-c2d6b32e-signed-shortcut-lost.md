---
id: aletheanft-c2d6b32e-signed-shortcut-lost
format: 2
title: Revenants NFT holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approvals
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  name: AletheaNFT
  code: verified
  code_url: https://etherscan.io/address/0xc2d6b32e533e7a8da404abb13790a5a2f606ad75#code
  copies: 7
  family: dbf1176ee51c253c077cf432ada13328
  upgradeable: 'no'
  admin: '0xb0eeba3fc42c582cc5d3acf96acb826ea5db5d9a'
value:
  usd: 29291
  basis: held
activity:
  txs_90d: 104
impact: liveness
action: Tell holders that permit and permitForAll stop once their account takes real code; approve and setApprovalForAll
  keep working.
evidence_level: source
checks:
- id: permit-check
  source: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  file: contracts/token/TinyERC721.sol
  lines:
  - 754
  - 767
  has: require(signer == _owner, "invalid signature");
  says: permit recovers the signer and requires it to be the holder
  for:
  - action
  - evidence-1
  - what
- id: permitall-check
  source: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  file: contracts/token/TinyERC721.sol
  lines:
  - 802
  - 815
  has: require(signer == _owner, "invalid signature");
  says: permitForAll recovers the signer and requires it to be the holder
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  file: contracts/token/TinyERC721.sol
  line: 834
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  file: contracts/token/TinyERC721.sol
  lines:
  - 625
  - 628
  has: __approve(msg.sender, _approved, _tokenId);
  says: approve lets the holder approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  file: contracts/token/TinyERC721.sol
  lines:
  - 669
  - 672
  has: __approveForAll(msg.sender, _operator, _approved);
  says: setApprovalForAll lets the holder approve an operator directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: features
  call: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  fn: isFeatureEnabled(uint256)(bool)
  args:
  - 1536
  is: true
  says: permit and permitForAll features are both enabled at the block
  for:
  - what
- id: no-1271
  bytecode: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: nft-name
  call: '0xc2d6b32e533e7a8da404abb13790a5a2f606ad75'
  fn: name()(string)
  is: Revenants by Alethea AI
  says: the NFT's own name, which the title uses
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2d6b32e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AletheaNFT (verified), the Revenants collection: permit and permitForAll, both switched on at
    the block, set approvals on a signature that ECDSA recovers and that must equal the holder, with no ERC-1271
    path; approve and setApprovalForAll stay open. A holder whose account takes real code loses only the signed
    approvals: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. 104 calls in 90 days. whose
    the WETH held is stays open; no team is named (only an explorer label). The refuter agreed. The reader added
    a check of the NFT''s own name, which the title uses.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/permitForAll require ECDSA.recover == _owner (TinyERC721.sol:754-834), both features on at the block, no 1271; approve/setApprovalForAll (625, 669) stay direct"
  claims: "052f848e6d21a49a9961608e6745b0b9f5070ecd2e5ab76c6805862a4b8248d6"
related: []
---

## What happens

This NFT lets a holder approve a spender by signature (permit, permitForAll); both are on at the block. The signer is recovered with ECDSA and must equal the holder, so a holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working, and direct approvals still do.

## Evidence

- [permit and permitForAll](https://etherscan.io/address/0xc2d6b32e533e7a8da404abb13790a5a2f606ad75#code) recover the signer with ECDSA and require it to be the holder; there is no ERC-1271 path.
- [approve and setApprovalForAll](https://etherscan.io/address/0xc2d6b32e533e7a8da404abb13790a5a2f606ad75#code) let the holder approve directly from its own account.

## Reviewer notes

### Mechanism

permit (TinyERC721.sol 754-767) and permitForAll (802-815) require FEATURE_PERMITS (0x200) / FEATURE_OPERATOR_PERMITS (0x400), derive the signer via __deriveSigner -> ECDSA.recover (line 834; ecrecover at ECDSA.sol 93) and require signer == _owner. features() is 0xffff at the block, so both are on. approve (625) and setApprovalForAll (669) take msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none in the source or bytecode.
- Ruled out: a rated effect: no fixed gas to the precompile (ECDSA.recover uses the ecrecover builtin), and a holder can always approve directly.
- Ruled out: the WETH this address holds is not reachable through permit; it does not change this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
