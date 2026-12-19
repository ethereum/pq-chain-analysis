---
id: paradoxbridgeeth-7dfb4c9d-rotate-signer-before-migrating
format: 2
title: 'ParadoxBridgeETH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  name: ParadoxBridgeETH
  code: verified
  code_url: https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateBridgeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 206
  has: messageHash.toEthSignedMessageHash().recover(signature) ==
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 148
  has: function updateBridgeSigner
  says: updateBridgeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: bridgeSigner()(address)
  is: '0xcff393258a4838d87f98b0c14da064dc86402e71'
  says: The signer it keeps in storage is 0xcff393258a4838d87f98b0c14da064dc86402e71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcff393258a4838d87f98b0c14da064dc86402e71'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (ParadoxBridgeETH.sol:206) checks only the stored bridgeSigner 0xcff3\u20262e71, which has no code; no 1271 selector; a live code-less owner can call updateBridgeSigner (line 148)."
  claims: "9db96fe390ecc1e4ce92921af2d1e4a450dd501f6faa7edd1ec41daf948c9017"
related: []
---

## What happens

ParadoxBridgeETH checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateBridgeSigner changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateBridgeSigner](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcff3…2e71](https://etherscan.io/address/0xcff393258a4838d87f98b0c14da064dc86402e71), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/Bridge/ParadoxBridgeETH.sol, line 189) recovers a signer on line 206 and tests it on line 206 against the signer it keeps in storage (bridgeSigner() returns 0xcff393258a4838d87f98b0c14da064dc86402e71). Neither isValidSignature selector is in the code, so that account is never asked. updateBridgeSigner (contracts/Bridge/ParadoxBridgeETH.sol, line 148) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
