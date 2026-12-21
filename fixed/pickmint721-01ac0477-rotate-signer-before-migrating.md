---
id: pickmint721-01ac0477-rotate-signer-before-migrating
format: 2
title: 'PickMint721: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every token is minted. If the token''s owner burns some, a signer with real code breaks mints of the freed ids.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01ac0477868f2d2c45066cec49ad774a13a5f0ef'
  name: PickMint721
  code: verified
  code_url: https://etherscan.io/address/0x0e621774e4319a0c53c8871648fb7d5832e02929#code
  proxy_of: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  copies: 2
  family: eb97639c34f803ef15ced3750d04bfa0
  upgradeable: 'no'
  admin: '0xcf0949bf6d2adf8032260fd08039c879cf71c128'
value:
  usd: 30
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  file: contracts/libraries/SignatureProtected.sol
  line: 28
  has: ECDSA.recover(generateHash(packedParams), signature) ==
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  file: contracts/libraries/SignatureProtected.sol
  line: 19
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x01ac0477868f2d2c45066cec49ad774a13a5f0ef'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: The signer it keeps in storage is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0e621774e4319a0c53c8871648fb7d5832e02929'
  file: contracts/mint/PickMint721.sol
  lines:
  - 64
  - 68
  has: 'require( _ids[i] > 0 && _ids[i] <= maxSupply, "Invalid ID to be minted" ); if (!erc721Contract.exists(_ids[i])) {'
  says: mint, the signed entry, takes only ids from 1 to maxSupply and mints only those that do not exist yet
  for:
  - what
  - justification
  - notes
- id: guard-max
  call: '0x01ac0477868f2d2c45066cec49ad774a13a5f0ef'
  fn: maxSupply()(uint256)
  is: 100
  says: The minter may mint ids 1 to 100
  for:
  - what
  - evidence-2
  - notes
- id: guard-max-fixed
  call: '0x01ac0477868f2d2c45066cec49ad774a13a5f0ef'
  data: '0xd638aefb000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Contract already initialized.
  says: init, the only writer of maxSupply, cannot run again
  for:
  - what
  - notes
- id: guard-token
  call: '0x01ac0477868f2d2c45066cec49ad774a13a5f0ef'
  fn: erc721Contract()(address)
  is: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  says: The minter mints into this token
  for:
  - what
  - notes
- id: guard-state
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: totalMinted()(uint256)
  is: 100
  says: The token has minted 100 tokens at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-burned
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: totalBurned()(uint256)
  is: 0
  says: The token has burned none
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-first
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: exists(uint256)(bool)
  args:
  - 1
  is: true
  says: Id 1 exists
  for:
  - what
  - notes
- id: guard-state-last
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: exists(uint256)(bool)
  args:
  - 100
  is: true
  says: Id 100 exists
  for:
  - what
  - notes
- id: guard-setter
  source: '0xe03833691a4a9ba9b825ed18b83df25a63db1ec2'
  file: contracts/libraries/ProtectedMintBurn.sol
  line: 51
  has: 'function addBurner(address _burner) external onlyOwner {'
  says: The token's owner can name a burner
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-burn
  source: '0xe03833691a4a9ba9b825ed18b83df25a63db1ec2'
  file: contracts/tokens/Base721.sol
  line: 89
  has: 'function burn(uint256[] memory _ids) external onlyBurner burnIsNotLocked {'
  says: A burner can burn any ids, which frees them to be minted again
  for:
  - what
  - notes
- id: burn-unlocked
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: isBurnLocked()(bool)
  is: false
  says: Burning is not locked at the block
  for:
  - what
  - notes
- id: owner
  call: '0xede1c295ab917b08db4b1ede500f3b86269979e2'
  fn: owner()(address)
  is: '0xcf0949bf6d2adf8032260fd08039c879cf71c128'
  says: The token's owner can reopen minting by naming a burner
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xcf0949bf6d2adf8032260fd08039c879cf71c128'
  is: empty
  says: The token's owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xcf0949bf6d2adf8032260fd08039c879cf71c128'
  min: 1
  says: The token's owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: mint (PickMint721.sol:44-95) needs ECDSA.recover == signerAddress; ids 1-100 all exist, and the token owner EOA can add a burner (burn unlocked) to free ids; setSignerAddress rotates"
  claims: "2ee3ac20f796b0eb0acfc4407da643781c747fcfc47d2015b32ffe69155f11e2"
related: []
---

## What happens

PickMint721 checks the signer's ECDSA signature for mints, but nothing is left to mint: every id it may mint exists. The token's owner can free ids by naming a burner; then a signer that takes real code breaks mints. EIP-7702 delegations still work. setSignerAddress changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0x0e621774e4319a0c53c8871648fb7d5832e02929#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x0e621774e4319a0c53c8871648fb7d5832e02929#code) changes the signer; only the owner can call it. Every id is minted, and only the [token's owner](https://etherscan.io/address/0xe03833691a4a9ba9b825ed18b83df25a63db1ec2#code) can name a burner to free one.
- The signer at the block is [0xe16c…e2a2](https://etherscan.io/address/0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

validateSignature (contracts/libraries/SignatureProtected.sol, line 23) recovers a signer on line 28 and tests it on line 28 against the signer it keeps in storage (signerAddress() returns 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/libraries/SignatureProtected.sol, line 19) writes it. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint takes only ids 1 to maxSupply() = 100 and mints those that do not exist (contracts/mint/PickMint721.sol, lines 64 to 68); maxSupply has no setter and init cannot run again. The token has minted 100 and burned none, and exists() returned true for each of ids 1 to 100 at the block (read here one by one; ids 1 and 100 are checks), so nothing is left to mint. The token's owner, an account without code that has sent transactions, can name a burner with addBurner (contracts/libraries/ProtectedMintBurn.sol, line 51, onlyOwner), whose burn (contracts/tokens/Base721.sol, line 89; burning is not locked) frees ids; the path is not closed for good. It last recovered a signature on record on 2025-09-26, recovering 0xe16c…e2a2; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
