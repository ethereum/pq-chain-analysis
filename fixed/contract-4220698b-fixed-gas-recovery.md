---
id: contract-4220698b-fixed-gas-recovery
format: 2
title: 'Betting game''s draw fails at EIP-8151: its proof check has fixed 3,000 gas'
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant in code with no proxy slot or upgrade function, so no draw can complete
  again.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: cbsel
  bytecode: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  has: 806338bbfa5014
  says: the proof-checked callback selector 0x38bbfa50 is in the dispatcher
  for:
  - what
  - notes
- id: proofrevert
  bytecode: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  has: 5b90506000151581151514156106205760006000fd
  says: the callback reverts when the proof check returns false
  for:
  - evidence-2
  - justification
  - what
  - notes
- id: setwinner
  bytecode: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  has: 5b0601600a819055506106ed61088d56
  says: after the proof passes, the callback stores the winning number in slot 0x0a and calls distributePrizes
  for:
  - evidence-2
  - what
  - notes
- id: noproxy
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes
- id: no-admin-slot
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
- id: no-beacon-slot
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0'
  says: the EIP-1967 beacon slot is empty
  for:
  - justification
  - notes
- id: no-eip1822-slot
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: '0'
  says: the EIP-1822 implementation slot is empty
  for:
  - justification
  - notes
- id: no-zos-impl-slot
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0'
  says: the ZeppelinOS implementation slot is empty
  for:
  - justification
  - notes
- id: no-zos-admin-slot
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0'
  says: the ZeppelinOS admin slot is empty
  for:
  - justification
  - notes
- id: noupgrade
  selector: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - notes
- id: noupgrade-call
  selector: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade-and-call function
  for:
  - justification
  - notes
- id: no-owner
  selector: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
  - notes
- id: no-admin
  selector: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: admin()
  absent: true
  says: the code has no admin function
  for:
  - justification
  - notes
- id: no-transfer-ownership
  selector: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: transferOwnership(address)
  absent: true
  says: the code has no ownership-transfer function
  for:
  - justification
  - notes
- id: code-size
  code: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  is: contract
  bytes: 14177
  says: the runtime code is 14,177 bytes at the block
  for:
  - notes
- id: oar
  storage: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the mainnet Provable resolver
  for:
  - what
  - notes
- id: bets
  call: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: numberOfBets()(uint256)
  is: 0
  says: no bet is open at the block
  for:
  - what
  - notes
  - whose
- id: pot
  call: '0x4220698be33a9738898f430018f28aeceecaa6ff'
  fn: totalBet()(uint256)
  is: 0
  says: the pot is empty at the block
  for:
  - what
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4220698be33a9738898f430018f28aeceecaa6ff'
  is: 0
  says: the game holds no ETH
  for:
  - what
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver names connector 0x3dbd...fcf6
  for:
  - what
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first known sender is not a registered callback sender
  for:
  - what
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first sender's count at block 12,000,000
  for:
  - what
  - notes
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
  - notes
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
  - notes
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count at block 14,000,000 (2022-01-13)
  for:
  - what
  - notes
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: silent since January 2022'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4220698b-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: Unverified, non-upgradeable betting game. Its Provable proof check recovers through a call to precompile
    1 with a constant 3,000 gas, so under EIP-8151 every callback reverts and no draw completes, with nobody migrating.
    That makes it PQ-14 fixed-gas-recovery, not a fixed signer, and PQ-14 with no update path is CRITICAL (was HIGH).
    It holds no ETH and has no open bet, and Provable''s known senders have been silent since January 2022. I trimmed
    the mechanism to the proof path and resubmitted; a fresh refuter agreed. Filed as a candidate (option A on #661);
    its check by another participant is listed on #209.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas shows a constant 3,000 gas call to address 1; proofrevert and setwinner show the callback reverts on a failed proof before the draw; noproxy and noupgrade show no update path"
  claims: "d053e47e63ab347c00d7fc393bcea501a1e48b1b6d1a10b9fff41b8fa5c6be8c"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The callback's proof check calls address 1 with a literal 3,000 gas (PUSH2 0x0bb8 at 0x2e9d, CALL at 0x2ea0); the six proxy slots are empty and there is no owner, upgrade or code-changing opcode."
  claims: "632e060a712df8a5b36ab9d5f8370e5725636f7294bedb30c1f6720b197f6a72"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: no bet is open at the block, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "60eebe9f0b8bf76176540bb5ea3e5ba26024a6f9e0f2b267196be5591b7ad3bd"
related: []
---

## What happens

This betting game sets its winning number in Provable's callback, after a proof check with a fixed 3,000 gas per signature. Under EIP-8151 that check costs more, so every callback reverts and no draw completes. No bet is open, and Provable's known senders have sent nothing since January 2022.

## Evidence

- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code) calls address 1 with a constant 3,000 gas (0x0bb8), the Provable proof-check idiom.
- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code): the callback reverts when the random proof fails, before it sets the winning number.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x38bbfa50, __callback(bytes32,string,bytes), runs the Oraclize randomDS modifier at 0x03fa: it reverts unless the proof starts with 'L','P',1, then calls the proof check (0x0e23) and reverts at 0x061f when it returns false. The proof check verifies the session key and the result with verifySig (0x1d34), which recovers through safer_ecrecover at 0x2e72: CALL to address 1 with the constant gas 0x0bb8 (3,000), its success flag ignored. Under EIP-8151 a successful recovery costs 3,200 warm or 6,100 cold, so the call fails and the compared address is never the proof's key. Only after the proof passes does the callback set the winning number (slot 0x0a). There is no DELEGATECALL, no proxy slot and no upgrade function, so the 3,000 gas cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999; runtime code 14,177 bytes there and at block 26,595,336 (byte-identical, keccak 0x9545fee6…), so the code has not been replaced.
- The gas: a linear disassembly puts MSTORE PUSH1 0x20 DUP2 PUSH1 0x80 DUP4 PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL at instruction boundaries (PUSH2 at 0x2e9d, CALL at 0x2ea0, address 1, value 0, 128 bytes in, 32 out); it is the only call whose address operand is a push of 1, and the only PUSH2 0x0bb8 in the code.
- Ruled out: the row's fixed-signer reading: the proof's root key is a constant in the code (PUSH32 at 0x230b), but nothing needs a key holder to migrate; the fixed 3,000 gas breaks every proof on activation day, which decides the pattern.
- Ruled out: an ERC-1271 or code-size path for the proof's signer: none; the recovered address is compared with the address of the public key carried in the proof.
- Ruled out: an update path: the EIP-1967 implementation, admin and beacon slots, the EIP-1822 slot and both ZeppelinOS slots are empty; the code has no upgradeTo, upgradeToAndCall, owner, admin or transferOwnership selector, and no DELEGATECALL, CALLCODE, CREATE, CREATE2 or SELFDESTRUCT (linear disassembly), so no function can change the literal. The dispatcher has 13 selectors: game getters, bet(uint256), generateNumberWinner, distributePrizes and the two callbacks.
- Ruled out: an implementation used by proxies: the address holds its own state (resolver in slot 0, connector in slot 1, network name in slot 2, maxAmountOfBets 11, fixedBet 100 wei) and the dossier lists no proxies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #851: the 3,000-gas CALL at 0x2ea0 is at an instruction boundary, six proxy slots zero, no owner or upgrade selector, no code-changing opcode; PQ-14 with no update path is CRITICAL whatever it holds.
- 2026-12-12: value.whose set to users and backed by the call showing the game's open bets (task #2225).
