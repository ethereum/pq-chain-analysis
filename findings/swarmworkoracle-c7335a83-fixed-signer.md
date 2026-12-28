---
id: swarmworkoracle-c7335a83-fixed-signer
format: 2
title: 'SwarmWorkOracle: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, task owners lose the attestation and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  name: SwarmWorkOracle
  code: verified
  code_url: https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  file: src/SwarmFeed.sol
  line: 273
  has: if (_recover(digest, sig) != attester) revert InvalidSignature();
  says: submitAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  file: src/SwarmFeed.sol
  line: 225
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: A signer fixed at deployment is 0x5598aa9146215bc13eb26f2c692ad1461fd32982 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  file: "src/SwarmFeed.sol"
  line: 263
  has: "if (relayer != address(0) && msg.sender != relayer) revert UnauthorizedRelayer();"
  says: "submitAttestation acts for its sender: task owners send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Task owners bring the key's signature and lose the attestation; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "de35ef56c8a2c271a1e05533852a871a8d3da77111845b63b4f6c957c22e098e"
related: []
---

## What happens

SwarmWorkOracle accepts a call to submitAttestation only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Task owners cannot make it vouch; a 7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [submitAttestation](https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code.

## Reviewer notes

### Mechanism

submitAttestation (src/SwarmFeed.sol, line 262) recovers a signer on line 273 and tests it on line 273 against a signer fixed at deployment (attester() returns 0x5598aa9146215bc13eb26f2c692ad1461fd32982). Neither isValidSignature selector is in the code, so that account is never asked. attester is written on line 225 of src/SwarmFeed.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: task owners need the key's signature and lose the attestation when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
