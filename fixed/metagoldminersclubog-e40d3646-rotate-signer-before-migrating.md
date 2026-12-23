---
id: metagoldminersclubog-e40d3646-rotate-signer-before-migrating
format: 2
title: 'MetaGoldMinersClubOG: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  name: MetaGoldMinersClubOG
  code: verified
  code_url: https://etherscan.io/address/0xe40d3646b351b578a0497e9da594f7ee1a54ef6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7a9850244e01e32f1aeb2d9b7c58653b8366362'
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
  source: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  file: contracts/MetaGoldMinersClubOG.sol
  line: 221
  has: address signerOwner = signatureWallet(wallet, _tokenAmount, _timestamp, _signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  file: contracts/MetaGoldMinersClubOG.sol
  line: 222
  has: 'require(signerOwner == signerAddress, "MGMCOG: Signautre Invalid");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe40d3646b351b578a0497e9da594f7ee1a54ef6e'
  file: contracts/MetaGoldMinersClubOG.sol
  line: 162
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers via ECDSA (line 221) and requires the stored signerAddress (line 222), no 1271 selector; onlyOwner setSignerAddress (line 162) with live EOA owner allows rotation"
  claims: "585c968538586bb63819b275126c89b048eff9eec878b3a495f08d8e5c0c3e88"
related: []
---

## What happens

MetaGoldMinersClubOG accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xe40d3646b351b578a0497e9da594f7ee1a54ef6e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xe40d3646b351b578a0497e9da594f7ee1a54ef6e#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

mint (contracts/MetaGoldMinersClubOG.sol, line 212) recovers a signer on line 221 and tests it on line 222 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MetaGoldMinersClubOG.sol, line 162) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
