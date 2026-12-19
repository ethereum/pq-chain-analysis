---
id: zerodustshop-28da0bed-rotate-signer-before-migrating
format: 2
title: "Shop orders stop if the order signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  name: "ZeroDustShop"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28da0bed6d56571329b4fcf616750d02d15e0c91#code
  proxy_of:
  copies: 2
  family: "0xc4ccff7db2f193de7757b2a5ae2234955c95f011979f43eb6db8d05299630533"
  upgradeable: "no"
  admin: "0xd0cba226e00b85a59073d4525395449c155470f2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh order signer with setSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  file: ZeroDustShop.sol
  line: 191
  has: 'if (_recover(digest(o), signature) != signer) revert BadSignature();'
  says: the buy path recovers the order's signer with ECDSA and requires it to equal the stored signer
  for: [what, evidence-1, justification]
- id: recover-impl
  source: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  file: ZeroDustShop.sol
  line: 222
  has: 'address recovered = ecrecover(hash, v, r, s);'
  says: _recover answers with ecrecover
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: buy-gates
  source: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  file: ZeroDustShop.sol
  lines: [185, 186]
  has: 'if (!accepted[o.token]) revert TokenNotAccepted();'
  says: the buy path's global guards are the pause flag and the token's acceptance
  for: [what]
- id: not-paused
  call: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  fn: paused()(bool)
  is: false
  says: the shop is not paused at the block, so the signed path runs
  for: [what]
- id: usdc-accepted
  call: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  fn: accepted(address)(bool)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: the shop accepts USDC at the block, so its guard does not block the path
  for: [what]
- id: signer-key
  call: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  fn: signer()(address)
  is: "0xe46e986c6e8c2b88a316af01fd9de397d0dbe015"
  says: the stored order signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0xe46e986c6e8c2b88a316af01fd9de397d0dbe015"
  is: empty
  says: the order signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  file: ZeroDustShop.sol
  line: 152
  has: 'function setSigner(address signer_) external onlyOwner {'
  says: setSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0x28da0bed6d56571329b4fcf616750d02d15e0c91"
  fn: owner()(address)
  is: "0xd0cba226e00b85a59073d4525395449c155470f2"
  says: the owner who can set a fresh signer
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the not-paused and USDC-accepted reads, the plain-key signer and the owner-only setter all read as the card states."
  claims: "2929475dee1810ec8111adebd14866f5f38a9986cc5a40cfd6f496a7240cdb4a"
related: []
---

## What happens

This shop fills an order only with a signature from its signer key, recovered with ECDSA. The path is live: the shop is not paused, USDC is accepted, and the signer is a plain key. If that key's account takes real code, orders stop until the owner sets another signer.

## Evidence

- [the buy path](https://etherscan.io/address/0x28da0bed6d56571329b4fcf616750d02d15e0c91#code) recovers the order's signer and requires it to equal the stored signer (line 191).
- [the contract](https://etherscan.io/address/0x28da0bed6d56571329b4fcf616750d02d15e0c91#readContract) names its signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

_buy (ZeroDustShop.sol, line 184) requires _recover(digest(o), signature) == signer (line 191); _recover ecrecovers at line 222. Its global guards are the pause flag and the token's acceptance (lines 185-186). setSigner (line 152, onlyOwner) writes it; owner() is 0xD0cb...70F2. Under EIP-8151 a signer whose account has real code is not recovered, so buys revert BadSignature.

### Checks

- Header facts at block 26,590,000; rows 642 and 643 of the post-snapshot rows (#465, task #1437), family 0xc4ccff7d; this is the family's card, copies 2.
- signer() is 0xe46E...E015, a plain key with nonce 0; the owner is a plain key.
- paused() is false and accepted(USDC) is true at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (not paused, USDC accepted, the stored signer is a plain key) and filed from checks re-run there.
