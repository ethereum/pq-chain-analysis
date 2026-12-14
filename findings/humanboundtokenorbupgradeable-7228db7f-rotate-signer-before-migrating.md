---
id: humanboundtokenorbupgradeable-7228db7f-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7228db7f00bc30bd77153fb11ea937541cb92f0a'
  name: HumanBoundTokenOrbUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df#code
  proxy_of: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  copies: 2
  family: 538174e51986fb3db4e129a4d0ee075d
  upgradeable: 'yes'
  admin: '0xf1791c554ce97d6fe66c02de42f0898361f4690d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setServerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  line: 113
  has: address signer = ECDSA.recover(digest, data.serverSignature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  line: 114
  has: require(signer == serverSigner, "Invalid server signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  line: 74
  has: function setServerSigner
  says: setServerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7228db7f00bc30bd77153fb11ea937541cb92f0a'
  fn: serverSigner()(address)
  is: '0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199'
  says: The signer it keeps in storage is 0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  fn: mint((address,uint256,string,uint256,uint256,bytes))
  says: the code has mint, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df'
  file: src/HumanBoundTokenOrbUpgradeable.sol
  lines:
  - 95
  - 125
  has: function mint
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
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms mint requires the stored ECDSA signer and owner-only rotation; pinned reads confirm a code-free signer, with no global mint closure or duplicate finding."
  claims: "48e4b600b34e2870e57294ed74f3162213fc8f5c7ac27b4a2fbfc9ad10d5abf6"
related: []
---

## What happens

This contract accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setServerSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setServerSigner](https://etherscan.io/address/0x7fb29be1180b5e7a3a12fc0389521b8b2f0550df#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2ef2…5199](https://etherscan.io/address/0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199), an account without code.

## Reviewer notes

### Mechanism

mint (src/HumanBoundTokenOrbUpgradeable.sol, line 95) recovers a signer on line 113 and tests it on line 114 against the signer it keeps in storage (serverSigner() returns 0x2ef2e81f3e31f28d9ac494f8c572aaa338c15199). Neither isValidSignature selector is in the code, so that account is never asked. setServerSigner (src/HumanBoundTokenOrbUpgradeable.sol, line 74) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through mint is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
