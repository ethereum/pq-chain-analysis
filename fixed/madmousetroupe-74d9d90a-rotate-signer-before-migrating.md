---
id: madmousetroupe-74d9d90a-rotate-signer-before-migrating
format: 2
title: 'MadMouseTroupe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The public sale has shut the whitelist sale. If the owner reopens it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  name: MadMouseTroupe
  code: verified
  code_url: https://etherscan.io/address/0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb79a928c5d6c5932ba83aa8c7145cbdcdb9fd2e'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  file: contracts/MadMouseTroupe.sol
  line: 263
  has: return msgHash.toEthSignedMessageHash().recover(signature) == signerAddress;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  file: contracts/MadMouseTroupe.sol
  line: 285
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x22324802ca7ecf8885559eab02ed4d0757df43df'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  file: 'contracts/MadMouseTroupe.sol'
  line: 165
  has: 'if (publicSaleActive) revert WhitelistNotActive();'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  fn: 'publicSaleActive()(bool)'
  is: true
  says: 'At the block publicSaleActive() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  file: 'contracts/MadMouseTroupe.sol'
  lines:
  - 273
  - 274
  has: 'function setPublicSaleActive(bool active) external payable onlyOwner {'
  says: 'The owner can close the public sale with setPublicSaleActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70'
  fn: 'owner()(address)'
  is: '0xfb79a928c5d6c5932ba83aa8c7145cbdcdb9fd2e'
  says: 'The owner is a Safe multisig that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0xfb79a928c5d6c5932ba83aa8c7145cbdcdb9fd2e'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint reverts while publicSaleActive (line 165), which is true; setPublicSaleActive (line 273) is onlyOwner and the owner is a Safe proxy. Every claim is backed."
  claims: "4058336eb06be94d481b0a286aedbdd59b85feabfc3186a3cf3612be757a9dd7"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (publicSaleActive) revert WhitelistNotActive();') that fails at the block ( fn: 'publicSaleActive()(bool)'  says: 'At the block publicSaleActive() is true, so the guard fails' ); the owner, a Safe proxy (its code answers masterCopy), can reopen it ('function setPublicSaleActive(bool active) external payable onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "76f27504d5db8afda9d02290cbe5fa65519f9693f2f0fbeb071899a63a9079e4"
related: []
---

## What happens

MadMouseTroupe checks the signer's ECDSA signature for whitelist mints, but the public sale has replaced the whitelist sale. The owner can close the public sale; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validSignature](https://etherscan.io/address/0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPublicSaleActive](https://etherscan.io/address/0x74d9d90a7fc261fbe92ed47b606b6e0e00d75e70#code) change the signer and close the public sale, which shuts the whitelist sale; only the owner can call them.
- The address recovered in its latest signature check on record is [0x2232…43df](https://etherscan.io/address/0x22324802ca7ecf8885559eab02ed4d0757df43df), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/MadMouseTroupe.sol, line 261) recovers a signer on line 263 and tests it on line 263 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MadMouseTroupe.sol, line 285) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleActive() is true, so whitelistMint, the signed entry, reverts at line 165. The owner, a Safe multisig, can close the public sale with setPublicSaleActive (line 273); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
