---
id: magnaforkv3ethereum-ffebb77f-rotate-signer-before-migrating
format: 2
title: "Root fork links stop if the root authorizer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the root authorizer's account takes real code; the owner can set another authorizer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  name: "MagnaForkV3Ethereum"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffebb77fd84af0fcdfa25b390b326b3bd9564e63#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe25d7fefa329f4c36d874fca45be696dad99d43f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh root fork authorizer with updateRootForkAuthorizer before the current key takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  file: MagnaForkV3Ethereum.sol
  line: 1694
  has: 'if (signer != rootForkAuthorizer) revert UnauthorizedRootForkLink();'
  says: the link path recovers the signature with ECDSA and requires it to equal the stored rootForkAuthorizer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: link-guards
  source: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  file: MagnaForkV3Ethereum.sol
  lines: [1676, 1678]
  has: 'if (usedRootLinkIds[linkId]) revert RootForkLinkUsed();'
  says: the link path's guards are per-link (a non-zero linkId, a deadline, single use), with no global gate
  for: [what]
- id: signer-key
  call: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  fn: rootForkAuthorizer()(address)
  is: "0x8133bf9ae139dfc7e5a7f65c58e5972a9529b0c7"
  says: the stored root fork authorizer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x8133bf9ae139dfc7e5a7f65c58e5972a9529b0c7"
  is: empty
  says: the root fork authorizer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  file: MagnaForkV3Ethereum.sol
  line: 257
  has: 'function updateRootForkAuthorizer(address newAuthorizer) external onlyOwner {'
  says: updateRootForkAuthorizer replaces the authorizer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0xffebb77fd84af0fcdfa25b390b326b3bd9564e63"
  fn: owner()(address)
  is: "0xe25d7fefa329f4c36d874fca45be696dad99d43f"
  says: the owner who can set a fresh authorizer
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the per-link guards, the plain-key authorizer and the owner-only setter all read as the card states."
  claims: "4b5b3564fd05a6162c384cc10434551a3a3ad47f4d9b6305b1833c1ac8873f9f"
related: []
---

## What happens

This fork contract accepts a root fork link only when its signature recovers to the root fork authorizer key. The path is live: the authorizer is a plain key and there is no global gate. If that key's account takes real code, root fork links stop until the owner sets another authorizer.

## Evidence

- [the link](https://etherscan.io/address/0xffebb77fd84af0fcdfa25b390b326b3bd9564e63#code) builds an EIP-712 digest and requires the recovered signer to equal rootForkAuthorizer (line 1694).
- [the contract](https://etherscan.io/address/0xffebb77fd84af0fcdfa25b390b326b3bd9564e63#readContract) names its root fork authorizer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

The root fork link path (contracts/MagnaForkV3Ethereum.sol, lines 1680-1694) hashes tierId, linkId, deadline, chainid, this address and the creator, recovers at line 1693, and requires signer == rootForkAuthorizer (line 1694). Its guards are per-link (a non-zero linkId, a deadline, single use; lines 1676-1678); there is no global gate. updateRootForkAuthorizer (line 257, onlyOwner) writes it; owner() is 0xe25D...d43f. Under EIP-8151 a signer whose account has real code is not recovered, so links revert UnauthorizedRootForkLink.

### Checks

- Header facts at block 26,590,000; row 690 of the post-snapshot rows (#465, task #1437), family 0xe2db8780.
- rootForkAuthorizer() is 0x8133...B0C7, a plain key with nonce 0; the owner is a plain key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the stored authorizer is a plain key, the path's guards are per-link only) and filed from checks re-run there.
