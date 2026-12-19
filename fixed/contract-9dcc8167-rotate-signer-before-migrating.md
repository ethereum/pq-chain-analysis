---
id: contract-9dcc8167-rotate-signer-before-migrating
format: 2
title: NFT staking pool needs its signer to rotate the key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Unstaking needs an ECDSA signature; the owner can replace the signer key, so a notice is enough.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  code: bytecode
  code_url: https://etherscan.io/address/0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a#code
  proxy_of: '0xb6926991ef1f33513b6533dc492a966846a5f47d'
  copies: 2
  family: 50f90145958b2afaf826ceab37204c00
  upgradeable: 'yes'
  admin: '0x15df15cd5f94b7ed4f6d19e1d5b934158d4ee412'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the account behind the signer key moves to real code.
evidence_level: bytecode
checks:
- id: held
  call: '0x67ce4afa08ebf2d6d1f31737cc5d54ff116205e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  is: 568
  says: the pool holds 568 CyberV NFTs
  for:
  - evidence-2
  - what
  - whose
- id: staked-user
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  fn: getUserStakedNFT(address)(uint256[])
  args:
  - '0xcd4e731de59d3987035D97Fd77db01984cD4ED27'
  is:
  - 76
  says: the pool records NFT 76 as staked by a user
  for:
  - what
  - whose
- id: unstake-sig
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  fn: unstake(uint256[],bytes)
  args:
  - - 76
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xcd4e731de59d3987035D97Fd77db01984cD4ED27'
  reverts_with: 'ECDSA: invalid signature'
  says: the staker's unstake call is refused for a bad signature
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  fn: signer()(address)
  is: '0x6288454B799CFE11447449f49a03d4578Bc18087'
  says: the stored signer key is set
  for:
  - what
- id: signer-empty
  code: '0x6288454b799cfe11447449f49a03d4578bc18087'
  is: empty
  says: the signer is an account with no code
  for:
  - what
- id: owner
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  fn: owner()(address)
  is: '0x15df15Cd5f94b7Ed4f6D19e1d5b934158d4ee412'
  says: the pool has an owner
  for:
  - what
- id: owner-empty
  nonce: '0x15df15cd5f94b7ed4f6d19e1d5b934158d4ee412'
  min: 88
  says: the owner account has sent 88 transactions, so it is live
  for:
  - what
- id: set-other
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot replace the signer
  for:
  - action
  - justification
  - what
- id: set-owner
  call: '0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a'
  from: '0x15df15Cd5f94b7Ed4f6D19e1d5b934158d4ee412'
  is: 0x
  says: the owner can replace the signer
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9dcc8167-3, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact/justification: owner can withdraw NFTs directly with an owner-only function (0x738b02d8)
    with no signature, so funds-locked is wrong; dormancy: 0 transactions in 90 days, last recovery at block 23.79M;
    the card does not state the pool is dormant (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CyberV NFT staking pool (unverified proxy-less contract, family of 2): holds 568 staked CyberV NFTs
    (balanceOf) that users stake and get back through unstake(uint256[],bytes), which needs an ECDSA signature (a
    junk signature reverts with ''ECDSA: invalid signature length''); signer() is a plain account, and all 752 recoveries
    traced up to block 23,788,291 recovered that same address; owner a plain account replaces it with setSigner:
    INFORMATIONAL PQ-17 notice, candidate (unverified; the comparison with signer() is read from the recoveries,
    not the code, and the card says so). First draft was not-affected from dust value; the second refuter found
    the NFTs and the reader sent it to a full review (the NFTs are not priced, so the tool''s 0 USD does not count
    them). Third refuter objected: (1) impact funds-locked is wrong while the owner is live and can replace the
    signer, so I changed impact to liveness; (2) dormancy not stated (header shows 0 transactions in 90 days; the
    pool holds 568 NFTs, so it is dormant but the owner and signer are live, which is in the card''s notes); (3)
    the refuter reports an owner-only function 0x738b02d8 that pulls NFTs without a signature, unchecked: the card
    makes no claim about it. Owner: the dust rule counts only ETH and priced tokens, so a contract holding unpriced
    tokens or NFTs can be dropped by it; this row was caught only because a refuter read the holdings.'
related: []
---

## What happens

This pool holds users' staked CyberV NFTs and returns them through unstake, which needs an ECDSA signature. Its stored signer key is an account with no code; if it moves to real code, its signatures stop working. The owner can replace the key with setSigner; an EIP-7702 delegation keeps working.

## Evidence

- [Unstake](https://etherscan.io/address/0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a#code) of a staked NFT with a bad signature reverts with an ECDSA error.
- [The pool](https://etherscan.io/address/0x9dcc816786aa0d6f6fc5ce7c61884211eb9f191a) holds 568 CyberV NFTs at the block.

## Reviewer notes

### Mechanism

The code is unverified (bytecode only). unstake(uint256[],bytes) first requires the caller to be the staker of each NFT, then reverts with the ECDSA library's error on a malformed or invalid signature. signer() returns a stored key; setSigner(address) reverts with Ownable for other callers and succeeds for the owner. That the recovered address is compared with signer() is read from the study's table, not from the code: all 752 recoveries up to block 23,788,291 recovered 0x6288...8087, the address signer() returns.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: a call with a 65-byte junk signature gives 'ECDSA: invalid signature', no contract path seen.
- Ruled out: Unused code: the pool holds 568 NFTs and its signer was recovered 752 times up to block 23,788,291; no call in the last 90 days, so it is dormant but the owner and signer are live.
- Ruled out: A second copy of this code exists (family of 2); it is not this card.

### Questions

- Source is unverified: confirm from the code that unstake compares the recovered address with signer(), and who holds the signer key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
