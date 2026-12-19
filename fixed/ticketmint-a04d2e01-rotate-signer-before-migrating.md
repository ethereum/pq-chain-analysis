---
id: ticketmint-a04d2e01-rotate-signer-before-migrating
format: 2
title: 'TicketMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Rock mints are off. If the owner lists TicketMint as a minter, a signer with real code breaks rock mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  name: TicketMint
  code: verified
  code_url: https://etherscan.io/address/0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d#code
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
  source: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  file: contracts/TicketMint.sol
  line: 166
  has: ECDSA.recover(generateMessageHash(_fromTimestamp, _toTimestamp, address(this)), _signature) ==
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  file: contracts/TicketMint.sol
  line: 120
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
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
- id: guard-call
  source: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  file: contracts/TicketMint.sol
  line: 223
  has: rocksContract.mint(msg.sender, _ids, _amounts);
  says: mint, the signed entry, ends by minting rocks through the rocks contract
  for:
  - what
  - justification
  - notes
- id: guard-target
  call: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  fn: rocksContract()(address)
  is: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  says: The rocks contract at the block is 0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9
  for:
  - what
  - notes
- id: guard-condition
  source: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  file: contracts/Rocks.sol
  line: 37
  has: 'require(isAllowed, "Minter: caller is not an allowed minter");'
  says: The rocks contract's mint, through onlyMinter, reverts unless the caller is in minterAddresses
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 0
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The first minter is the owner's account, not TicketMint
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-2
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 1
  is: '0x38b9996376cffec77362fccb1cd15ba43c210db8'
  says: The second minter is another address, not TicketMint
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-end
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: minterAddresses(uint256)(address)
  args:
  - 2
  reverts: true
  says: The list has only two entries, so TicketMint is not a minter and the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-frozen
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: isFrozen()(bool)
  is: false
  says: The rocks contract is not frozen, so its mint can still run once TicketMint is a minter
  for:
  - notes
- id: guard-setter
  source: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  file: contracts/Rocks.sol
  line: 73
  has: function addMinterAddress(address _minterAddress) external onlyOwner {
  says: The rocks contract's owner can add TicketMint as a minter with addMinterAddress
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9'
  fn: owner()(address)
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The rocks contract's owner, who can reopen it, is the same account that owns TicketMint
  for:
  - what
  - evidence-2
  - notes
- id: owner-ticketmint
  call: '0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d'
  fn: owner()(address)
  is: '0x76c54c77a58c376ff9533b3582b1f73c49049126'
  says: The same account owns TicketMint
  for:
  - notes
- id: owner-no-code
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (TicketMint.sol:166) accepts only an ECDSA signature from stored signerAddress 0x859b\u2026ce59 (no code); owner-only setSignerAddress (line 120) replaces it; no 1271 selector."
  claims: "f9bbe31a4795ead9fe93d27836a6744a02e08feef62c37ca5d25d41472590ca7"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (TicketMint.sol:157-223) ends in rocksContract.mint, onlyMinter (Rocks.sol:37); minterAddresses holds 2 other addresses, Rocks not frozen; addMinterAddress (73) is onlyOwner, owner a live EOA"
  claims: "c253c16621487c5a923f3bc907ff4bdd26b64f1d1b52e20e2cbee88115f1870e"
related: []
---

## What happens

TicketMint checks the signer's ECDSA signature for rock mints, but they are off: the rocks contract does not list it as a minter. Its owner can add it; then a signer that takes real code breaks rock mints. EIP-7702 delegations still work. setSignerAddress changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xa04d2e019fc4f97645bb85d24dd2fed1bd39846d#code) changes the signer; rock mints are off until the owner calls [addMinterAddress](https://etherscan.io/address/0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9#code) on the rocks contract.
- The signer at the block is [0x859b…ce59](https://etherscan.io/address/0x859b00074befc8bede1f47e82ef240a85205ce59), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/TicketMint.sol, line 157) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage (signerAddress() returns 0x859b00074befc8bede1f47e82ef240a85205ce59). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/TicketMint.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint ends at line 223 by calling the rocks contract (rocksContract() is 0xedc227ad7fef4a2c6dbc2303a5732087314a4ce9), whose mint reverts at Rocks.sol line 37 unless the caller is in minterAddresses; that list holds two other addresses and not TicketMint, so every mint reverts after the signature check. The rocks contract is not frozen. Its owner, the account without code that has sent transactions and also owns TicketMint, can add TicketMint with addMinterAddress (Rocks.sol line 73); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
