---
id: metascyra-d7c57fc2-rotate-signer-before-migrating
format: 2
title: 'MetaScyra: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: All signed sales are off. If the owner reopens it, a signer with real code breaks signed sale, presale and genesis buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  name: MetaScyra
  code: verified
  code_url: https://etherscan.io/address/0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a9021c9c054a0e7a1e7cc9ac8fd21bc8974bd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  file: MetaScyra.sol
  line: 1559
  has: return signerAddress == hash.recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  file: MetaScyra.sol
  line: 1543
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6f65e7a2bd16fa95d5f99d3bc82594304670a118'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  file: 'MetaScyra.sol'
  line: 1418
  has: 'require(saleLive, "SALE_CLOSED");'
  says: 'buy, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  fn: 'saleLive()(bool)'
  is: false
  says: 'At the block saleLive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  file: 'MetaScyra.sol'
  lines:
  - 1523
  - 1524
  has: 'function toggleSaleStatus() external onlyOwner {'
  says: 'The owner can turn one on with toggleSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  fn: 'owner()(address)'
  is: '0xb8a9021c9c054a0e7a1e7cc9ac8fd21bc8974bd3'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: presale-state
  call: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleBuy needs presaleLive, which is false'
  for:
  - what
  - evidence-2
  - notes
- id: genesis-state
  call: '0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e'
  fn: 'genesisLive()(bool)'
  is: false
  says: 'buyGenesis needs genesisLive, which is false'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleLive, \"SALE_CLOSED\");') that fails at the block ( fn: 'saleLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleSaleStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "6c0ad760a819fc0dc2e25eca03cfe860f236d068984cee610aeb387bfb778901"
related: []
---

## What happens

MetaScyra checks the signer's ECDSA signature for signed sale, presale and genesis buys, but all three signed sales are off. The owner can turn one on; then a signer that takes real code breaks signed sale, presale and genesis buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleSaleStatus](https://etherscan.io/address/0xd7c57fc28f72cc8ffbd635155d924f0ac3f03f8e#code) change the signer and turn a signed sale on, which are off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x6f65…a118](https://etherscan.io/address/0x6f65e7a2bd16fa95d5f99d3bc82594304670a118), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (MetaScyra.sol, line 1558) recovers a signer on line 1559 and tests it on line 1559 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (MetaScyra.sol, line 1543) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleLive() is false, so buy, the signed entry, reverts at line 1418. The owner, an account without code that has sent transactions, can turn one on with toggleSaleStatus (line 1523); the path is not closed for good. presaleBuy and buyGenesis, the other signed entries, need presaleLive and genesisLive (lines 1435, 1451), both false.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
