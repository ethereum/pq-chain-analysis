---
id: distributor-4e68cf62-rotate-signer-before-migrating
format: 2
title: Distributor claim signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769#code
  copies: 4
  family: 3c7f4531dbbaa881b3d33fb73970e20e
  upgradeable: 'no'
  admin: '0x1aa26c146d7c5b1cb3070428e194b865f4f2a707'
value:
  usd: 1361
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call updateAccountManager with a new signer before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: version
  source: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: v5.0.0
  says: the signature checker is OpenZeppelin 5.0.0
  for:
  - evidence-1
- id: ecdsa
  source: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 23
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is recovered with ECDSA first
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 41
  has: signer.staticcall(
  says: the signer is asked through ERC-1271 only if ECDSA does not match
  for:
  - justification
  - what
- id: claim
  source: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  file: src/Distributor.sol
  lines:
  - 92
  - 97
  has: SignatureChecker.isValidSignatureNow(
  says: claim requires a valid signature from accountManager
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  file: src/Distributor.sol
  lines:
  - 67
  - 72
  has: function updateAccountManager(
  says: the owner can replace the account manager
  for:
  - action
  - justification
  - what
- id: am
  call: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  fn: accountManager()(address)
  is: '0x6a4930ffad6ab9542db05d23865f9a02d0381be1'
  says: the stored signer
  for:
  - what
- id: amcode
  code: '0x6a4930ffad6ab9542db05d23865f9a02d0381be1'
  is: empty
  says: the signer is a plain account with no code
  for:
  - what
- id: owner
  call: '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  fn: owner()(address)
  is: '0x1aa26c146d7c5b1cb3070428e194b865f4f2a707'
  says: the owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x1aa26c146d7c5b1cb3070428e194b865f4f2a707'
  is: empty
  says: the owner is a plain account that has sent transactions
  for:
  - action
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  is: '1358793672'
  says: the contract holds about 1,358 USDC
  for:
  - what
- id: usdc-at-25-8m
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  at: 25800000
  is: '1358793672'
  says: the USDC balance was already 1,358.79 USDC at block 25,800,000
  for:
  - what
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769'
  is: '1358793672'
  says: the same balance at the pinned block, so no claim moved USDC in between
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e68cf62, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not say the contract is idle (USDC balance unchanged since block 25,800,000,
    0 transactions in 90 days); add that sentence with the same balanceOf at an earlier block (check usdc-at-25-8m)
    (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Distributor claim signer must be replaced before its account takes real code. Distributor pays a
    reward claim only if the stored account manager signed it; ECDSA is tried first, then ERC-1271. The manager
    is a plain account. If it takes real code, claims fail until the owner sets a new one. It holds 1,358 USDC,
    the same since block 25.8M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim uses SignatureChecker.isValidSignatureNow(accountManager) (Distributor.sol:92-97); owner updateAccountManager (67-72) replaces the plain-account signer; checks ok."
  claims: "a1e03046693e3365383c260e4482bc7811a202437ed6075511858d331e936a72"
related: []
---

## What happens

Distributor pays a reward claim only if the stored account manager signed it; ECDSA is tried first, then ERC-1271. The manager is a plain account. If it takes real code, claims fail until the owner sets a new one. It holds 1,358 USDC, the same since block 25.8M.

## Evidence

- [claim](https://etherscan.io/address/0x4e68cf62f2f3b30ba5a142853bc77e4873d4f769#code) checks the signature against accountManager with OpenZeppelin 5.0's SignatureChecker.

## Reviewer notes

### Mechanism

claim (Distributor.sol 86-108) requires the reward token to be in recoverableTokensBlacklist, then SignatureChecker.isValidSignatureNow(accountManager, hash, signature) (OpenZeppelin v5.0.0: ECDSA.tryRecover first, then ERC-1271 on the signer). The manager is a plain account (no code); under EIP-8151 ecrecover returns nothing once it has real code, and the ERC-1271 fallback asks the new code. updateAccountManager (67-72, onlyOwner) replaces it. The owner is a plain account with code empty. Contract is in use: its USDC balance fell from 2,322 to 1,358 between blocks 25.5M and 26.44M; no calls in the 90 days before the block. The key has never sent a transaction (nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a direct path for claimants: claim has no caller-based branch (lines 86-108).
- Ruled out: the owner pulling reward tokens out: recoverTokens refuses blacklisted tokens and USDC is one.
- Ruled out: an ERC-1271 route that avoids ECDSA: v5.0.0 tries ECDSA first, so a signer's new code is only asked after ecrecover fails.
- Ruled out: three other addresses run the same code: not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
