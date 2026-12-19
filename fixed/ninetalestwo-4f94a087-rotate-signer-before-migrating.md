---
id: ninetalestwo-4f94a087-rotate-signer-before-migrating
format: 2
title: 'NineTalesTwo: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed. If the owner reopens it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  name: NineTalesTwo
  code: verified
  code_url: https://etherscan.io/address/0x4f94a08744fa36fae992a4f8830c65e37e8f388b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x89ccc556b1953581f3edb6f703e8d1fcc42f1e67'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  file: contracts/NTT2.sol
  line: 108
  has: return _signerAddress == hash.toEthSignedMessageHash().recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  file: contracts/NTT2.sol
  line: 192
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe3b4e7c041627b1726d8167673b38c9ba07de436'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  file: 'contracts/NTT2.sol'
  line: 88
  has: 'if(!saleIsLive) revert SaleClosed();'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  fn: 'saleIsLive()(bool)'
  is: false
  says: 'At the block saleIsLive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  file: 'contracts/NTT2.sol'
  lines:
  - 180
  - 181
  has: 'function changeSaleStatus() external onlyOwner {'
  says: 'The owner can reopen it with changeSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4f94a08744fa36fae992a4f8830c65e37e8f388b'
  fn: 'owner()(address)'
  is: '0x89ccc556b1953581f3edb6f703e8d1fcc42f1e67'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(!saleIsLive) revert SaleClosed();') that fails at the block ( fn: 'saleIsLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function changeSaleStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ef0210115ec98f67e4f8ad3ea307030c52ea6381f27a667bfb99201897b4ca12"
related: []
---

## What happens

NineTalesTwo checks the signer's ECDSA signature for whitelist mints, but the sale is closed. The owner can reopen it; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0x4f94a08744fa36fae992a4f8830c65e37e8f388b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and changeSaleStatus](https://etherscan.io/address/0x4f94a08744fa36fae992a4f8830c65e37e8f388b#code) change the signer and reopen the sale, which is closed; only the owner can call them.
- The address recovered in its latest signature check on record is [0xe3b4…e436](https://etherscan.io/address/0xe3b4e7c041627b1726d8167673b38c9ba07de436), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/NTT2.sol, line 107) recovers a signer on line 108 and tests it on line 108 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/NTT2.sol, line 192) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsLive() is false, so whitelistMint, the signed entry, reverts at line 88. The owner, an account without code that has sent transactions, can reopen it with changeSaleStatus (line 180); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
