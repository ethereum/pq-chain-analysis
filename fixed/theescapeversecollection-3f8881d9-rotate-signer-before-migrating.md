---
id: theescapeversecollection-3f8881d9-rotate-signer-before-migrating
format: 2
title: 'TheEscapeVerseCollection: no signer is set at the block'
status: confirmed
severity: INFORMATIONAL
justification: No signer is set, so the path is off; if the owner sets one, it can be replaced before its account moves to code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  name: TheEscapeVerseCollection
  code: verified
  code_url: https://etherscan.io/address/0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe939777bd4992db4ae3c2dd0431b38d1f7c1451d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: If a signer is set again, replace it with setSignerAddress before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: TheEscapeVerseCollection.sol
  line: 2754
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: TheEscapeVerseCollection.sol
  line: 2749
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-entry
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: 'TheEscapeVerseCollection.sol'
  line: 2768
  has: 'require(matchAddresSigner(hash, signature), "Direct iq add is not allowed");'
  says: 'addIqPoints, the signed entry, adds IQ points only with the signer''s signature'
  for:
  - what
  - notes
- id: guard-condition
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: 'TheEscapeVerseCollection.sol'
  lines:
  - 486
  - 487
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: 'recover never returns the zero address (it reverts at line 343), so no signature matches an unset signer'
  for:
  - what
  - justification
  - notes
- id: recover-reverts
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: 'TheEscapeVerseCollection.sol'
  lines:
  - 342
  - 343
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'recover reverts instead of returning the zero address'
  for:
  - what
  - notes
- id: guard-state
  call: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  fn: 'signerAddress()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'At the block the signer is the zero address, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  file: 'TheEscapeVerseCollection.sol'
  line: 2749
  has: 'function setSignerAddress(address val) external onlyOwner {'
  says: 'The owner can set a signer with setSignerAddress'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c'
  fn: 'owner()(address)'
  is: '0xe939777bd4992db4ae3c2dd0431b38d1f7c1451d'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0xe939777bd4992db4ae3c2dd0431b38d1f7c1451d'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0xe939777bd4992db4ae3c2dd0431b38d1f7c1451d'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerAddress() is zero and OZ recover reverts rather than return zero (lines 342-343, 420), so addIqPoints fails; setSignerAddress is onlyOwner, owner a live EOA"
  claims: "7399b72caf2b514197b0d0af17257877f928a1b8022782ae3eed6a734394f97b"
related: []
---

## What happens

TheEscapeVerseCollection checks the signer's ECDSA signature to add IQ points, but no signer is set, so the signed path is off. The owner can set one; a signer set later is refused once its account takes real code. EIP-7702 delegations still work.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c#code) sets the signer, which is unset, so the signed path is off; only the owner can call it.
- No signer is set at the block: [signerAddress()](https://etherscan.io/address/0x3f8881d9bdc07effcdb9f61ce75450872b59fd3c#readContract) returns the zero address.

## Reviewer notes

### Mechanism

matchAddresSigner (TheEscapeVerseCollection.sol, line 2753) recovers a signer on line 2754 and tests it on line 2754 against the signer it keeps in storage (signerAddress() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (TheEscapeVerseCollection.sol, line 2749) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signerAddress() is the zero address, and recover never returns it (lines 486-487; it reverts at line 343), so addIqPoints, the signed entry, reverts at line 2768. The owner, an account without code that has sent transactions, can set a signer with setSignerAddress (line 2749); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
