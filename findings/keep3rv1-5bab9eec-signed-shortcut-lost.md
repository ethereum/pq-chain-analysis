---
id: keep3rv1-5bab9eec-signed-shortcut-lost
format: 2
title: Keep3rV1 token holders whose accounts take real code lose permit signing
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signing; it can still approve and delegate
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  name: Keep3rV1
  code: verified
  code_url: https://etherscan.io/address/0x5bab9eec479b1991455a89562a2cc7c274c5f95e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve and delegate directly once their accounts take real code, instead of signing
  permits.
evidence_level: source
checks:
- id: permit
  source: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  file: Keep3rV1.sol
  lines:
  - 1379
  - 1389
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: permit recovers the signer with ecrecover and requires it to equal the owner before setting the allowance
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  file: Keep3rV1.sol
  lines:
  - 607
  - 615
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig delegates the votes of whoever ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  file: Keep3rV1.sol
  lines:
  - 1362
  - 1366
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  file: Keep3rV1.sol
  lines:
  - 594
  - 596
  has: _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  file: Keep3rV1.sol
  lines:
  - 1028
  - 1031
  has: 'require(msg.sender == governance, "mint: !gov");'
  says: governance can mint new tokens to itself
  for:
  - what
- id: supply
  call: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: gov
  call: '0x5bab9eec479b1991455a89562a2cc7c274c5f95e'
  fn: governance()(address)
  is: '0x2D407dDb06311396fE14D4b49da5F0471447d45C'
  says: the governance address at the block
  for:
  - what
- id: gov-eoa
  code: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  is: empty
  says: governance is an account without code
  for:
  - what
- id: gov-nonce
  nonce: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  min: 11326
  says: governance has sent transactions, so its key is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5bab9eec, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Keep3rV1 permit and delegateBySig ECDSA-only, approve and delegate open; supply
    0, live governance can mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keep3rv1-5bab9eec-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "cc47c56cc1a339c73e087e7d46263a18746c0d992b7199090530b7490a98eeda"
related: []
---

## What happens

This Keep3rV1 token lets a holder approve a spender or delegate votes by an ECDSA signature, or by calling approve or delegate directly. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. No tokens exist here today, but its governance key can mint.

## Evidence

- [permit](https://etherscan.io/address/0x5bab9eec479b1991455a89562a2cc7c274c5f95e#code) recovers the owner with ecrecover and requires it to equal the owner; delegateBySig does the same for votes.
- [approve and delegate](https://etherscan.io/address/0x5bab9eec479b1991455a89562a2cc7c274c5f95e#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1379-1389) builds an EIP-712 digest, recovers the signer with ecrecover, requires it to be non-zero and equal to owner and the deadline not passed, then sets the allowance. delegateBySig (lines 607-615) recovers the signatory, checks its nonce and expiry, and delegates its votes. Neither has an ERC-1271 or code-size branch. approve (1362-1366) and delegate (594-596) do the same acts for msg.sender with no signature. At the block totalSupply is 0, so no holder exists yet; governance is an account with no code and 11,326 sent transactions, and mint (1028-1031) lets it mint to itself, so the signed paths can come into use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and no code-size check on the signer.
- Ruled out: a path closed for good: totalSupply is 0, but governance is a live externally owned account that can call mint.
- Ruled out: a rated issue: the signatures are checked at once by the holder's own call path, never re-checked later for another party, and the recovery is a plain ecrecover with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
