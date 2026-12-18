---
id: publicmint-8d424add-rotate-signer-before-migrating
format: 2
title: 'PublicMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints are sold out. If the owner adds rocks, a signer with real code breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  name: PublicMint
  code: verified
  code_url: https://etherscan.io/address/0x8d424add62c34784e027ccc34f29ada0c45d34a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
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
  source: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  file: contracts/PublicMint.sol
  line: 88
  has: ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  file: contracts/PublicMint.sol
  line: 91
  has: ) == signerAddress,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  file: contracts/PublicMint.sol
  line: 43
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  fn: signerAddress()(address)
  is: '0x859b00074befc8bede1f47e82ef240a85205ce59'
  says: The signer it keeps in storage is 0x859b00074befc8bede1f47e82ef240a85205ce59 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x859b00074befc8bede1f47e82ef240a85205ce59'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  file: contracts/PublicMint.sol
  line: 107
  has: 'require(_totalAvailableRocks > 0, "Sold out");'
  says: mint, the signed entry, reverts unless rocks are left
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  fn: totalAvailableRocks()(uint256)
  is: 0
  says: At the block no rocks are left, so the guard fails
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  file: contracts/PublicMint.sol
  line: 64
  has: 'function setAvailableRocks(uint256[15] memory _availableRocks) external onlyOwner {'
  says: The owner can add rocks with setAvailableRocks
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  fn: owner()(address)
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The owner, who can reopen it, is 0x76c5…9126
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  is: empty
  says: The owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
- id: rocks-contract
  call: '0x8d424add62c34784e027ccc34f29ada0c45d34a1'
  fn: rocksContract()(address)
  is: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  says: mint mints through the rock contract 0xedc2…4ce9
  for:
  - what
  - notes
- id: minter-condition
  source: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  file: contracts/Rocks.sol
  line: 108
  has: ') external onlyMinter contractIsNotFrozen {'
  says: The rock contract mints only for an address on its minter list
  for:
  - what
  - notes
- id: minter-0
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 0
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The first minter is the owner, not this contract
  for:
  - what
  - notes
- id: minter-1
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 1
  is: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  says: The second minter is another address, not this contract
  for:
  - what
  - notes
- id: minter-end
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 2
  reverts: true
  says: The minter list has two entries, so this contract is not a minter
  for:
  - what
  - notes
- id: minter-setter
  source: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  file: contracts/Rocks.sol
  line: 73
  has: 'function addMinterAddress(address _minterAddress) external onlyOwner {'
  says: The rock contract's owner can add a minter
  for:
  - what
  - notes
- id: rocks-owner
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: owner()(address)
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The rock contract has the same owner
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ECDSA.recover with stored signerAddress (PublicMint.sol:88-91); no 1271 selector; owner-only setSignerAddress (line 43); signer 0x859b\u2026ce59 has no code"
  claims: "e710244bfbd74a9d4b4276d9d3d81f5f15fed33e152db61eeb31738baad90c48"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers vs signerAddress (EOA) at PublicMint.sol:88-91 and reverts Sold out at 107 (totalAvailableRocks 0); owner can setAvailableRocks and addMinterAddress on Rocks"
  claims: "50fe366d41d3cd56450c8383bc4119dcaee600257ff91bd882df9303e553d9c6"
related: []
---

## What happens

PublicMint checks the signer's ECDSA signature for mints, but mints are sold out and the rock contract no longer lets it mint. The owner can add rocks and let it mint again; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x8d424add62c34784e027ccc34f29ada0c45d34a1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setAvailableRocks](https://etherscan.io/address/0x8d424add62c34784e027ccc34f29ada0c45d34a1#code) change the signer and add rocks to the sold-out mint, which is off; only the owner can call them.
- The signer at the block is [0x859b…ce59](https://etherscan.io/address/0x859b00074befc8bede1f47e82ef240a85205ce59), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/PublicMint.sol, line 80) recovers a signer on line 88 and tests it on line 91 against the signer it keeps in storage (signerAddress() returns 0x859b00074befc8bede1f47e82ef240a85205ce59). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PublicMint.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalAvailableRocks() is 0, so mint, the signed entry, reverts at line 107 ("Sold out"). The owner, an account without code that has sent transactions, can add rocks with setAvailableRocks (line 64). mint also calls the rock contract 0xedc2…4ce9, whose mint (contracts/Rocks.sol, line 108) needs a listed minter; its two minters do not include this contract, and the same owner can add it with addMinterAddress (line 73). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
