---
id: contract-504cf021-fixed-gas-recovery
format: 2
title: A token dice game can never settle a roll once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal in code that is not a proxy and has no upgrade path, so nothing can fix
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  code: bytecode
  code_url: https://etherscan.io/address/0x504cf0215aeb20ef058a79880e2a5bfd8525254f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire the game, or redeploy it with a signature check that forwards all gas, before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tries
  bytecode: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  has: 601b878761479d56
  says: the proof check calls the 3,000-gas recovery routine at 0x479d with v=27 (and again with v=28)
  for:
  - evidence-1
  - what
- id: cb3
  selector: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize proof callback is in the dispatcher
  for:
  - what
- id: rollsel
  selector: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: roll(uint256)
  says: roll is in the dispatcher
  for:
  - what
- id: noproxy
  storage: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: noupgrade
  selector: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: owner()(address)
  is: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  says: the owner is 0x67de...8589
  for:
  - action
- id: ownercode
  code: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  min: 501
  says: the owner has sent at least 501 transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: rollrev
  call: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: roll(uint256)()
  args:
  - 100
  from: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  reverts: true
  says: a roll of 100 tokens by the largest holder reverts at the block
  for:
  - notes
- id: rolls
  storage: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: twenty rolls have been recorded
  for:
  - what
- id: settled
  storage: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: twenty rolls have been settled, so none is pending
  for:
  - what
- id: forcesel
  selector: '0x504cf0215aeb20ef058a79880e2a5bfd8525254f'
  fn: forceRoll()
  says: the owner's forceRoll is in the dispatcher
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the Oraclize resolver names connector 0x3dbd...fcf6
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known callback sender is not registered at the block
  for:
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known callback sender is not registered either
  for:
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
  says: the connector's admin is an account without code
  for:
  - notes
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector can register a callback sender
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
- who: r-504cf021, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified BULLSHITTOKEN dice game: the 3,000-gas ecrecover call (0x47c2) is in the Oraclize
    proof check; a failed proof retries twice then stops, and the owner''s forceRoll only asks again, so no roll
    settles under EIP-8151; not a proxy, no upgrade. PQ-14 CRITICAL, re-rated from MEDIUM. Holds 0 ETH, 20 rolls
    all settled; dormant. Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed 3,000-gas ecrecover in the oracle proof check is in bytecode (gascall, tries) with no proxy or upgrade path (noproxy, noupgrade): PQ-14, dormant not closed"
  claims: "6e381dd9dd376f326319b9da876655fd36536a9badcada12deba04b1bfc0365f"
related: []
---

## What happens

Holders spend tokens on rolls that Oraclize randomness settles; it checks the oracle's proof with a fixed 3,000-gas ecrecover. Under EIP-8151 that check always fails, so no roll settles. It holds no ETH, no roll is pending, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x504cf0215aeb20ef058a79880e2a5bfd8525254f#code) calls address 1 with a constant 3,000 gas, inside the oracle proof check.
- The [contract](https://etherscan.io/address/0x504cf0215aeb20ef058a79880e2a5bfd8525254f#code) is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly and a decompiler. roll(uint256) (0x1f7b4f30) accepts 100 or 1,000 tokens (10 only above 128 ETH held), moves them to the owner, records the roller at mapping slot 9 under counter slot 0xb, and asks Oraclize for a randomDS number. The proof callback __callback(bytes32,string,bytes) (0x38bbfa50) requires msg.sender to be the connector's cbAddress(), checks the 'LP' 0x01 proof prefix, then verifies the proof signatures through a routine at 0x479d that calls address 1 with a literal 3,000 gas (PUSH2 0x0bb8 CALL at 0x47c6), called with v=27 and v=28. The routine reads its output buffer, which holds the hash when the call fails, so under EIP-8151 the recovered address never matches and the proof is rejected. Only a passing proof reaches the code that reads the roller at slot 9 under counter slot 0xc, increments 0xc and may pay half the balance. Slots 0xb and 0xc are both 20: twenty rolls made, twenty settled, none pending. The owner (an account without code, 501 transactions) also has forceRoll, which re-queries the same oracle path, takeAll and addGame; none changes the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: the EIP-1967 slot is empty, upgradeTo is absent, and the 3,000 gas is a PUSH2 operand, not a stored setting.
- Ruled out: Path closed for good: roll reverts at the block because the contract holds no ETH to pay the oracle fee, but an eth_call with 10 ETH given to the contract by state override succeeds, and receiveFromGame and the fallback accept ETH from any sender in the same kind of eth_call. The connector's admin 0xa35f...61cb has no code and can register a callback sender with addCbAddress, so the path is dormant, not closed.
- Ruled out: A pending roll whose stake would be stuck: slots 0xb and 0xc are equal (20), so no roll waits for a callback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
