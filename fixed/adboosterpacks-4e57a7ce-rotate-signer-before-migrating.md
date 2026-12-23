---
id: adboosterpacks-4e57a7ce-rotate-signer-before-migrating
format: 2
title: 'ADBoosterPacks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist mint is off. If the owner turns it on, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  name: ADBoosterPacks
  code: verified
  code_url: https://etherscan.io/address/0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb38898bfc6a2f5e4c070d52673665d13efc1445a'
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
  source: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  file: contracts/ADBoosterPacks.sol
  line: 173
  has: address recoveredAddress = ECDSA.recover(
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  file: contracts/ADBoosterPacks.sol
  line: 177
  has: return (recoveredAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  file: contracts/ADBoosterPacks.sol
  line: 67
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  fn: signerAddress()(address)
  is: '0x74d05eed4e54a5ade9ca3400a27b0b7f504dd032'
  says: The signer it keeps in storage is 0x74d05eed4e54a5ade9ca3400a27b0b7f504dd032 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x74d05eed4e54a5ade9ca3400a27b0b7f504dd032'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  file: 'contracts/ADBoosterPacks.sol'
  line: 112
  has: 'require(allowListMintActive, "Allowlist mint has not started");'
  says: 'mintAllowList, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  fn: 'allowListMintActive()(bool)'
  is: false
  says: 'At the block allowListMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  file: 'contracts/ADBoosterPacks.sol'
  lines:
  - 63
  - 64
  has: 'function setAllowListMintActive(bool val) public onlyOwner {'
  says: 'The owner can turn it on with setAllowListMintActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235'
  fn: 'owner()(address)'
  is: '0xb38898bfc6a2f5e4c070d52673665d13efc1445a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (lines 173-177) checks ECDSA.recover only against stored signerAddress, no 1271 selector; owner-only setSignerAddress (line 67) replaces it; signer 0x74d0\u2026d032 has no code."
  claims: "84d8caf56d733369707f4af81ca4d2c2f84ac8bff9de511c6335731d316e7e21"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(allowListMintActive, \"Allowlist mint has not started\");') that fails at the block ( fn: 'allowListMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setAllowListMintActive(bool val) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "59c254560e2713d5dc6967e309b9e40da3f3e0ab89dac6e0d1dc9c88f858b68d"
related: []
---

## What happens

ADBoosterPacks checks the signer's ECDSA signature for allowlist mints, but the allowlist mint is off. The owner can turn it on; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setAllowListMintActive](https://etherscan.io/address/0x4e57a7ce50336fa69c25c86d32d541ae0b9fb235#code) change the signer and turn the allowlist mint on, which is off; only the owner can call them.
- The signer at the block is [0x74d0…d032](https://etherscan.io/address/0x74d05eed4e54a5ade9ca3400a27b0b7f504dd032), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/ADBoosterPacks.sol, line 168) recovers a signer on line 173 and tests it on line 177 against the signer it keeps in storage (signerAddress() returns 0x74d05eed4e54a5ade9ca3400a27b0b7f504dd032). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ADBoosterPacks.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowListMintActive() is false, so mintAllowList, the signed entry, reverts at line 112. The owner, an account without code that has sent transactions, can turn it on with setAllowListMintActive (line 63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
