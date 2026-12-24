---
id: bankofkek-a934b7bf-fixed-signer
format: 2
title: KEK claims stop if the fixed claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  name: BankOfKek
  code: verified
  code_url: https://etherscan.io/address/0xa934b7bf2657ac76af2449f9eea15d6ab40031c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f7018d7e39168704bc427b43335e35fb2d62765'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Issue every remaining claim signature before the claim signer's account takes real code; the key cannot
  be replaced.
evidence_level: source
checks:
- id: recover
  source: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  file: BankOfKek.sol
  line: 133
  has: require(ecrecover(prefixedHashMessage, v, r, s) == cSigner
  says: claim accepts only a signature that recovers to cSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  file: BankOfKek.sol
  line: 104
  has: address public immutable cSigner = 0x06B417d938c3e8eD3e82c1f378A5578110097261;
  says: the signer is fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  file: BankOfKek.sol
  lines:
  - 122
  - 125
  has: kek_contract.transfer(_msgSender(), kekBalance);
  says: the owner takes the whole KEK balance after the deadline
  for:
  - justification
  - what
- id: owner
  call: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  fn: owner()(address)
  is: '0x7f7018d7e39168704bc427b43335e35fb2d62765'
  says: an owner is set at the block
  for:
  - justification
  - what
- id: deadline
  call: '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  fn: deadline()(uint256)
  is: '1682903111'
  says: the withdraw deadline passed in 2023
  for:
  - what
- id: kek
  call: '0xe62ca71c56fa13717925d7600c10b29089de2e00'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa934b7bf2657ac76af2449f9eea15d6ab40031c4'
  is: '420219717200575153010500000000000'
  says: the contract holds KEK tokens at the block
  for:
  - what
- id: signer-code
  code: '0x06b417d938c3e8ed3e82c1f378a5578110097261'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - notes
- id: "who-sends"
  source: "0xa934b7bf2657ac76af2449f9eea15d6ab40031c4"
  file: "BankOfKek.sol"
  line: 129
  has: "require(claimedBalanceOf(msg.sender) == 0, \"BankOfKek: Already claimed\");"
  says: "claim acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-a934b7bf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BankOfKek (verified): a KEK claim pays only when its signature recovers to a signer fixed in
    the code (lines 104, 133), no setter, recovered with all gas, no ERC-1271 path; claims have no deadline, and
    the owner can withdraw the tokens (the withdraw deadline passed in 2023). Re-rated from MEDIUM to INFORMATIONAL
    PQ-17; holds about 4.2e32 unpriced KEK. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (BankOfKek.sol:128-136) requires ecrecover == immutable cSigner (line 104), no setter or other user path; owner withdraw (122-126) only after deadline"
  claims: "29ffb5ca5d22c478d636bccfb7948d0807fb563ba816a8dd3d465d7d27105778"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "b022386b3fbf0141822bf2d26df3dde7961d4d2d949100ae46bf1165209ff014"
related: []
---

## What happens

BankOfKek pays KEK tokens to a caller who shows a claim signed by one signer address fixed in its code. If that signer's account takes real code, no claim passes. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. The owner can still withdraw the tokens.

## Evidence

- [claim](https://etherscan.io/address/0xa934b7bf2657ac76af2449f9eea15d6ab40031c4#code) requires the recovered address to equal the immutable cSigner.

## Reviewer notes

### Mechanism

claim (lines 128-136) hashes the caller and amount, recovers the signer with ecrecover, which gets all remaining gas, and requires it to equal cSigner, an immutable set in the code (line 104). No setter exists. withdraw (lines 122-126) lets the owner take the whole KEK balance after the deadline, which has passed. The contract holds KEK at the block; claim has no deadline check, so the path is open. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: claim uses Solidity's ecrecover, which forwards all gas (line 133).
- Ruled out: an ERC-1271 path for a signer with code: claim has none.
- Ruled out: a closed path: claim has no deadline, the contract still holds KEK, and the signer is an account with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
