---
id: uniqstorehelper-33946daf-rotate-signer-before-migrating
format: 2
title: 'UniqStoreHelper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sales are shut at the block (the store refuses mints). The owner can repoint it; then a signer with code breaks sales.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  name: UniqStoreHelper
  code: verified
  code_url: https://etherscan.io/address/0x33946daf71c58ebed551e58601de6feec4514fcf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c852791fe774bb41757711b37268f713e1d6559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  file: contracts/utils/uniq/UniqStoreHelper.sol
  line: 53
  has: return recoverSigner(ethSignedMessageHash, _signature) == owner();
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  fn: owner()(address)
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: Its owner is 0x5c852791fe774bb41757711b37268f713e1d6559 at the block
  for:
  - action
  - evidence-3
  - justification
  - notes
  - what
- id: signer-code
  code: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: buy-mint
  source: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  file: contracts/utils/uniq/UniqStoreHelper.sol
  line: 135
  has: IUniqCollections(_storeAddress).batchMintSelectedIds(
  says: buyTokens, after the signature check, mints through the store's batchMintSelectedIds (buyToken does the same on line 90)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: store-now
  call: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  fn: getStoreAddress()(address)
  is: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  says: the store at the block
  for:
  - what
  - evidence-2
  - notes
- id: store-only-owner
  source: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  file: contracts/UniqCollections.sol
  lines:
  - 199
  - 202
  has: function batchMintSelectedIds( uint[] memory _ids, address[] memory _addresses ) external onlyOwner {
  says: the store's batchMintSelectedIds can be called only by the store's owner
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: store-owner
  call: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  fn: owner()(address)
  is: '0x43539ecfff4840982c8acd5dba3691f8b57d9307'
  says: the store's owner at the block is another address, not this helper, so every sale reverts at the mint
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: store-setter
  source: '0x33946daf71c58ebed551e58601de6feec4514fcf'
  file: contracts/utils/uniq/UniqStoreHelper.sol
  lines:
  - 179
  - 180
  has: function editStoreAddress(address _newStoreAddress) external onlyOwner { _storeAddress = _newStoreAddress;
  says: the owner can point the helper at another store
  for:
  - what
  - action
  - evidence-3
  - justification
  - notes
- id: owner-live
  nonce: '0x5c852791fe774bb41757711b37268f713e1d6559'
  min: 1
  says: the owner's account has sent transactions, so it can repoint the store
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At UniqStoreHelper.sol:53, verifySignature compares the ecrecover result with owner(); no 1271 selector is present; Ownable transferOwnership replaces the owner; owner 0x5c85\u20266559 has no code."
  claims: "627e1d12e080f4321619c14387253f74e8ae058e54c2757205a9ff4914d13b07"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (UniqStoreHelper.sol:53) compares ecrecover with owner(), a codeless key; transferOwnership and editStoreAddress (l.179) are onlyOwner; store mint is onlyOwner (l.202)"
  claims: "1de8d90b0304ef2ef7bbbec6a491280b767353680edef2517ccafb21b71ce189"
related: []
---

## What happens

UniqStoreHelper sells store tokens against its owner's ECDSA signature, but sales are shut at the block: the store mints only for its own owner, not this helper. The owner can point the helper at another store; then an owner account with real code breaks sales. The signer can be replaced first.

## Evidence

- [buyTokens](https://etherscan.io/address/0x33946daf71c58ebed551e58601de6feec4514fcf#code) recovers the signature with ECDSA, accepts only its owner, then mints through the store; the code never asks that account.
- The [store](https://etherscan.io/address/0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd#code) lets only its owner mint, and at the block its owner is another address, not this helper.
- [editStoreAddress](https://etherscan.io/address/0x33946daf71c58ebed551e58601de6feec4514fcf#code) and transferOwnership repoint the store and change the signer; only the owner, [0x5c85…6559](https://etherscan.io/address/0x5c852791fe774bb41757711b37268f713e1d6559), an account without code, can call them.

## Reviewer notes

### Mechanism

verifySignature (contracts/utils/uniq/UniqStoreHelper.sol, line 39) recovers a signer on line 53 and tests it on line 53 against its owner (owner() returns 0x5c852791fe774bb41757711b37268f713e1d6559). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyToken and buyTokens mint through the store's batchMintSelectedIds (UniqStoreHelper.sol, lines 90 and 135), which is onlyOwner in the store (UniqCollections.sol, line 202). At the block the store is 0x8f2a…45dd and its owner is 0x4353…9307, not this helper, so every sale reverts. The owner, an account without code that has sent transactions, can point the helper at another store with editStoreAddress (line 179); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the store's owner-only mint and the owner's way to repoint the store; migration notice and rating stand.
