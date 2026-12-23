---
id: machineelves-240ba10e-rotate-signer-before-migrating
format: 2
title: 'MachineElves: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  name: MachineElves
  code: verified
  code_url: https://etherscan.io/address/0x240ba10e17e3631109ed86432bf51ddc803cfb00#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31522146c57eaaeb278fbffc97a94214b0f95404'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  file: MachineElves.sol
  line: 1720
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  file: MachineElves.sol
  line: 1781
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd821bd8f420f842b0efcc7488573a5c0ffd5842a'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  file: 'MachineElves.sol'
  line: 1674
  has: 'require(presaleMintActive, "Presale minting is not active");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  fn: 'presaleMintActive()(bool)'
  is: false
  says: 'At the block presaleMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  file: 'MachineElves.sol'
  lines:
  - 1823
  - 1827
  has: 'function setPresaleActive(bool active) external onlyOwnerOrAdmin {'
  says: 'The owner can turn it on with setPresaleActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x240ba10e17e3631109ed86432bf51ddc803cfb00'
  fn: 'owner()(address)'
  is: '0x31522146c57eaaeb278fbffc97a94214b0f95404'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleMintActive, \"Presale minting is not active\");') that fails at the block ( fn: 'presaleMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPresaleActive(bool active) external onlyOwnerOrAdmin {'). Every claim is backed by a check that passed on the node."
  claims: "2c3e2fd3ead9339b0cf940c14cd13ee227d0a98e039c2e89c862a9e2a9f4159f"
related: []
---

## What happens

MachineElves checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x240ba10e17e3631109ed86432bf51ddc803cfb00#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleActive](https://etherscan.io/address/0x240ba10e17e3631109ed86432bf51ddc803cfb00#code) change the signer and turn the presale on, which is off; the owner can call both.
- The address recovered in its latest signature check on record is [0xd821…842a](https://etherscan.io/address/0xd821bd8f420f842b0efcc7488573a5c0ffd5842a), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (MachineElves.sol, line 1719) recovers a signer on line 1720 and tests it on line 1720 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (MachineElves.sol, line 1781) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleMintActive() is false, so presaleMint, the signed entry, reverts at line 1674. The owner, an account without code that has sent transactions, can turn it on with setPresaleActive (line 1823); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
