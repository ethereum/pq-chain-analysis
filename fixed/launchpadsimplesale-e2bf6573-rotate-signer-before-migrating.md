---
id: launchpadsimplesale-e2bf6573-rotate-signer-before-migrating
format: 2
title: 'LaunchpadSimpleSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  name: LaunchpadSimpleSale
  code: verified
  code_url: https://etherscan.io/address/0xe2bf6573f8ec691751b1e07b07df7231e585ca5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x987622e76633db71b3f5bbc4c6d346b58dfa27e3'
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
  source: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  file: contracts/LaunchpadSimpleSale.sol
  line: 67
  has: address recoveredSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), _signature);
  says: escrow recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  file: contracts/LaunchpadSimpleSale.sol
  line: 68
  has: if (recoveredSigner != signer || executed[hash])
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  file: contracts/LaunchpadSimpleSale.sol
  line: 50
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe2bf6573f8ec691751b1e07b07df7231e585ca5b'
  fn: signer()(address)
  is: '0xdc696672a786947228bef1e1035f632b8cb39dbc'
  says: The signer it keeps in storage is 0xdc696672a786947228bef1e1035f632b8cb39dbc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdc696672a786947228bef1e1035f632b8cb39dbc'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: escrow checks an ECDSA-recovered address against the stored signer (lines 67-68), with no ERC-1271 path; the owner can rotate it with setSigner (line 50); signer 0xdc69\u20269dbc has no code."
  claims: "4955219538ed78ed9ae44fa7922cabd1f038e5d0694a02e42e653e9021fe6df7"
related: []
---

## What happens

LaunchpadSimpleSale accepts a call to escrow only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [escrow](https://etherscan.io/address/0xe2bf6573f8ec691751b1e07b07df7231e585ca5b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xe2bf6573f8ec691751b1e07b07df7231e585ca5b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdc69…9dbc](https://etherscan.io/address/0xdc696672a786947228bef1e1035f632b8cb39dbc), an account without code.

## Reviewer notes

### Mechanism

escrow (contracts/LaunchpadSimpleSale.sol, line 54) recovers a signer on line 67 and tests it on line 68 against the signer it keeps in storage (signer() returns 0xdc696672a786947228bef1e1035f632b8cb39dbc). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/LaunchpadSimpleSale.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
