---
id: acrocalpysemarketplace-84a719d6-rotate-signer-before-migrating
format: 2
title: 'AcrocalpyseMarketplace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  name: AcrocalpyseMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x84a719d61e6cdadf0ca9d975f3092cde6825adcb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fa9751387901323d58547cc6079388081a495e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  file: contracts/AcrocalpyseMarketplace.sol
  line: 75
  has: require(ECDSA.recover(hash, signature) == signerAddress, "Invalid Access");
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  file: contracts/AcrocalpyseMarketplace.sol
  line: 189
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x84a719d61e6cdadf0ca9d975f3092cde6825adcb'
  fn: signerAddress()(address)
  is: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  says: The signer it keeps in storage is 0xa8e29a2566a9f7c485955b3267352663e6db854f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy line 75 checks ECDSA.recover against the stored signerAddress, which has no code; no 1271 selector; owner-only setSignerAddress (line 189) and the owner is a live EOA (nonce 12)."
  claims: "827ebb82e741c56a3dfd98c5af0f1223115f574ac1fefa823c7d1046325b7105"
related: []
---

## What happens

AcrocalpyseMarketplace accepts a call to buy only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [buy](https://etherscan.io/address/0x84a719d61e6cdadf0ca9d975f3092cde6825adcb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x84a719d61e6cdadf0ca9d975f3092cde6825adcb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa8e2…854f](https://etherscan.io/address/0xa8e29a2566a9f7c485955b3267352663e6db854f), an account without code.

## Reviewer notes

### Mechanism

buy (contracts/AcrocalpyseMarketplace.sol, line 61) recovers a signer on line 75 and tests it on line 75 against the signer it keeps in storage (signerAddress() returns 0xa8e29a2566a9f7c485955b3267352663e6db854f). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/AcrocalpyseMarketplace.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
