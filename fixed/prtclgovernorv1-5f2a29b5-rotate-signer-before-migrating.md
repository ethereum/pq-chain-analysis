---
id: prtclgovernorv1-5f2a29b5-rotate-signer-before-migrating
format: 2
title: 'PRTCLGovernorV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  name: PRTCLGovernorV1
  code: verified
  code_url: https://etherscan.io/address/0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe84b1be8848a390830d591331f67e4d56c98a19a'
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
  source: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  file: contracts/v1/governance/PRTCLGovernorV1.sol
  line: 526
  has: return block.number < _expirationBlock && whitelistSigner == messageHash.toEthSignedMessageHash().recover(_sig
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  file: contracts/v1/governance/PRTCLGovernorV1.sol
  line: 515
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1'
  fn: whitelistSigner()(address)
  is: '0x4cb2cb5555fe651586d7765bed5d6ba7debc4e81'
  says: The signer it keeps in storage is 0x4cb2cb5555fe651586d7765bed5d6ba7debc4e81 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4cb2cb5555fe651586d7765bed5d6ba7debc4e81'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (line 526) compares the ECDSA-recovered address with stored whitelistSigner 0x4cb2\u20264e81, which has no code; the owner can rotate it with setSigner (line 515); no ERC-1271 selector is present."
  claims: "51110b70789ceef48b1fadcec07f5b60252dd74cbb22df2a250fb2c2142621a1"
related: []
---

## What happens

PRTCLGovernorV1 checks an ECDSA signature in verifyAddressSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5f2a29b53b403d85b6dd6a214f97052d5f0909f1#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4cb2…4e81](https://etherscan.io/address/0x4cb2cb5555fe651586d7765bed5d6ba7debc4e81), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/v1/governance/PRTCLGovernorV1.sol, line 523) recovers a signer on line 526 and tests it on line 526 against the signer it keeps in storage (whitelistSigner() returns 0x4cb2cb5555fe651586d7765bed5d6ba7debc4e81). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/v1/governance/PRTCLGovernorV1.sol, line 515) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
