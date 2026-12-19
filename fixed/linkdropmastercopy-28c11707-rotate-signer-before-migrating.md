---
id: linkdropmastercopy-28c11707-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign refuses its owner's signatures if the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28c1170754cbcae94dc53e89415bfd074d428a61'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x59ce2d26d82adc116aa9a265c3da5eb261f48b66#code
  proxy_of: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  copies: 10
  family: f17517a921619e6fe2c52bd2a88793f1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner, and remove the old one with removeSigner, before moving the owner's
  account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 869
  - 870
  has: return isLinkdropSigner[signer];
  says: a link's signer is recovered with ECDSA and must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 317
  - 318
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover, and a zero result reverts
  for:
  - evidence-1
  - what
- id: claimgate
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 1005
  - 1007
  has: '"INVALID_CLAIM_PARAMS"'
  says: claim requires checkClaimParams, which requires the signer signature
  for:
  - what
- id: add
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 703
  - 706
  has: function addSigner(address _linkdropSigner) external override payable onlyLinkdropMasterOrFactory
  says: addSigner adds a key to the signer set, for the owner or the factory
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 714
  - 717
  has: function removeSigner(address _linkdropSigner) external override onlyLinkdropMaster
  says: removeSigner drops a key from the signer set, for the owner
  for:
  - action
  - evidence-2
- id: pull
  source: '0x59ce2d26d82adc116aa9a265c3da5eb261f48b66'
  file: LinkdropMastercopy.sol
  lines:
  - 1036
  - 1042
  has: IERC20.transferFrom.selector
  says: claimed tokens are pulled from the owner's account by transferFrom
  for:
  - notes
- id: master
  call: '0x28c1170754cbcae94dc53e89415bfd074d428a61'
  fn: linkdropMaster()(address)
  is: '0x2fd5a0fa2e9c67c91f1432195e80f6298ca22505'
  says: the owner of this campaign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: issigner
  call: '0x28c1170754cbcae94dc53e89415bfd074d428a61'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x2fd5a0fa2e9c67c91f1432195e80f6298ca22505'
  is: true
  says: the owner's account is in the signer set
  for:
  - what
- id: mastercode
  code: '0x2fd5a0fa2e9c67c91f1432195e80f6298ca22505'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28c1170754cbcae94dc53e89415bfd074d428a61'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-28c11707, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header Activity: the card says 0 transactions in 90 days, but the study''s table row records
    1 call in the 90-day window (last 2026-09-04); with $0 held and truly 0 calls the AGENTS rule drops the address,
    so either the activity is wrong or the card should not exist; action: links already signed by the old key stop
    working under removeSigner or after migration alike; the card should say to let outstanding links be claimed,
    expire or be cancelled first, and that a new signer only serves new links; (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Linkdrop campaign refuses its owner''s signatures if the owner takes real code. This Linkdrop campaign
    pays a claim link only when a stored signer key signed it with ECDSA. The campaign owner''s account is one such
    signer and has no code today. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps
    working. Add a new signer key with addSigner, and remove the old one with removeSigner, before moving the owner''s
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: header Activity: the card says 0 transactions in 90 days, but the study''s table
    row records 1 call in the 90-day window (last 2026-09-04); with $0 held and truly 0 calls the AGENTS rule drops
    the address, so either the activity is wrong or the card should not exist; action: links already signed by the
    old key stop working under removeSigner or after migration alike; the card should say to let outstanding links
    be claimed, expire or be cancelled first, and that a new signer only serves new links; what happens: the contract
    is dormant ($0, no recent calls) but only a live owner could restart it;. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
related: []
---

## What happens

This Linkdrop campaign pays a claim link only when a stored signer key signed it with ECDSA. The campaign owner's account is one such signer and has no code today. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Signer check](https://etherscan.io/address/0x59ce2d26d82adc116aa9a265c3da5eb261f48b66#code): a claim needs an ECDSA signature from an address in isLinkdropSigner.
- [addSigner and removeSigner](https://etherscan.io/address/0x59ce2d26d82adc116aa9a265c3da5eb261f48b66#code) change that set; the owner can call both.

## Reviewer notes

### Mechanism

This address is a 45-byte clone that delegates to LinkdropMastercopy (0x59ce2d26...); state is the clone's own. claim calls checkClaimParams, which calls verifyLinkdropSignerSignature: it recovers the signer with ECDSA.recover (ecrecover; reverts on a zero result) and returns isLinkdropSigner[signer]. initialize sets isLinkdropSigner[linkdropMaster] = true; at the block linkdropMaster is 0x2fd5A0fA..., an account with no code, nonce 53, and a signer. addSigner (owner or factory) and removeSigner (owner) edit the set. Under EIP-8151 an account with real code recovers to nothing, so a link signed by it fails; the owner as msg.sender can still call both setters. Tokens are pulled from the owner by transferFrom (claimPattern 0), the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verifyLinkdropSignerSignature has none (lines 839-870), only isLinkdropSigner[recovered].
- Ruled out: a direct path without a signature: claim always goes through checkClaimParams (whenNotPaused); the owner's withdraw and cancel are not claims.
- Ruled out: paused, unset or closed: paused() is false, initialized is true, the owner is set and a signer at the block.
- Ruled out: other signers: the mapping cannot be listed without event logs; the card speaks only of the owner's account.
- Ruled out: the receiver signature is checked against the link key (verifyReceiverSignature), an ephemeral key of the link, not a stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
