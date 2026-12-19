---
id: linkdropmastercopy-4d87bc56-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign stops paying claims if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer's account takes real code; its master can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d87bc56090ab96923a8a940fa5703a5811a1ba1'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e#code
  proxy_of: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  copies: 195
  family: cf9048e884950e5ca3d0da3543feca3a
  upgradeable: 'no'
  admin: '0xba051891b752ece3670671812486fe8dd34cc1c8'
value:
  usd: 411
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key with addSigner before the linkdrop master moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  file: LinkdropMastercopy.sol
  lines:
  - 721
  - 722
  has: return isLinkdropSigner[signer];
  says: the recovered signer must be a stored linkdrop signer
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  file: LinkdropMastercopy.sol
  lines:
  - 807
  - 819
  has: INVALID_LINKDROP_SIGNER_SIGNATURE
  says: claim parameters are refused without a valid linkdrop signer signature
  for:
  - what
- id: addsigner
  source: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  file: LinkdropMastercopy.sol
  lines:
  - 586
  - 590
  has: function addSigner(address _linkdropSigner) external payable onlyLinkdropMasterOrFactory
  says: the master or the factory can add a signer key
  for:
  - action
  - evidence-2
  - justification
- id: removesigner
  source: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  file: LinkdropMastercopy.sol
  lines:
  - 597
  - 601
  has: isLinkdropSigner[_linkdropSigner] = false;
  says: the master can remove a signer key
  for:
  - evidence-2
- id: withdraw
  source: '0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e'
  file: LinkdropMastercopy.sol
  lines:
  - 555
  - 556
  has: linkdropMaster.transfer(address(this).balance);
  says: the ETH held goes back to the linkdrop master on withdraw
  for:
  - whose
- id: master
  call: '0x4d87bc56090ab96923a8a940fa5703a5811a1ba1'
  fn: linkdropMaster()(address)
  is: '0xf256222eb43fdb2cfad1f8be72575f6b01dae295'
  says: the linkdrop master at the block
  for:
  - action
  - justification
- id: issigner
  call: '0x4d87bc56090ab96923a8a940fa5703a5811a1ba1'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0xf256222eb43fdb2cfad1f8be72575f6b01dae295'
  is: 'true'
  says: the master is a stored signer
  for:
  - what
- id: mastercode
  code: '0xf256222eb43fdb2cfad1f8be72575f6b01dae295'
  is: empty
  says: the master account has no code yet
  for:
  - action
- id: masternonce
  nonce: '0xf256222eb43fdb2cfad1f8be72575f6b01dae295'
  min: 603
  says: the master key has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d87bc56, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Linkdrop campaign (proxy of LinkdropMastercopy 0x6a86aa5d, verified): a claim pays only when
    a stored signer key signs the link; the master 0xf256...e295 (plain) can add a new key with addSigner before
    moving to real code. Re-rated from LOW to INFORMATIONAL PQ-17; dormant since 2021 but not paused; the 0.228
    ETH is the operator''s (withdraw pays the master). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: claims require a link signed by a stored signer recovered with ECDSA, the code-less master is that signer, and addSigner lets the master add a new key; INFORMATIONAL PQ-17 migration notice fits. Impact liveness holds because destroy() selfdestructs the ETH to the master, so the 2,300-gas withdraw is not the master's only exit."
  claims: "997d41e75b88f115e7d59772666a530b9843340c5c8754f2d2162a1efa2996b8"
related: []
---

## What happens

This linkdrop campaign pays a claim only when the link is signed by a stored signer key, checked with ECDSA; its master key is that signer today. If the signer's account takes real code, new links stop validating; an EIP-7702 delegation keeps working.

## Evidence

- [verifyLinkdropSignerSignature](https://etherscan.io/address/0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e#code) recovers the link's signer with ECDSA and accepts it only if it is a stored signer.
- [addSigner and removeSigner](https://etherscan.io/address/0x6a86aa5d394741b4464c785bd7bf3d4c4bd87a6e#code) let the linkdrop master change the signer keys.

## Reviewer notes

### Mechanism

claim and claimERC721 (callable only by the factory, the stored owner) call checkClaimParams, which requires verifyLinkdropSignerSignature (lines 692-723): ECDSA.recover over the link parameters, then isLinkdropSigner[signer]. initialize sets the master as a signer. addSigner (master or factory) and removeSigner (master) edit the set. At block 26438999 the master 0xf256...e295 is an account without code (nonce 603) and is a stored signer. A second recovery checks the receiver against the link key (an ephemeral key per link), not a stored key.

### Checks

- Header facts: this address alone, at block 26,438,999; 195 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifyLinkdropSignerSignature has none (lines 692-723).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin with all gas (line 313).
- Ruled out: a closed path: the contract is not paused at the block and the master is a live account; the last recoveries the study saw were in 2021 (block 11,734,463), so the campaign is dormant but can be used again.
- Ruled out: 194 other clones of this code are separate rows with their own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
