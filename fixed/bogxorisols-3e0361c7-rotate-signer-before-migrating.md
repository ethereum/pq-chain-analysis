---
id: bogxorisols-3e0361c7-rotate-signer-before-migrating
format: 2
title: 'BogxOrisols: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint window is closed. If the owner sets new mint times, a signer with real code breaks free mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e0361c7e8c3c87b2fa55cc042648bec9990fcd6'
  name: BogxOrisols
  code: verified
  code_url: https://etherscan.io/address/0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167#code
  proxy_of: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  copies: 2
  family: d74801447b9995c9e1c87629e4eb4826
  upgradeable: 'yes'
  admin: '0xc61a6bd4587d211e70112a6873db73b8a7d47fb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  file: contracts/BogxOrisols.sol
  line: 157
  has: ECDSAUpgradeable.recover(ethSignedMessageHash, signature) ==
  says: checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  file: contracts/BogxOrisols.sol
  line: 105
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3e0361c7e8c3c87b2fa55cc042648bec9990fcd6'
  fn: signerAddress()(address)
  is: '0x83e0d590917b281672e1a6c853dbdc7a5247f559'
  says: The signer it keeps in storage is 0x83e0d590917b281672e1a6c853dbdc7a5247f559 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x83e0d590917b281672e1a6c853dbdc7a5247f559'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  file: 'contracts/BogxOrisols.sol'
  line: 43
  has: 'require(isMintStart(), "Mint not start");'
  says: freeMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3e0361c7e8c3c87b2fa55cc042648bec9990fcd6'
  fn: 'isMintStart()(bool)'
  is: false
  says: At the block isMintStart() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167'
  file: 'contracts/BogxOrisols.sol'
  lines:
  - 115
  - 121
  has: 'function setMintTime('
  says: The owner can set new mint times with setMintTime
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3e0361c7e8c3c87b2fa55cc042648bec9990fcd6'
  fn: 'owner()(address)'
  is: '0x09daa5998ea883aabc43ec8bf8d0c8847f398f97'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: proxy-admin
  storage: '0x3e0361c7e8c3c87b2fa55cc042648bec9990fcd6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000c61a6bd4587d211e70112a6873db73b8a7d47fb7'
  says: the EIP-1967 admin slot names the ProxyAdmin that can upgrade the code
  for: [notes]
- id: proxy-admin-owner
  call: '0xc61a6bd4587d211e70112a6873db73b8a7d47fb7'
  fn: owner()(address)
  is: '0x09daa5998ea883aabc43ec8bf8d0c8847f398f97'
  says: the ProxyAdmin's owner is the same live account that owns the contract
  for: [notes]
- id: proxy-admin-owner-live
  nonce: '0x09daa5998ea883aabc43ec8bf8d0c8847f398f97'
  is: 10
  says: the ProxyAdmin's owner has sent transactions, so it can act
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isMintStart(), \"Mint not start\");') that fails at the block ( fn: 'isMintStart()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setMintTime('). Every claim is backed by a check that passed on the node."
  claims: "7d70db7111dd89ac44135dab8a670c340cad037b3d1829134e578f08ce60febe"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The dormancy and owner-setter claims hold; the notes now add the live ProxyAdmin upgrade path, read from the EIP-1967 admin slot and owner()."
  claims: "36a2234718d9766439dc4e7bee912cdf06d5753c6b05be06ee7cac7a7b894aca"
related: []
---

## What happens

BogxOrisols checks the signer's ECDSA signature for free mints, but the mint window is closed. The owner can set new mint times; then a signer that takes real code breaks free mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkSignature](https://etherscan.io/address/0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setMintTime](https://etherscan.io/address/0x3fcc8700b8a6b25a94930cb23c7b3622c8fad167#code) change the signer and set new mint times; the window is closed; only the owner can call them.
- The signer at the block is [0x83e0…f559](https://etherscan.io/address/0x83e0d590917b281672e1a6c853dbdc7a5247f559), an account without code.

## Reviewer notes

### Mechanism

checkSignature (contracts/BogxOrisols.sol, line 143) recovers a signer on line 157 and tests it on line 157 against the signer it keeps in storage (signerAddress() returns 0x83e0d590917b281672e1a6c853dbdc7a5247f559). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/BogxOrisols.sol, line 105) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isMintStart() is false, so freeMint, the signed entry, reverts at line 43. The owner, an account without code that has sent transactions, can set new mint times with setMintTime (line 115); the path is not closed for good.
- Also open through the proxy: the EIP-1967 admin slot names ProxyAdmin 0xc61a6bd4587d211e70112a6873db73b8a7d47fb7, and its owner() is 0x09daa5998ea883aabc43ec8bf8d0c8847f398f97, the same account without code that owns the contract (nonce 10 at the block). An upgrade of the implementation can also reopen or replace the path, so the reopening above is not the only one.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the removal batch's second reader found the live ProxyAdmin; the checks and notes now state the upgrade path beside the owner's setters, and the card stays (dropped from removal pull request #685).
