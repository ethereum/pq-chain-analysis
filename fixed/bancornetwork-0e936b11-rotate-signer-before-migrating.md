---
id: bancornetwork-0e936b11-rotate-signer-before-migrating
format: 2
title: 'BancorNetwork: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  name: BancorNetwork
  code: verified
  code_url: https://etherscan.io/address/0x0e936b11c2e7b601055e58c7e32417187af4de4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfee8dc240c6cadc2c7f7f9c257c259914dea84e'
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
  source: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  file: BancorNetwork.sol
  line: 638
  has: require(ecrecover(prefixedHash, uint8(_signature[2]), bytes32(_signature[3]), bytes32(_signature[4])) ==
    signe
  says: verifyTrustedSender recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  file: BancorNetwork.sol
  line: 593
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e936b11c2e7b601055e58c7e32417187af4de4a'
  fn: signerAddress()(address)
  is: '0xfa4f37689d8da18349d1990878a59882b21ab736'
  says: The signer it keeps in storage is 0xfa4f37689d8da18349d1990878a59882b21ab736 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfa4f37689d8da18349d1990878a59882b21ab736'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyTrustedSender (line 638) compares ecrecover with stored signerAddress, no 1271 path; owner-only setSignerAddress (line 593) rotates it; signer 0xfa4f\u2026b736 and owner are codeless."
  claims: "fa4b122b978446fda6ea7dfb32ff2c70abe9629e8842b9916af70413b0f5dfad"
related: []
---

## What happens

BancorNetwork checks an ECDSA signature in verifyTrustedSender and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [verifyTrustedSender](https://etherscan.io/address/0x0e936b11c2e7b601055e58c7e32417187af4de4a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x0e936b11c2e7b601055e58c7e32417187af4de4a#code) changes the signer.
- The signer at the block is [0xfa4f…b736](https://etherscan.io/address/0xfa4f37689d8da18349d1990878a59882b21ab736), an account without code.

## Reviewer notes

### Mechanism

verifyTrustedSender (BancorNetwork.sol, line 624) recovers a signer on line 638 and tests it on line 638 against the signer it keeps in storage (signerAddress() returns 0xfa4f37689d8da18349d1990878a59882b21ab736). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BancorNetwork.sol, line 593) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
