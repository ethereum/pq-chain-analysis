---
id: therocks-468cea4a-rotate-signer-before-migrating
format: 2
title: 'TheRocks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'mintOpen is off. If the owner turns it on, a signer with real code breaks mint; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  name: TheRocks
  code: verified
  code_url: https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd479986d4ba2140b4e60b82cb939413925b3824'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 76
  has: if (digest.recover(sig) != trustedSigner) revert BadSignature();
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 109
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  fn: trustedSigner()(address)
  is: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
  says: The signer it keeps in storage is 0x9f93e53d34f4db0f35edafb811fbee41afae799e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 66
  has: 'if (!mintOpen) revert MintClosed();'
  says: 'mint requires mintOpen before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  fn: 'mintOpen()(bool)'
  is: false
  says: 'mintOpen is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 104
  has: 'function setMintOpen(bool open) external onlyOwner {'
  says: 'Only the owner can turn mintOpen back on with setMintOpen'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  fn: 'owner()(address)'
  is: '0xcd479986d4ba2140b4e60b82cb939413925b3824'
  says: 'The owner can turn the switch on and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xcd479986d4ba2140b4e60b82cb939413925b3824'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xcd479986d4ba2140b4e60b82cb939413925b3824'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setMintOpen'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (src/TheRocks.sol:76) checks the ECDSA signer against stored trustedSigner 0x9f93\u2026799e (no code), with no 1271 path; the owner-only setTrustedSigner (line 109) can replace it."
  claims: "1852de5edbe7316f3159e7195280cf71b02dad6ab065c8aff675bd7977501ad5"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs mintOpen (false); owner's setMintOpen reopens, setTrustedSigner rotates; signer 0x9f93 has no code; no 1271"
  claims: "99d6152ac7de2d0d79071e5cf92d02f06385f7d61aacce4976dac49bea1a4d59"
related: []
---

## What happens

TheRocks's mint is dormant: mintOpen is off. The owner can turn it on with setMintOpen; then calls need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code) requires mintOpen, then checks an ECDSA signature against the stored signer.
- [setMintOpen](https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code) turns mintOpen back on; only the owner can call it.
- mintOpen is off at the block; the owner is [0xcd47…3824](https://etherscan.io/address/0xcd479986d4ba2140b4e60b82cb939413925b3824), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

mint (src/TheRocks.sol, line 62) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage (trustedSigner() returns 0x9f93e53d34f4db0f35edafb811fbee41afae799e). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (src/TheRocks.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintOpen is off at the block and mint (line 66) requires it. The owner, an account without code that has sent transactions, can turn it on with setMintOpen (line 104); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states mintOpen off at the block and how it reopens; migration notice and rating stand.
