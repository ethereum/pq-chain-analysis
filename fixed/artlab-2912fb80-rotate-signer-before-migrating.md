---
id: artlab-2912fb80-rotate-signer-before-migrating
format: 2
title: 'Artlab: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  name: Artlab
  code: verified
  code_url: https://etherscan.io/address/0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0558d3d31283d4978ad0a64ba68a1b6c7da2597'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddresses before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  file: contracts/Artlab.sol
  line: 94
  has: .recover(_sig) == ehSignerAddress, "Signature is not valid!");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  file: contracts/Artlab.sol
  line: 50
  has: function setSignerAddresses
  says: setSignerAddresses changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6b628528144c891dc0503988678de05129970aee'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  file: 'contracts/Artlab.sol'
  line: 88
  has: 'require(isSaleActive, "Sale is not active");'
  says: whitelistMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  fn: 'isSaleActive()(bool)'
  is: false
  says: At the block isSaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  file: 'contracts/Artlab.sol'
  lines:
  - 66
  - 67
  has: 'function setSaleActive(bool _state) public onlyOwner {'
  says: The owner can turn it on with setSaleActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881'
  fn: 'owner()(address)'
  is: '0xd0558d3d31283d4978ad0a64ba68a1b6c7da2597'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isSaleActive, \"Sale is not active\");') that fails at the block ( fn: 'isSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSaleActive(bool _state) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "0901e117e5769f3563414e6c98f24c532f5b36f63413e87399444531c509aadf"
related: []
---

## What happens

Artlab checks the signer's ECDSA signature for whitelist mints, but the sale is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddresses and setSaleActive](https://etherscan.io/address/0x2912fb80b1c3df4d9994ce60a1e6c100ef9a4881#code) change the signer and turn the sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x6b62…0aee](https://etherscan.io/address/0x6b628528144c891dc0503988678de05129970aee), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Artlab.sol, line 86) recovers a signer on line 94 and tests it on line 94 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddresses (contracts/Artlab.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleActive() is false, so whitelistMint, the signed entry, reverts at line 88. The owner, an account without code that has sent transactions, can turn it on with setSaleActive (line 66); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
