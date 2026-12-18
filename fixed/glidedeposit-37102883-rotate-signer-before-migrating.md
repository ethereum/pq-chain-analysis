---
id: glidedeposit-37102883-rotate-signer-before-migrating
format: 2
title: Deposit address allocator to replace before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allocator's account takes real code; the owner, a live account, can set a new allocator first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x37102883b77b2fef3959e7e7b87a2114cd812165"
  name: "GlideDeposit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37102883b77b2fef3959e7e7b87a2114cd812165#code
  proxy_of: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  copies: 4436
  family: "0xd9286b9e786718b35dfea960fe8391212253c94c79b8a6523254e639d96de557"
  upgradeable: "no"
  admin: "0xe20446cccbfd5f9038e747f1dea8016ecbd94ae5"
value:
  usd: 1899
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call setAllocator with a new key before the allocator's account takes real code, or make that code answer ERC-1271.
evidence_level: source
checks:
- id: execute-signed
  source: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  file: contracts/GlideDeposit.sol
  line: 84
  has: "if (!allocator.isValidSignatureNow(eip712Hash, signature)) {"
  says: execute runs a request's calls only when the stored allocator signed it
  for: [what, evidence-1]
- id: ecdsa-if-no-code
  source: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  file: solady/src/utils/SignatureCheckerLib.sol
  line: 42
  has: "if iszero(extcodesize(signer)) {"
  says: a signer with no code is checked with ecrecover
  for: [what, evidence-1]
- id: erc1271-if-code
  source: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  file: solady/src/utils/SignatureCheckerLib.sol
  line: 62
  has: "let f := shl(224, 0x1626ba7e)"
  says: a signer with code is asked through ERC-1271 isValidSignature instead
  for: [what, evidence-1, action]
- id: set-allocator
  source: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  file: contracts/GlideDeposit.sol
  line: 63
  has: "function setAllocator(address _allocator) external onlyOwner {"
  says: the owner can replace the allocator
  for: [action, justification, evidence-2]
- id: recover-owner
  source: "0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32"
  file: contracts/GlideDeposit.sol
  lines: [246, 250]
  has: "function recover("
  says: the owner can move any ETH or token balance out without a signature
  for: [notes]
- id: allocator
  call: "0x37102883b77b2fef3959e7e7b87a2114cd812165"
  fn: allocator()(address)
  is: "0xe20446cccbfd5f9038e747f1dea8016ecbd94ae5"
  says: the allocator is 0xe204...4ae5
  for: [what, evidence-2]
- id: owner
  call: "0x37102883b77b2fef3959e7e7b87a2114cd812165"
  fn: owner()(address)
  is: "0xe20446cccbfd5f9038e747f1dea8016ecbd94ae5"
  says: the owner is the same account
  for: [action, justification, evidence-2]
- id: allocator-code
  code: "0xe20446cccbfd5f9038e747f1dea8016ecbd94ae5"
  is: empty
  says: the allocator has no code, so its signatures go to ecrecover today
  for: [what, justification]
- id: allocator-live
  nonce: "0xe20446cccbfd5f9038e747f1dea8016ecbd94ae5"
  min: 84000
  says: the allocator and owner is a live account that has sent over 84,000 transactions
  for: [justification]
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: execute checks the allocator through ERC-1271 once it has code; allocator and owner are one live account and recover needs no signature."
  claims: "55dd18440fc6f11ea050868d11df94c19c85dd9212900ecd3b1f7e05efd30905"
related: []
---

## What happens

This deposit address runs a batch of calls only when its allocator signed the request. An allocator whose account
takes real code is asked through ERC-1271 instead of ECDSA: unless that code answers for it, requests stop until the
owner sets a new allocator.

## Evidence

- [execute](https://etherscan.io/address/0x7474bb06a14d60ffa97b96a91aecbb77d4da3b32#code) needs the allocator's
  signature: checked with ecrecover while the allocator has no code, through ERC-1271 once it has.
- [The deposit address](https://etherscan.io/address/0x37102883b77b2fef3959e7e7b87a2114cd812165#readContract) has
  `0xe204…4ae5` as allocator and owner; the owner can replace the allocator with setAllocator.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of GlideDeposit `0x7474bb06`. execute (contracts/GlideDeposit.sol, lines 70-90)
hashes the request (EIP-712), refuses an expired or used one, and requires `allocator.isValidSignatureNow` (line 84),
Solady's SignatureCheckerLib: a signer with no code goes to ecrecover (line 42), one with code gets an ERC-1271 call
with the full signature (line 62). The allocator is stored (set by initialize, replaced by the owner's setAllocator,
line 63). If the allocator's account takes real code that does not answer ERC-1271 for its signatures, every request
is refused; nothing locks, because the owner's recover (lines 246-250) moves any balance out without a signature,
and settle runs only inside execute.

### Checks

- Header facts at block 26,590,000; 4,436 addresses created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465); this one holds the most ($1,899 in one priced token).
- The allocator and the owner are the same account, `0xe20446cc`, with no code and over 84,000 transactions.
- Ruled out: a break with nobody migrating: the check gets all remaining gas.
- The check asks an allocator with code through ERC-1271 before any ecrecover (line 42), so the notice is about
  the allocator's own code answering ERC-1271, as on the registry's other SignatureChecker signer cards.
- Ruled out: a locked balance: recover is the owner's direct path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #529, family 1 of the post-snapshot rows).
