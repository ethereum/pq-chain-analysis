---
id: deimosnft-3f04d8dd-rotate-signer-before-migrating
format: 2
title: 'DeimosNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint is closed. If reopened, a signer with real code breaks it; the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  name: DeimosNFT
  code: verified
  code_url: https://etherscan.io/address/0x3f04d8ddc58d4537c9efbc97296e57149495ce36#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f92389d99d923f664183f27b685c1651e9bb3d0'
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
  source: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  file: sources/Whitelist.sol
  line: 22
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: _verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  file: sources/Whitelist.sol
  line: 29
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist-condition
  source: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  file: sources/DeimosNFT.sol
  line: 99
  has: require(stage == Stage.WHITELIST, "Whitelist mint ended");
  says: whitelistMint, the caller of _verifyAddressSigner, runs only in the whitelist stage
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: whitelist-closed
  call: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  fn: isWhitelistMint()(bool)
  is: false
  says: The whitelist stage is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: whitelist-setter
  source: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  file: sources/DeimosNFT.sol
  line: 68
  has: function setWhitelistStage() external onlyOwner nonReentrant {
  says: The owner can reopen the whitelist stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x3f04d8ddc58d4537c9efbc97296e57149495ce36'
  fn: owner()(address)
  is: '0x8f92389d99d923f664183f27b685c1651e9bb3d0'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8f92389d99d923f664183f27b685c1651e9bb3d0'
  is: empty
  says: The owner is an account a key controls, without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8f92389d99d923f664183f27b685c1651e9bb3d0'
  min: 14
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Whitelist.sol:22 compares ECDSA recover with stored signerAddress, no 1271 selector in code; owner-only setSignerAddress (line 29) held by live EOA owner 0x8f92 rotates it."
  claims: "2dcf0896b3bc07b48e7c1a1d5f6afbd07f3b57898eecf0b81e005e251ed1c1a8"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint needs WHITELIST stage (DeimosNFT.sol:99), off; owner EOA can setWhitelistStage unconditionally (line 68) and setSignerAddress"
  claims: "7e653dea4e8fe583ff6821ef24aae12a9a7198f508374a5b52aac456eaf88725"
related: []
---

## What happens

DeimosNFT's whitelist mint, its only signed function, is closed. The owner can reopen it; then whitelist mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x3f04d8ddc58d4537c9efbc97296e57149495ce36#code) runs only in the whitelist stage and checks the signature with ECDSA against the stored signer.
- [setSignerAddress and setWhitelistStage](https://etherscan.io/address/0x3f04d8ddc58d4537c9efbc97296e57149495ce36#code) replace the signer and reopen the whitelist mint; only the owner can call them.
- The whitelist stage is off; the owner is [0x8f92…b3d0](https://etherscan.io/address/0x8f92389d99d923f664183f27b685c1651e9bb3d0), an account without code.

## Reviewer notes

### Mechanism

_verifyAddressSigner (sources/Whitelist.sol, line 20) recovers a signer on line 22 and tests it on line 22 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSignerAddress (sources/Whitelist.sol, line 25) writes it, called by setSignerAddress. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelistMint() is false and whitelistMint (DeimosNFT.sol, line 99) needs the whitelist stage. The owner, an account without code that has sent 14 transactions, can reopen it with setWhitelistStage (line 68); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed whitelist stage and the owner's way to reopen it; migration notice and rating stand.
