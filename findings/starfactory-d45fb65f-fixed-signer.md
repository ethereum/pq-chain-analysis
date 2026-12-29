---
id: starfactory-d45fb65f-fixed-signer
format: 2
title: 'StarFactory: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  name: StarFactory
  code: verified
  code_url: https://etherscan.io/address/0xd45fb65f528a12b1b5997c89c7731cc42fade083#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  file: src/StarFactory.sol
  line: 89
  has: address signer = digest.recover(signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  file: src/StarFactory.sol
  line: 90
  has: if (signer != relaySigner) revert BadSignature();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  file: src/StarFactory.sol
  line: 50
  has: relaySigner = _relaySigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  fn: relaySigner()(address)
  is: '0xf27db5f5ab45a5fd2e512b2949b7f258cf884c0e'
  says: A signer fixed at deployment is 0xf27db5f5ab45a5fd2e512b2949b7f258cf884c0e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf27db5f5ab45a5fd2e512b2949b7f258cf884c0e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xd45fb65f528a12b1b5997c89c7731cc42fade083"
  file: "src/StarFactory.sol"
  line: 78
  has: "function claim("
  says: "claim doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: claim-open
  call: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  data: '0x64b8e96d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000066f70656e6169000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000076770742d6f7373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  says: 'a claim of an existing repository with a wrong signature gets as far as the signature test (BadSignature)'
  for: [notes]
- id: repo-unclaimed
  call: '0xe9404ee73ff71760412334e0cc38acfccc9ec31f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: "that repository, openai/gpt-oss, has no owner yet"
  for: [notes]
- id: claim-lines
  source: '0xd45fb65f528a12b1b5997c89c7731cc42fade083'
  file: src/StarFactory.sol
  lines: [85, 87]
  has: 'if (curve == address(0)) revert RepoNotFound();'
  says: 'before the signature, claim asks only that the repository exists; it has no window, cap or pause'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: StarFactory.sol:50 sets relaySigner only in the constructor and line 90 requires it; claim has no window or pause and a wrong signature on an unclaimed repo reverts BadSignature"
  claims: "7c48034d261fae79722ea777f785c8d3ac18a532bba8d9e289cec6feed75e3f7"
related: []
---

## What happens

StarFactory accepts a call to claim only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [claim](https://etherscan.io/address/0xd45fb65f528a12b1b5997c89c7731cc42fade083#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xd45fb65f528a12b1b5997c89c7731cc42fade083#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xf27d…4c0e](https://etherscan.io/address/0xf27db5f5ab45a5fd2e512b2949b7f258cf884c0e), an account without code.

## Reviewer notes

### Mechanism

claim (src/StarFactory.sol, line 78) recovers a signer on line 89 and tests it on line 90 against a signer fixed at deployment (relaySigner() returns 0xf27db5f5ab45a5fd2e512b2949b7f258cf884c0e). Neither isValidSignature selector is in the code, so that account is never asked. relaySigner is written on line 50 of src/StarFactory.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: claim has no window, cap or pause. It needs a repository that exists and has no owner, and openai/gpt-oss is one at the block (checks `claim-open`, `repo-unclaimed`). No signature recovery by this address is on record; 17 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read whether the signed function can still run (#6034).
