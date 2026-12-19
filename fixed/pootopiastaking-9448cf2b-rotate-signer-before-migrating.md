---
id: pootopiastaking-9448cf2b-rotate-signer-before-migrating
format: 2
title: 'PootopiaStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af'
  name: PootopiaStaking
  code: verified
  code_url: https://etherscan.io/address/0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabab2521f758beb32e9183526dd2e36cda84d3d9'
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
  source: '0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af'
  file: contracts/PootopiaStaking.sol
  line: 111
  has: require(_signerAddress == recoverAddress(msg.sender, amount, accountNonce(msg.sender), signature), "invalid
    si
  says: withdrawFlush recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af'
  file: contracts/PootopiaStaking.sol
  line: 134
  has: function setSignerAddress
  says: setSignerAddress changes the signer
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdrawFlush (line 111) accepts only an ECDSA recovery equal to stored _signerAddress, with no 1271 selector; setSignerAddress (line 134) is onlyOwner and the owner is a live EOA."
  claims: "b5ad36adad0baf33cd803e87bcdcbc8a207d50cc220655e679a5a7fa76dfa037"
related: []
---

## What happens

PootopiaStaking accepts a call to withdrawFlush only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [withdrawFlush](https://etherscan.io/address/0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x9448cf2b4dba9e49c3dcbc8d57461ab6d5b4c4af#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

withdrawFlush (contracts/PootopiaStaking.sol, line 110) recovers a signer on line 111 and tests it on line 111 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PootopiaStaking.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
