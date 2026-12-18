---
id: ffu-4259dd21-rotate-signer-before-migrating
format: 2
title: 'FFU: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  name: FFU
  code: verified
  code_url: https://etherscan.io/address/0x4259dd21b7b45e5ac66443391a6e489c9d1665b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb767864f566f97bbb4cd83a0c90b5d9050b27d19'
value:
  usd: 244
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  file: contracts/FFU.sol
  line: 75
  has: 'require(signature.length > 0 && recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "tx sender '
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  file: contracts/FFU.sol
  line: 39
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  fn: authorizedSigner()(address)
  is: '0x722fb9a301c89c84e4d7fa70d5b1825e6225edc6'
  says: The signer it keeps in storage is 0x722fb9a301c89c84e4d7fa70d5b1825e6225edc6 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x722fb9a301c89c84e4d7fa70d5b1825e6225edc6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  file: 'FFU.sol'
  line: 74
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: 'presale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: 0
  says: 'publicSaleStartTimestamp at the block: presale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  file: 'FFU.sol'
  lines: [39, 55]
  has: 'function configure('
  says: 'the owner can set new times with configure'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4259dd21b7b45e5ac66443391a6e489c9d1665b4'
  fn: 'owner()(address)'
  is: '0xb767864f566f97bbb4cd83a0c90b5d9050b27d19'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale is shut at the block (publicSaleStartTimestamp() read; FFU.sol:74); the owner can reopen it with configure (line 39); recovery against the signer, no 1271 selector."
  claims: "f05a0888df635f0b29dbdc96a51833843c04e6450b7242c3d9e39627c82480d2"
related: []
---

## What happens

FFU's presale checks the stored signer's ECDSA signature and is shut at the block: the presale window is empty, since the public sale start is zero. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presale](https://etherscan.io/address/0x4259dd21b7b45e5ac66443391a6e489c9d1665b4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure and configure](https://etherscan.io/address/0x4259dd21b7b45e5ac66443391a6e489c9d1665b4#code) change the signer and reopen presale, which is shut at the block.
- The signer at the block is [0x722f…edc6](https://etherscan.io/address/0x722fb9a301c89c84e4d7fa70d5b1825e6225edc6), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/FFU.sol, line 73) recovers a signer on line 75 and tests it on line 75 against the signer it keeps in storage (authorizedSigner() returns 0x722fb9a301c89c84e4d7fa70d5b1825e6225edc6). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/FFU.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp() is 0, so presale reverts at line 74. The owner, an account without code that has sent transactions, can set new times with configure (line 39); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
