---
id: neutralai-54056461-rotate-signer-before-migrating
format: 2
title: 'NeutralAI: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  name: NeutralAI
  code: verified
  code_url: https://etherscan.io/address/0x540564612cd5db28d985b76088cc0c80ce144d88#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a93f5ff5f7167bdcf95fa11071e20dc51a07cb1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changesignature_admin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  file: NeutralAI.sol
  line: 557
  has: return recoverSigner(ethSignedMessageHash, signature) == signature_admin ;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  file: NeutralAI.sol
  line: 495
  has: function changesignature_admin
  says: changesignature_admin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x540564612cd5db28d985b76088cc0c80ce144d88'
  fn: signature_admin()(address)
  is: '0x1ce82b819bae03dabbb825ce82054e7aa69b5551'
  says: The signer it keeps in storage is 0x1ce82b819bae03dabbb825ce82054e7aa69b5551 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1ce82b819bae03dabbb825ce82054e7aa69b5551'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (NeutralAI.sol:557) ecrecovers against stored signature_admin, a codeless account, with no 1271 path; changesignature_admin (l.495) is callable by live admin 0x1a93\u20267cb1 (isadmin true)."
  claims: "134a7e34f93f1e531cf8b8cc29a6a27e8d6e0a9431e5db1b5ebeac0dc70782d6"
related: []
---

## What happens

NeutralAI checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changesignature_admin changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x540564612cd5db28d985b76088cc0c80ce144d88#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changesignature_admin](https://etherscan.io/address/0x540564612cd5db28d985b76088cc0c80ce144d88#code) changes the signer.
- The signer at the block is [0x1ce8…5551](https://etherscan.io/address/0x1ce82b819bae03dabbb825ce82054e7aa69b5551), an account without code.

## Reviewer notes

### Mechanism

verify (NeutralAI.sol, line 553) recovers a signer on line 557 and tests it on line 557 against the signer it keeps in storage (signature_admin() returns 0x1ce82b819bae03dabbb825ce82054e7aa69b5551). Neither isValidSignature selector is in the code, so that account is never asked. changesignature_admin (NeutralAI.sol, line 495) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
