---
id: pricedata-fec50cb4-rotate-signer-before-migrating
format: 2
title: 'PriceData: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfec50cb4921f014514c65e6b451c755d09040900'
  name: PriceData
  code: verified
  code_url: https://etherscan.io/address/0xfec50cb4921f014514c65e6b451c755d09040900#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8e234cf0f4a4fe1727a90318d0892b934a598a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xfec50cb4921f014514c65e6b451c755d09040900'
  file: contracts_prod/oracle_utils/OffChainPriceOracle.sol
  line: 38
  has: address signer = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(data), signature);
  says: validate_signature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfec50cb4921f014514c65e6b451c755d09040900'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfec50cb4921f014514c65e6b451c755d09040900'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfec50cb4921f014514c65e6b451c755d09040900'
  file: contracts_prod/oracle_utils/OffChainPriceOracle.sol
  line: 39
  has: require(isAuthorizedSigner(signer), "OffChainOracle:Not authorized!");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfec50cb4921f014514c65e6b451c755d09040900'
  file: contracts_prod/PriceData.sol
  line: 157
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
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
reviews: []
related: []
---

## What happens

PriceData checks an ECDSA signature in validate_signature and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes who may sign.

## Evidence

- [validate_signature](https://etherscan.io/address/0xfec50cb4921f014514c65e6b451c755d09040900#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xfec50cb4921f014514c65e6b451c755d09040900#code) changes who may sign (through set_signer); only the owner can call it.

## Reviewer notes

### Mechanism

validate_signature (contracts_prod/oracle_utils/OffChainPriceOracle.sol, line 36) recovers a signer on line 38 and tests it on line 39 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. set_signer (contracts_prod/oracle_utils/OffChainPriceOracle.sol, line 42) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
