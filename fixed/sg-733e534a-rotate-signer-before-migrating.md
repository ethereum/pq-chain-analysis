---
id: sg-733e534a-rotate-signer-before-migrating
format: 2
title: 'SG: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Presale is off. If the owner sets a signer and raises the limits, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  name: SG
  code: verified
  code_url: https://etherscan.io/address/0x733e534a2b8330df4ac10a4f248bbaa81a887492#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 94
impact: liveness
action: If a signer is set again, replace it with setAdminAddress before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 86
  has: address signer = ECDSA.recover(message, signature);
  says: verifiedAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 87
  has: return signer==adminAddress;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 159
  has: function setAdminAddress(address _address) public onlyOwner {
  says: setAdminAddress changes the signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
  - notes
- id: signer
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: adminAddress()(address)
  is: '0x0000000000000000000000000000000000000001'
  says: The signer it keeps in storage is the placeholder 0x0000000000000000000000000000000000000001 at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
  - notes
- id: signer-code
  code: '0x0000000000000000000000000000000000000001'
  is: empty
  says: the placeholder signer's account has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 97
  has: require(totalTokensOwned + numberOfTokens < maxMintAmount, "Can only mint 1 token at a wallet");
  says: Presale, the signed entry, reverts before the signature check unless the buyer's tokens stay below maxMintAmount
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: maxMintAmount()(uint256)
  is: 0
  says: At the block maxMintAmount() is 0, so no count passes the guard
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 155
  has: function setMaxMintAmount(uint256 _newmaxMintAmount) public onlyOwner {
  says: The owner can raise maxMintAmount with setMaxMintAmount
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition-supply
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 98
  has: require(totalSupply().add(numberOfTokens) < SoulsOnWhitelist, "Purchase would exceed max supply of Souls");
  says: Presale also reverts before the signature check unless the supply stays below SoulsOnWhitelist
  for:
  - what
  - justification
  - notes
- id: guard-state-supply
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: SoulsOnWhitelist()(uint256)
  is: 0
  says: At the block SoulsOnWhitelist() is 0, so this guard fails too
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-supply
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 151
  has: function setWhitelistSoulsOnSell(uint256 _newSouls) public onlyOwner {
  says: The owner can raise SoulsOnWhitelist with setWhitelistSoulsOnSell
  for:
  - what
  - evidence-2
  - notes
- id: paused
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: paused()(bool)
  is: false
  says: At the block paused() is false
  for:
  - notes
- id: only-whitelisted
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: onlyWhitelisted()(bool)
  is: true
  says: At the block onlyWhitelisted() is true, as Presale requires
  for:
  - notes
- id: owner
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: owner()(address)
  is: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  says: The owner, who can reopen it, is 0xaffa080613f8955612573135e7a4c3a0257c6b58
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner is a key-held account with an EIP-7702 delegation
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  min: 198
  says: The owner has sent 198 transactions
  for:
  - notes
- id: eternal-branch
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 100
  has: if(onlyEternalHolders){
  says: When onlyEternalHolders is on, Presale checks an NFT balance instead of a signature
  for:
  - what
  - evidence-2
  - notes
- id: signature-branch
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  lines:
  - 102
  - 103
  has: require(verifiedAddress(signature), "Sign not verified");
  says: Only in the else branch does Presale check the signature
  for:
  - what
  - evidence-2
  - notes
- id: eternal-state
  call: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  fn: onlyEternalHolders()(bool)
  is: false
  says: At the block onlyEternalHolders() is false, so Presale would take the signature branch
  for:
  - what
  - notes
- id: eternal-setter
  source: '0x733e534a2b8330df4ac10a4f248bbaa81a887492'
  file: contracts/1_Storage.sol
  line: 167
  has: function setOnlyEternalHolders(bool _state) public onlyOwner {
  says: The owner can switch Presale to the NFT-balance branch with setOnlyEternalHolders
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale (1_Storage.sol:97-98) reverts before the signature on line 103 with maxMintAmount 0 and SoulsOnWhitelist 0; the signer is 0x\u20260001 with no code; the owner setters (151, 155, 159) can reopen it"
  claims: "8ac24f11a9ac93a5d165462f7c05e7ef8f3f7ce5a2476349ad9d9f88ff3f87e5"
related: []
---

## What happens

SG checks the signer's ECDSA signature for presale mints, but presale is off: its limits are 0 and the signer is a placeholder. The owner can set a signer and raise the limits; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work.

## Evidence

- [verifiedAddress](https://etherscan.io/address/0x733e534a2b8330df4ac10a4f248bbaa81a887492#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminAddress](https://etherscan.io/address/0x733e534a2b8330df4ac10a4f248bbaa81a887492#code) sets a real signer, which with raised limits turns presale on; only the owner can call it. setOnlyEternalHolders skips the signature instead.
- The signer at the block is [0x0000…0001](https://etherscan.io/address/0x0000000000000000000000000000000000000001), an account without code.

## Reviewer notes

### Mechanism

verifiedAddress (contracts/1_Storage.sol, line 83) recovers a signer on line 86 and tests it on line 87 against the signer it keeps in storage (adminAddress() returns 0x0000000000000000000000000000000000000001). Neither isValidSignature selector is in the code, so that account is never asked. setAdminAddress (contracts/1_Storage.sol, line 159) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: maxMintAmount() is 0, so Presale, the signed entry, reverts at line 97 before the signature, and SoulsOnWhitelist() is 0, so it reverts at line 98; paused() is false and onlyWhitelisted() is true. The signer, adminAddress(), is the placeholder 0x0000000000000000000000000000000000000001, so no signature passes the comparison on line 87. The owner, a key-held account with an EIP-7702 delegation that has sent transactions, can name a real signer with setAdminAddress (line 159, onlyOwner) and raise the limits with setMaxMintAmount (line 155) and setWhitelistSoulsOnSell (line 151). onlyEternalHolders() is false; with setOnlyEternalHolders (line 167) the owner can make Presale take the branch on line 100, which checks an NFT balance, and skip the signature checked in the else branch (lines 102-103). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
