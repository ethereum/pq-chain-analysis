---
id: jollyelfautopool-b23833c5-rotate-signer-before-migrating
format: 2
title: Prize campaign's award signatures stop verifying if its signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer, voiding old signatures.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  name: JollyElfAutoPool
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2e0c0d6082beb1c5188dcf193d622d6d6c22992"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new awardSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  file: JollyElfAutoPool.sol
  line: 20
  has: contract JollyElfAutoPool is Ownable2Step, ReentrancyGuard, EIP712, IERC721Receiver, IERC1155Receiver
  says: the verified contract names itself JollyElfAutoPool
  for: [name]
- id: recover
  source: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  file: JollyElfAutoPool.sol
  lines: [419, 420]
  has: isValidSignatureNow(awardSigner
  says: prize claims need a signature over the award digest that verifies against the stored awardSigner, token prizes beside native ones
  for: [what, evidence-1]
- id: rekey
  source: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  file: JollyElfAutoPool.sol
  lines: [123, 127]
  has: awardSigner = next
  says: the owner replaces the signer and bumps the signer epoch, invalidating every outstanding signature
  for: [action, justification]
- id: signer
  call: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  fn: awardSigner()(address)
  is: "0x08211a4534554bb9b4a97289f6386ef2be50f131"
  says: the stored award signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x08211a4534554bb9b4a97289f6386ef2be50f131"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L450
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: start
  call: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  fn: campaignStart()(uint64)
  is: "0x000000000000000000000000000000000000000000000000000000006b0e0e00"
  says: the campaign started on 2026-12-01, before the block
  for: [what, notes]
- id: deadline
  call: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  fn: claimDeadline()(uint64)
  is: "0x000000000000000000000000000000000000000000000000000000006b5e7980"
  says: claims run until 2027-01-31, after the block, and the deadline is fixed at deployment
  for: [what, notes]
- id: ecdsa-first
  source: "0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe"
  file: SignatureChecker.sol
  lines: [24, 28]
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: the 4.9 checker tries ECDSA first and asks ERC-1271 only when ECDSA fails
  for: [what, notes]
- id: owner-code
  code: "0xe2e0c0d6082beb1c5188dcf193d622d6d6c22992"
  is: delegation
  says: the owner is an EIP-7702-delegated account, which still calls setAwardSigner under EIP-8151
  for: [justification, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _redeem checks awardSigner via OZ 4.9 SignatureChecker, ECDSA first (lines 419-420); window 2026-12-01 to 2027-01-31 spans the block; owner re-keys"
  claims: "f53bec6c73f040a42e35ffe27b289455a0f2357bd9cacfa7176e189cbd0691d5"
related: []
---

## What happens

A verified prize campaign pays prizes only against awards signed by the stored awardSigner, a plain key; claims are open until 2027-01-31. If that key's account takes real code that does not answer ERC-1271, claims stop until the owner sets a new signer.

## Evidence

- The [verified code](https://etherscan.io/address/0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe#code) verifies claims with `SignatureChecker.isValidSignatureNow(awardSigner, …)` and only the owner's setAwardSigner re-keys, bumping signerEpoch.
- `awardSigner()` reads 0x08211a45…f131, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0xb23833c54f1d0a5828c9f7e3fb8236fa1f0bc9fe)).

## Reviewer notes

### Mechanism

redeem, redeemTo and redeemToFor (lines 385-399) all reach _redeem (lines 402-420), which requires the campaign window, an unused entry and day, a committed prize and released units, then checks the award against `awardSigner` with OpenZeppelin 4.9 SignatureChecker: ECDSA first, ERC-1271 only as a fallback. A signer whose new code answers ERC-1271 for its awards keeps working; one whose code does not, stops. setAwardSigner (lines 123-128) is the owner's only re-key, and ownership cannot be renounced. The award signer has no direct function that pays a winner; the owner's emergencyWithdrawPrize retires a lot, a different act.

### Checks

- awardSigner, its code (empty), campaignStart (2026-12-01), claimDeadline (2027-01-31) and the owner's code (an EIP-7702 delegation) read at block 26,590,000, whose time is 2026-12-09.
- Sourcify exact match; signerEpoch() reads 0; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
