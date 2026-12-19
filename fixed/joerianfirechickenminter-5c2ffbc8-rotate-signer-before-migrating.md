---
id: joerianfirechickenminter-5c2ffbc8-rotate-signer-before-migrating
format: 2
title: 'JoeRianFireChickenMinter: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The collection does not list this minter. If the owner lists it, a signer with code breaks claims; it can be replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  name: JoeRianFireChickenMinter
  code: verified
  code_url: https://etherscan.io/address/0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ff64331c5b3e62209e309462a3f2ea2e2421548'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintDataSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  file: contracts/JoeRianFireChickenMinter.sol
  line: 75
  has: if (ECDSA.recover(message, _data.v, _data.r, _data.s) != mintDataSigner) {
  says: freeClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  file: contracts/JoeRianFireChickenMinter.sol
  line: 163
  has: function setMintDataSigner
  says: setMintDataSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  fn: mintDataSigner()(address)
  is: '0x86d9f3fb63554b7a8c01c7d1fd29206bebbd855d'
  says: The signer it keeps in storage is 0x86d9f3fb63554b7a8c01c7d1fd29206bebbd855d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x86d9f3fb63554b7a8c01c7d1fd29206bebbd855d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-call
  source: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  file: contracts/JoeRianFireChickenMinter.sol
  line: 140
  has: SONGS_COLLECTION.mint(_receiver, tokenId, _amount, '');
  says: Every freeClaim mint goes through the song collection's mint
  for:
  - what
  - evidence-1
  - notes
- id: minter-gate
  source: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  file: contracts/JoeRian.sol
  line: 38
  has: if (!allowedMinters[msg.sender]) {
  says: The collection's mint reverts for a caller it does not list as a minter
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: minter-off
  call: '0x55f969df5af3803ddddb26bd48f81f2166232c6f'
  fn: allowedMinters(address)(bool)
  args:
  - '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  is: false
  says: The collection does not list this minter at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: minter-setter
  source: '0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7'
  file: contracts/JoeRian.sol
  line: 104
  has: function updateAllowedMinters(AllowedMinterData[] memory _allowedMintersData) public onlyOwner {
  says: The collection's owner can list the minter
  for:
  - what
  - evidence-2
  - notes
- id: collection-owner
  call: '0x55f969df5af3803ddddb26bd48f81f2166232c6f'
  fn: owner()(address)
  is: '0x7ff64331c5b3e62209e309462a3f2ea2e2421548'
  says: The collection's owner is the minter's owner
  for:
  - what
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x7ff64331c5b3e62209e309462a3f2ea2e2421548'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x7ff64331c5b3e62209e309462a3f2ea2e2421548'
  min: 1
  says: The owner's transaction count at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: freeClaim (line 75) accepts only an ECDSA recovery equal to stored mintDataSigner 0x86d9\u2026855d, which has no code; no 1271 selector; owner-only setMintDataSigner (line 163) can rotate it."
  claims: "ca1c47d960a167b8e722dd49c8cfa6a22b7e1d7c559f37e2c99574f3aeea360e"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeClaim mints via the collection, where allowedMinters(this) is false (JoeRian.sol:38); the same owner can list it and setMintDataSigner"
  claims: "21c588595a2a04008462eed84f693ea4c528532d58fdaf0bcb901652659ea394"
related: []
---

## What happens

JoeRianFireChickenMinter's freeClaim is dormant: the song collection it mints through does not list it as a minter, so every mint reverts. The owner can list it; then claims need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [freeClaim](https://etherscan.io/address/0x5c2ffbc83e15fc4ca7ae3130427e2f1c0d3224c7#code) checks an ECDSA signature against the stored signer and mints through the song collection, which reverts for an unlisted minter.
- [updateAllowedMinters](https://etherscan.io/address/0x55f969df5af3803ddddb26bd48f81f2166232c6f#code) lists a minter and setMintDataSigner replaces the signer; the same owner holds both contracts.
- The collection does not list this minter at the block; the owner is [0x7ff6…1548](https://etherscan.io/address/0x7ff64331c5b3e62209e309462a3f2ea2e2421548), an account without code.

## Reviewer notes

### Mechanism

freeClaim (contracts/JoeRianFireChickenMinter.sol, line 64) recovers a signer on line 75 and tests it on line 75 against the signer it keeps in storage (mintDataSigner() returns 0x86d9f3fb63554b7a8c01c7d1fd29206bebbd855d). Neither isValidSignature selector is in the code, so that account is never asked. setMintDataSigner (contracts/JoeRianFireChickenMinter.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the song collection (0x55f9…2c6f) does not list this minter (allowedMinters is false), and JoeRian.mint (line 38) reverts for an unlisted caller, so freeClaim cannot mint. Its owner, also this contract's owner, an account without code that has sent transactions, can list it with updateAllowedMinters (line 104); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the song collection does not list this minter and that its owner can list it with updateAllowedMinters; migration notice and rating stand.
