---
id: contract-2fcec0d5-fixed-gas-recovery
format: 2
title: 'Token''s roll game can never draw under EIP-8151: its proof check has fixed gas'
status: candidate
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  code: bytecode
  code_url: https://etherscan.io/address/0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire the roll game and tell players to stop rolling before EIP-8151 activates; its fixed gas cannot change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sel
  selector: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize proof callback
  for:
  - evidence-1
  - what
- id: proof-prefix
  bytecode: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  has: 7f4c00000000000000000000000000000000000000000000000000000000000000
  says: the callback checks the Ledger proof prefix byte 'L' before the proof check
  for:
  - evidence-1
  - what
- id: winner
  bytecode: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  has: debf20cc3076b61eb4f3c15975aab71e4d1a8e8bcb8d4060d313b032cc836fa4
  says: the code emits Winner(address,address,uint256,uint256,uint256), the draw event
  for:
  - what
- id: roll-sel
  selector: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  fn: roll(uint256)
  says: the contract has roll(uint256), open to any token holder
  for:
  - action
  - what
- id: roll-sizes
  bytecode: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  has: 600a82148061085b5750606482145b8061086757506103e8
  says: roll accepts an amount of 10, 100 or 1000 tokens only
  for:
  - what
- id: oar
  storage: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the contract uses Provable's mainnet resolver 0x1d3b...06ed
  for:
  - what
- id: connector
  storage: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: and Provable's connector 0x3dbd...fcf6
  for:
  - what
- id: no-proxy
  storage: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  fn: owner()(address)
  is: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  says: the owner is 0x67de...8589
  for:
  - notes
- id: ownercode
  code: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  min: 501
  says: the owner has sent at least 501 transactions
  for:
  - notes
- id: takeall
  selector: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  fn: takeAll()
  says: the code has takeAll, the owner's withdrawal
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: rolls
  storage: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the roll counter is 20
  for:
  - notes
- id: draws
  storage: '0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000013'
  says: the draw counter is 19
  for:
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Provable's first sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was at 63,418 at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: it was at 63,426 at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - notes
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the connector's admin is an account with no code
  for:
  - notes
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-2fcec0d5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified token with a Provable roll game: the only ecrecover call gives the precompile a constant
    3,000 gas and the callback reverts unless the proof passes, so no roll is drawn under EIP-8151; no proxy, upgrade
    or setter. PQ-14 CRITICAL, re-rated from MEDIUM. Holds 0 ETH, 20 rolls and 19 draws recorded; dormant, the connector
    admin could register a sender. Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas confirms a constant 3,000-gas CALL to 0x01 in the bytecode; no-proxy and no-upgrade show it cannot change, so every draw fails under EIP-8151"
  claims: "eb7057e9fb0c10ae9771f838aac3fc08c90162c7b3be0915e0922f4059ec8ff9"
related: []
---

## What happens

A player rolls with 10, 100 or 1,000 tokens and the game asks Provable for a random number. The reply draws only after its proof passes a signature check with a fixed 3,000 gas, which fails for every signature under EIP-8151. Provable's known senders are silent since early 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0#code) calls the signature precompile with a constant 3,000 gas inside the oracle reply's proof check.
- The [contract](https://etherscan.io/address/0x2fcec0d5976e7bab9390a98ab5c148719eb56ee0#code) has no proxy slot and no upgrade function, so the 3,000 gas cannot change.

## Reviewer notes

### Mechanism

Unverified ERC-20 (name() BULLSHITTOKEN) with an Oraclize randomDS game. roll(n) accepts n of 10, 100 or 1000 (bytecode at 0x084d), queues the player in mappings at slots 9 and 10 under counter slot 11, moves n tokens to the owner (decompiled) and requests a random number with a Ledger proof. __callback(bytes32,string,bytes) (0x038e) checks msg.sender against the connector's cbAddress, checks the proof prefix 'LP' and version 1, and runs the randomDS proof check; only on success does it take the next queued entry (counter slot 12), emit Winner and pay the winner half the ETH balance. The proof check verifies the session, app and Ledger keys through safer_ecrecover at 0x45bc, whose CALL to 0x01 has the constant gas PUSH2 0x0bb8 (0x45e5). A static call graph of the jump targets reaches 0x45bc from both __callback entries and from no other entry (roll, getRandom, transfer, awardToken, takeAll, addGame). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, verifySig returns false for v 27 and 28, and no roll is drawn. At the block: slot 11 is 20 and slot 12 is 19 (decompiled reading: 20 rolls queued, 19 drawn, so the proof path ran in the past and one roll waits), the contract holds 0 ETH, and the owner 0x67de...8589 is an account with no code and nonce 501.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: 3,000 is a constant in the bytecode, the EIP-1967 slot is empty and the code has no upgradeTo.
- Ruled out: funds locked: the contract holds 0 ETH at the block, and the owner (no code, nonce 501) has takeAll to withdraw the balance without a signature (decompiled).
- Ruled out: a draw without the proof: the static call graph reaches the recovery only from the two __callback entries; roll and getRandom only request randomness, and Winner is emitted only after the proof check (decompiled).
- Ruled out: path closed for good: anyone can still roll, and the Provable connector's admin (an account with no code) can register a callback sender with addCbAddress, so the draw path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
