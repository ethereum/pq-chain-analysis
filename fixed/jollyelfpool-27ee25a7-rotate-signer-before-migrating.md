---
id: jollyelfpool-27ee25a7-rotate-signer-before-migrating
format: 2
title: Prize pool's award redemptions stop if its award signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the award signer's account takes real code that answers no ERC-1271; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  name: "JollyElfPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x27ee25a764af990aade34f5c2e9ab19251b68390#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2e0c0d6082beb1c5188dcf193d622d6d6c22992"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh award signer with setAwardSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: award-check
  source: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  file: "JollyElfPool.sol"
  line: 333
  has: "} else if (!SignatureChecker.isValidSignatureNow(awardSigner, awardDigest(award), signature)) revert InvalidAward();"
  says: a prize award needs the award signer's signature, checked with SignatureChecker
  for: [what, evidence-1, notes]
- id: ecdsa-then-1271
  source: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [25, 28]
  has: "isValidERC1271SignatureNow(signer, hash, signature);"
  says: SignatureChecker 4.9 tries ECDSA, then ERC-1271
  for: [what, justification, notes]
- id: setter
  source: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  file: "JollyElfPool.sol"
  line: 114
  has: "function setAwardSigner(address next) external onlyOwner {"
  says: the owner replaces the award signer
  for: [justification, action, notes]
- id: setter-owner
  call: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  data: "0x6da74620000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe2e0c0d6082beb1c5188dcf193d622d6d6c22992"
  is: "0x"
  says: the owner's call is accepted
  for: [evidence-2, action]
- id: setter-other
  call: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  data: "0x6da74620000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: anyone else is refused
  for: [evidence-2]
- id: signer
  call: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  fn: "awardSigner()(address)"
  is: "0x08211a4534554bb9b4a97289f6386ef2be50f131"
  says: the award signer is 0x0821...f131
  for: [evidence-2]
- id: signer-code
  code: "0x08211a4534554bb9b4a97289f6386ef2be50f131"
  is: "empty"
  says: the award signer is a plain key
  for: [justification]
- id: deadline
  call: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  fn: "claimDeadline()(uint256)"
  is: "1801353600"
  says: claims stay open until 2027-01-31
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: setter-epoch
  source: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  file: JollyElfPool.sol
  line: 118
  has: "emit AwardSignerChanged(previous, next, ++signerEpoch);"
  says: setting a new award signer starts a new signer epoch
  for: [notes]
- id: both-branches
  source: "0x27ee25a764af990aade34f5c2e9ab19251b68390"
  file: JollyElfPool.sol
  line: 332
  has: "!SignatureChecker.isValidSignatureNow(awardSigner, tokenAwardDigest(award, amount), tokenSignature)) revert InvalidAward();"
  says: an ERC-20 prize's award is checked against the same award signer, so no redemption skips it
  for: [notes, what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both award branches check SignatureChecker against awardSigner (332-333: ECDSA, then ERC-1271); setAwardSigner is the owner's (114), accepted on chain."
  claims: "5d19670699f5790beadf07b3920f4b1eb99ea94c546e3028904ae2289e0f2459"
related: []
---

## What happens

This prize pool pays a prize only on an award signed by its award signer key, checked by ECDSA and then ERC-1271. If
that key's account takes real code that answers no ERC-1271, redemptions stop until the owner sets another signer.

## Evidence

- [_redeem](https://etherscan.io/address/0x27ee25a764af990aade34f5c2e9ab19251b68390#code) checks the award with OpenZeppelin's SignatureChecker against the
  award signer.
- [The pool](https://etherscan.io/address/0x27ee25a764af990aade34f5c2e9ab19251b68390#readContract) names its award signer, a plain key, an owner who can
  replace it, and claims open until 2027-01-31.

## Reviewer notes

### Mechanism

redeem, redeemTo and redeemToFor call _redeem (lines 315-349), which checks the award with
SignatureChecker.isValidSignatureNow against awardSigner (lines 332-333). SignatureChecker 4.9 tries ECDSA first and then
ERC-1271 (lines 24-29). Under EIP-8151 an award signer whose account has real code is not recovered, so its awards need
an ERC-1271 answer. setAwardSigner (line 114) is the owner's and starts a new signer epoch.

### Checks

- Header facts at block 26,590,000; row 268 of the post-snapshot rows (#465, task #534), family `0x084a50a4`.
- The award signer has nonce 0; the owner is an EIP-7702 delegated account.
- A winner's own redirect signature (redeemToFor) uses the same checker; redeemTo is the winner's direct path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
