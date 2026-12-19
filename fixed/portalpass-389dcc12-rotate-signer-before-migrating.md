---
id: portalpass-389dcc12-rotate-signer-before-migrating
format: 2
title: 'PortalPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed sales are off. If the owner turns them on, a signer with real code breaks signature-only purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  name: PortalPass
  code: verified
  code_url: https://etherscan.io/address/0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
value:
  usd: 3248
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Replace the signer with setSecretAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  file: project:/contracts/PortalPass.sol
  line: 305
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  file: project:/contracts/PortalPass.sol
  line: 307
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  file: project:/contracts/PortalPass.sol
  line: 157
  has: function setSecretAddress
  says: setSecretAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  fn: secret()(address)
  is: '0xc9f43e421bbbe7a80ab15dcd05fa51534c46e1d0'
  says: The signer it keeps in storage is 0xc9f43e421bbbe7a80ab15dcd05fa51534c46e1d0 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xc9f43e421bbbe7a80ab15dcd05fa51534c46e1d0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  file: project:/contracts/PortalPass.sol
  line: 207
  has: if (collections[collectionId].status == 2) {
  says: purchase, the signed entry, checks the signature only when the collection's status is 2, signature only
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  fn: collections(uint256)(uint256,uint8,uint8,uint256,uint8)
  args:
  - 1
  is:
  - 5100
  - 50
  - 50
  - 220000000000000000
  - 0
  says: At the block collection 1 has status 0, closed, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-next
  call: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  fn: getCollection(uint256)((uint256,uint8,uint8,uint256,uint8))
  args:
  - 2
  reverts_with: No exist collection
  says: Collection 2 does not exist at the block, so collection 1 is the only one
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  file: project:/contracts/PortalPass.sol
  lines:
  - 136
  - 142
  has: function updateSaleRestrictions( uint256 _collectionId, uint256 _maxSupply, uint8 _maxPerTx, uint8 _maxPerWallet, uint8 _status ) external availableCollection(_collectionId) onlyOwner {
  says: The owner can set a collection's status to 2 with updateSaleRestrictions
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  is: empty
  says: The owner's account has no code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  min: 1
  says: The owner's account has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: purchase checks secret's signature only at status 2 (PortalPass.sol:207); collection 1 is status 0 and collection 2 reverts; owner EOA can reopen with updateSaleRestrictions or createCollection"
  claims: "594ef28c64c5cb25fe0db191df3b9ac9945bdc4c4ce4a87435014c98a6d505e1"
related: []
---

## What happens

PortalPass checks the signer's ECDSA signature for signature-only purchases, but no collection is in that sale. The owner can turn it on; then a signer that takes real code breaks those purchases. EIP-7702 delegations still work. setSecretAddress changes the signer.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecretAddress and updateSaleRestrictions](https://etherscan.io/address/0x389dcc122a2304a95ef929e71b7ef2504c6cc3ac#code) change the signer and open the signature-only sale, which is off; only the owner can call them.
- The signer at the block is [0xc9f4…e1d0](https://etherscan.io/address/0xc9f43e421bbbe7a80ab15dcd05fa51534c46e1d0), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (project:/contracts/PortalPass.sol, line 276) recovers a signer on line 305 and tests it on line 307 against the signer it keeps in storage (secret() returns 0xc9f43e421bbbe7a80ab15dcd05fa51534c46e1d0). Neither isValidSignature selector is in the code, so that account is never asked. setSecretAddress (project:/contracts/PortalPass.sol, line 157) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the only collection, 1, has status 0, closed (collection 2 does not exist, line 62), so purchase reverts at line 202 and never reaches the signature check, which runs only for status 2 (line 207). The owner, an account without code that has sent transactions, can set status 2 with updateSaleRestrictions (line 136, onlyOwner on line 142) or create a status-2 collection with createCollection (line 75); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
