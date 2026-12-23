---
id: n2merc721-ddc197b1-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for accounts with real code; holders can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddc197b1ee3e11d14a3c62489266ea1d5a07862f'
  name: N2MERC721
  code: verified
  code_url: https://etherscan.io/address/0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657#code
  proxy_of: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  copies: 678
  family: dbcdc6407f220e22a999d6cb604cf994
  admin: '0x58a8c4ce5d252e8f02b254dcc9967f9d8380496e'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with a direct delegate call instead of a signed delegation once your account takes real code.
evidence_level: source
checks:
- id: bysig
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 118
  - 125
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 101
  - 104
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selbysig
  selector: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the signed delegation is in the code
  for:
  - what
- id: seldirect
  selector: '0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657'
  fn: delegate(address)
  says: the direct delegation is in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ddc197b1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Not on this card: mintPresale checks a constant N2M signer or the owner, a separate root issue (rotate-signer-before-migrating)
    that needs its own row; it has none in review/'
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: N2MERC721 clone (implementation 0xde9a07e5, verified; initialized): delegateBySig takes the holder''s
    ECDSA signature only (no ERC-1271), and the direct delegate(address) call stays open. Re-rated from LOW to INFORMATIONAL
    PQ-19. The refuter agreed; its second point (mintPresale checks a constant N2M signer or the owner, a separate
    root issue) is added as its own row.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show delegateBySig recovers the signer by ECDSA only and delegate(address) gives the same act by direct call, which is PQ-19; INFORMATIONAL migration notice with liveness impact and a correct action."
  claims: "3bd85f281242967b9d4bf1466c75b7ee9c2bd40a9123ea80b5aeb9e9d17317d8"
related: []
---

## What happens

This NFT collection lets a holder delegate its votes with an ECDSA signature that anyone submits. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and the direct delegate call stays open.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xde9a07e5f1eaf3236e84724e0a221ce44d7b2657#code) recovers the signer with ECDSA and delegates for it; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The address is a minimal clone of the N2MERC721 implementation, which inherits OpenZeppelin ERC721Votes. delegateBySig (VotesUpgradeable.sol, lines 109-125) recovers the signer of an EIP-712 delegation with ECDSA, uses its nonce and delegates the signer's votes. delegate (lines 101-104) delegates the caller's votes directly. Both selectors are in the implementation's code.

### Checks

- Header facts: this address alone, at block 26,438,999; 678 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig only recovers with ECDSA (lines 118-124), so a holder with real code loses it, but delegate stays open.
- Ruled out: a fixed gas amount: the recovery goes through ECDSAUpgradeable.recover with all gas.
- Ruled out: the presale mint signature (mintPresale in the library the implementation calls through its fallback) compares the signer with a constant N2M signer or the owner: a different issue, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
