---
id: whitelistmanager-97e94c78-rotate-signer-before-migrating
format: 2
title: 'WhitelistManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  name: WhitelistManager
  code: verified
  code_url: https://etherscan.io/address/0x97e94c785f94de64e66745811f1bb7b0193f5f80#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb11c37cec344d2017c2f45b893183558e06af08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  file: contracts/WhitelistManager.sol
  line: 122
  has: address recovered = ECDSA.recover(signHash, _signature);
  says: verifyWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  file: contracts/WhitelistManager.sol
  line: 123
  has: return recovered == oracle;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  file: contracts/WhitelistManager.sol
  line: 67
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  fn: oracle()(address)
  is: '0x7d41828fba6c181e7d18c3f7e55b25359841d15f'
  says: The signer it keeps in storage is 0x7d41828fba6c181e7d18c3f7e55b25359841d15f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7d41828fba6c181e7d18c3f7e55b25359841d15f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  fn: setRootActiveBySignature(bytes32,bytes,uint256)
  says: the code has setRootActiveBySignature, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x97e94c785f94de64e66745811f1bb7b0193f5f80'
  file: contracts/WhitelistManager.sol
  lines:
  - 108
  - 113
  has: function setRootActiveBySignature
  says: 'guard: none between the entry and the recovery'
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
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyWhitelist recovers ECDSA directly against the stored oracle with no ERC-1271 path; setOracle (onlyOwner, line 67) replaces it and the signer account has no code."
  claims: "bed0749ca5c23d294d66b5329d28655af2117026e03c7c405712a8ef7c9324ba"
related: []
---

## What happens

WhitelistManager checks an ECDSA signature in verifyWhitelist and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOracle changes the signer.

## Evidence

- [verifyWhitelist](https://etherscan.io/address/0x97e94c785f94de64e66745811f1bb7b0193f5f80#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0x97e94c785f94de64e66745811f1bb7b0193f5f80#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7d41…d15f](https://etherscan.io/address/0x7d41828fba6c181e7d18c3f7e55b25359841d15f), an account without code.

## Reviewer notes

### Mechanism

verifyWhitelist (contracts/WhitelistManager.sol, line 115) recovers a signer on line 122 and tests it on line 123 against the signer it keeps in storage (oracle() returns 0x7d41828fba6c181e7d18c3f7e55b25359841d15f). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (contracts/WhitelistManager.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through setRootActiveBySignature is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
