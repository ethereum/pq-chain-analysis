---
id: sin7test-d621db9f-rotate-signer-before-migrating
format: 2
title: 'Sin7Test: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd621db9fdea911d48065e14324327b246245542c'
  name: Sin7Test
  code: verified
  code_url: https://etherscan.io/address/0xd621db9fdea911d48065e14324327b246245542c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd621db9fdea911d48065e14324327b246245542c'
  file: contracts/Sin7.sol
  line: 103
  has: ).toEthSignedMessageHash().recover(_sig);
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd621db9fdea911d48065e14324327b246245542c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd621db9fdea911d48065e14324327b246245542c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd621db9fdea911d48065e14324327b246245542c'
  file: contracts/Sin7.sol
  line: 105
  has: if (sig_recover != signer) revert InvalidSignatureError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd621db9fdea911d48065e14324327b246245542c'
  file: contracts/Sin7.sol
  line: 139
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd621db9fdea911d48065e14324327b246245542c'
  fn: signer()(address)
  is: '0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a'
  says: The signer it keeps in storage is 0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd621db9fdea911d48065e14324327b246245542c'
  file: 'Sin7.sol'
  line: 96
  has: 'if (!allowListMinting) revert AllowListMintClosedError();'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd621db9fdea911d48065e14324327b246245542c'
  fn: 'allowListMinting()(bool)'
  is: false
  says: 'allowListMinting at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd621db9fdea911d48065e14324327b246245542c'
  file: 'Sin7.sol'
  lines: [60, 61]
  has: 'function setAllowlistMintStatus() external onlyOwner { allowListMinting = !allowListMinting;'
  says: 'the owner can turn it on with setAllowlistMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd621db9fdea911d48065e14324327b246245542c'
  fn: 'owner()(address)'
  is: '0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: allowlistMint recovers with ECDSA (Sin7.sol:103) and checks against the stored signer (:105); the code has no 1271 selector; onlyOwner setSigner (:139); signer 0xbe65\u20269f3a has no code"
  claims: "d40d53ab06fdbadb49f5ddf0d943d90eb13cfc1d0f5624f516c69e803a5ed4b9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (allowListMinting() read; Sin7.sol:96); the owner can reopen it with setAllowlistMintStatus (line 60); recovery against the signer, no 1271 selector."
  claims: "ea2240fbe83760da91398dcfb32a763e9195c2575127b34b637a94b2210a105c"
related: []
---

## What happens

Sin7Test's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: allowListMinting is off. The owner can turn it on; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xd621db9fdea911d48065e14324327b246245542c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setAllowlistMintStatus](https://etherscan.io/address/0xd621db9fdea911d48065e14324327b246245542c#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0xbe65…9f3a](https://etherscan.io/address/0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/Sin7.sol, line 91) recovers a signer on line 103 and tests it on line 105 against the signer it keeps in storage (signer() returns 0xbe65debf3506ce82462ac40a692a0e8f1dda9f3a). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Sin7.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowListMinting() is false at the block, so allowlistMint reverts (line 96). The owner, an account without code that has sent transactions, can turn it on with setAllowlistMintStatus (line 60); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
