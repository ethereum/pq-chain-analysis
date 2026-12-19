---
id: casino-c09810d3-rotate-signer-before-migrating
format: 2
title: 'Casino: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  name: Casino
  code: verified
  code_url: https://etherscan.io/address/0xc09810d3922952733bc890a1fe52e3d4996cef2e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdec5332804c0ffbd1faa8a1b07c6cc8532cedb7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  file: contracts/Casino.sol
  line: 137
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  file: contracts/Casino.sol
  line: 138
  has: return (receivedAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  file: contracts/Casino.sol
  line: 189
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc09810d3922952733bc890a1fe52e3d4996cef2e'
  fn: signerAddress()(address)
  is: '0xb82b9b7344f9d18de0d462e91e0efe4b74a63708'
  says: The signer it keeps in storage is 0xb82b9b7344f9d18de0d462e91e0efe4b74a63708 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb82b9b7344f9d18de0d462e91e0efe4b74a63708'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Casino.sol:137-139 compares the ECDSA-recovered address with the stored signerAddress (0xb82b\u20263708, no code). Neither 1271 selector is in the code. The owner can replace it via updateSignerAddress (line 189)."
  claims: "750388f49af5ba334e6035c8a990350098b4a73502b05e8b639277b21ddf36be"
related: []
---

## What happens

Casino checks an ECDSA signature in _validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xc09810d3922952733bc890a1fe52e3d4996cef2e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0xc09810d3922952733bc890a1fe52e3d4996cef2e#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb82b…3708](https://etherscan.io/address/0xb82b9b7344f9d18de0d462e91e0efe4b74a63708), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/Casino.sol, line 128) recovers a signer on line 137 and tests it on line 138 against the signer it keeps in storage (signerAddress() returns 0xb82b9b7344f9d18de0d462e91e0efe4b74a63708). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/Casino.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
