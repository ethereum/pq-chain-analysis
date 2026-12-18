---
id: contract-dcccc9fe-rotate-signer-before-migrating
format: 2
title: "The account's ERC-1271 signatures stop if its owner key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner is fixed once initialize ran.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xc1fffcc6cf0ab72f4bec3a54845031728d73da87"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move the account to delegate code with a replaceable owner before the owner key's account takes real code."
evidence_level: bytecode
checks:
- id: delegation
  code: "0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a"
  is: delegation
  target: "0x2e2bae80771e8cf332e2d3bfd14f6e23f87b08c7"
  says: the account delegates to that EIP-7702 code at the block
  for: [what, evidence-1, action]
- id: selector-1271
  bytecode: "0x2e2bae80771e8cf332e2d3bfd14f6e23f87b08c7"
  has: 1626ba7e
  says: the delegate implements ERC-1271 isValidSignature
  for: [what, evidence-1]
- id: already-init
  call: "0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a"
  fn: initialize(address,bytes)
  args: ["0x0000000000000000000000000000000000000001", "0x"]
  from: "0x0000000000000000000000000000000000000009"
  reverts_with: "0x0dc149f0"
  says: initialize reverts with the AlreadyInitialized error (0x0dc149f0) at the block, so the owner cannot be replaced
  for: [what, evidence-1, justification]
- id: typehash
  bytecode: "0x2e2bae80771e8cf332e2d3bfd14f6e23f87b08c7"
  has: df8574f2825c6ee85b59f560077aeea74a9bc872d7958c99463cc7dfeab3d73a
  says: the delegate carries the EIP-712 typehash of the struct its second signature check digests
  for: [what, evidence-1]
- id: magic
  bytecode: "0x2e2bae80771e8cf332e2d3bfd14f6e23f87b08c7"
  has: 7739773977397739773977397739773977397739773977397739773977397739
  says: the delegate carries the fixed magic constant its signature path compares against
  for: [what, evidence-1]
- id: owner-key
  call: "0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a"
  fn: owner()(address)
  is: "0xc1fffcc6cf0ab72f4bec3a54845031728d73da87"
  says: the stored owner at the block
  for: [what, evidence-2]
- id: owner-plain
  code: "0xc1fffcc6cf0ab72f4bec3a54845031728d73da87"
  is: empty
  says: the owner's account holds no code, so ecrecover answers for it today
  for: [what]
- id: owner-nonce
  nonce: "0xc1fffcc6cf0ab72f4bec3a54845031728d73da87"
  min: 70
  says: the owner key has sent 70 transactions, so it is a live key
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the delegation, the 1271 selector and constants, the plain-key owner with nonce 70 and the AlreadyInitialized revert all read as the card states."
  claims: "38d671c77078a581bdaa8b5baebef72a38625def4f4b87e22d88cf56dd48ec50"
related: []
---

## What happens

This account delegates to EIP-7702 code that checks its ERC-1271 signatures against a stored owner. The path is live: the delegate is set and the owner is a plain key. If the owner's account takes real code, its ERC-1271 signatures stop validating; that owner was set once and nothing replaces it.

## Evidence

- [the delegate's code](https://etherscan.io/address/0x2e2bae80771e8cf332e2d3bfd14f6e23f87b08c7#code) loads the stored owner (0x8fa-0x909) and recovers the signature (0xc25); initialize writes the owner once (0x490).
- [the account](https://etherscan.io/address/0xdcccc9fe03f1bf43e5d70de93c6c7402dccc302a#readContract) delegates to that code, names its owner, a plain key, and refuses a second initialize.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x2e2bae80 (0xef0100 followed by that address at the block). In the delegate, isValidSignature (0x1626ba7e) reads the owner from the namespaced slot 0xcefbf1ce...4900 (0x8fa-0x909) and recovers the signature with ecrecover at 0xc25. The second check (0x65c-0x6bf) recomputes an EIP-712 digest (0x1901 domain build at 0x8a9) over a struct that includes the masked owner and recovers again; both paths recover with ecrecover against the stored owner, so both fail together under EIP-8151, and nothing in the delegate reads the owner's account code (no CALL or EXTCODESIZE to it). initialize (0xd1f57894) requires the signature to recover to ADDRESS (0x44a-0x456), refuses when the owner is set (0x382-0x39f, AlreadyInitialized), and writes the owner once (0x490). No other function writes that slot; the owner getter (0x140) and withdrawETH (0x50a) read it. Under EIP-8151 a signer whose account has real code is not recovered, so the account's ERC-1271 validation fails once its owner's key takes code, and nothing replaces the owner.

### Checks

- Header facts at block 26,590,000; row 675 of the post-snapshot rows (#465, task #1437), family 0xd95f0a52. The row's address is the delegate 0x2e2bae80, which refuses to run at its own address (NotDelegated, 0x9ccd6d76); the account in use is 0xdcccc9fe.
- owner() is 0xc1FF...dA87, a plain key with nonce 70; the account holds 0 ETH.
- initialize reverts AlreadyInitialized (0x0dc149f0) for a foreign caller.
- The second check was read from the delegate's disassembly at the block: it digests the struct with the masked owner and recovers against the stored owner, like the first path.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode at the block (task #1437).
- 2026-12-11: read the path state at the block (the account delegates to the code, the stored owner is a plain key with nonce 70) and read the second signature check from the disassembly; both recovery paths compare against the stored owner and nothing replaces it, so the open question is answered.
