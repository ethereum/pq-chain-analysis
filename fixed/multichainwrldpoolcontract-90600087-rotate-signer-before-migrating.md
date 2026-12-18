---
id: multichainwrldpoolcontract-90600087-rotate-signer-before-migrating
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
  address: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  name: MultiChainWRLDPoolContract
  code: verified
  code_url: https://etherscan.io/address/0x906000870a0810a0cdc0055c0040c40de0000f0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf16217c4cdc823e7d85a93c073dd47b7b2d1eac0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  file: MultiChainWRLDPoolContract.sol
  line: 536
  has: require(hash.recover(signature) == allowedSignerAddress, "Invalid signature provided");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  file: MultiChainWRLDPoolContract.sol
  line: 552
  has: function setAllowedSigner
  says: setAllowedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x906000870a0810a0cdc0055c0040c40de0000f0d'
  fn: allowedSignerAddress()(address)
  is: '0xc70d03720c07250b00310001b00098000e40fa00'
  says: The signer it keeps in storage is 0xc70d03720c07250b00310001b00098000e40fa00 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc70d03720c07250b00310001b00098000e40fa00'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (line 536) accepts only an ECDSA recovery equal to stored allowedSignerAddress (a codeless account), no 1271 path; owner-only setAllowedSigner (line 552) can rotate it, owner live"
  claims: "a2d75a5b019efb14c31f54d882bb3dea69b444c45fb6b3557c415bb5295bc47f"
related: []
---

## What happens

This contract accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAllowedSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x906000870a0810a0cdc0055c0040c40de0000f0d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowedSigner](https://etherscan.io/address/0x906000870a0810a0cdc0055c0040c40de0000f0d#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc70d…fa00](https://etherscan.io/address/0xc70d03720c07250b00310001b00098000e40fa00), an account without code.

## Reviewer notes

### Mechanism

claim (MultiChainWRLDPoolContract.sol, line 532) recovers a signer on line 536 and tests it on line 536 against the signer it keeps in storage (allowedSignerAddress() returns 0xc70d03720c07250b00310001b00098000e40fa00). Neither isValidSignature selector is in the code, so that account is never asked. setAllowedSigner (MultiChainWRLDPoolContract.sol, line 552) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
