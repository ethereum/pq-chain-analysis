---
id: collectorstakingpoolv2a-3c9e4f1d-rotate-signer-before-migrating
format: 2
title: 'CollectorStakingPoolV2a: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c9e4f1dfae58931d4e930087fd71deb4dd9e0de'
  name: CollectorStakingPoolV2a
  code: verified
  code_url: https://etherscan.io/address/0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7#code
  proxy_of: '0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7'
  copies: 2
  family: 80cb518178c2fcd5769dbd8648d5d560
  upgradeable: 'yes'
  admin: '0xa529c9e0a4ea973848ba7a335df2ddbed97daacf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7'
  file: contracts/collector-staking/CollectorStakingPoolV2a.sol
  line: 169
  has: 'return trustedSigner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", msg)),
    sigV, '
  says: signatureVerification recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7'
  file: contracts/collector-staking/CollectorStakingPoolV2a.sol
  line: 104
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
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
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 169 compares the stored trustedSigner with ecrecover, no isValidSignature selector exists, and setTrustedSigner (line 104) lets the live EOA owner rotate the signer."
  claims: "9251b4b0c35d8a94c6cbacdfbe6e9bc1aea3c605a0c9e3228abbad71c1cc0964"
related: []
---

## What happens

CollectorStakingPoolV2a checks an ECDSA signature in signatureVerification and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [signatureVerification](https://etherscan.io/address/0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0xa2b55a7fb5565ec8203a2f488b603e68c9b0d9c7#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

signatureVerification (contracts/collector-staking/CollectorStakingPoolV2a.sol, line 155) recovers a signer on line 169 and tests it on line 169 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/collector-staking/CollectorStakingPoolV2a.sol, line 104) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
