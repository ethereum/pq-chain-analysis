---
id: contract-90801ee6-rotate-signer-before-migrating
format: 2
title: Gateway messages stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Guardians with code cannot vouch in someone else's call; the owner can point this contract at a new verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x90801ee62982507b8b077b0051123d979b89a20a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x90801ee62982507b8b077b0051123d979b89a20a#code
  proxy_of: "0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x36190c0c8059be8baee3c47ba233fb7ff12a597a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new Wormhole verifier, or replace this validator in the gateway, before guardian accounts take real code.
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner's direct call 0x6384255b writes the verifier (bytecode 0x5ee, the 2023 transaction, a simulated repoint), so PQ-17 covers it without unfixed; every other claim holds."
  claims: "3000f3d5125a954094778235121030e261c087a5586a780ba0f4a02eeec8a5c7"
related: []
checks:
- id: impl
  storage: '0x90801ee62982507b8b077b0051123d979b89a20a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f20d30d065551f66e0f27f2fc1bdfa8464f291b5'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5'
  has: 'c0fd8bde'
  says: 'the implementation calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: admin
  storage: '0x90801ee62982507b8b077b0051123d979b89a20a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000036190c0c8059be8baee3c47ba233fb7ff12a597a'
  says: 'the proxy admin can upgrade the implementation'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0x36190c0c8059be8baee3c47ba233fb7ff12a597a'
  fn: owner()(address)
  is: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-2
- id: setter
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  data: '0x6384255b00000000000000000000000098f3c9e6e3face36baad05fe09d375ef1464288b00000000000000000000000000000000000000000000000000000000000000c900000000000000000000000081de988079b1899cb73694f0c04efc59b51c9bdc'
  from: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  is: '0x'
  says: 'the owner can call 0x6384255b, which takes the Wormhole core, a finality value and the gateway'
  for:
  - justification
  - what
  - evidence-2
  - action
  - notes
- id: setter-other
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  data: '0x6384255b00000000000000000000000098f3c9e6e3face36baad05fe09d375ef1464288b00000000000000000000000000000000000000000000000000000000000000c900000000000000000000000081de988079b1899cb73694f0c04efc59b51c9bdc'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can call it'
  for:
  - evidence-2
  - notes
- id: core-before
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  fn: wormhole()(address)
  is: '0x0000000000000000000000000000000000000000'
  at: 18338730
  says: 'the verifier was unset one block before the owner called 0x6384255b'
  for:
  - evidence-2
  - notes
- id: core-after
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  at: 18338731
  says: 'the verifier is Wormhole core in the block of that call'
  for:
  - evidence-2
  - notes
- id: setter-tx
  tx: '0x6280d593433144aa6fc9ad7922ce40959c980887dbd2b70302c2dd7228da811b'
  to: '0x90801ee62982507b8b077b0051123d979b89a20a'
  ok: true
  says: 'the owner called 0x6384255b in block 18,338,731'
  for:
  - evidence-2
  - notes
- id: own-owner
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  fn: owner()(address)
  is: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  says: 'this contract, its proxy admin and the gateway have the same owner'
  for:
  - justification
  - evidence-3
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: gateway
  call: '0x90801ee62982507b8b077b0051123d979b89a20a'
  data: '0xcef3af0f'
  is: '0x00000000000000000000000081de988079b1899cb73694f0c04efc59b51c9bdc'
  says: 'the gateway that calls this contract is 0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  for:
  - what
  - evidence-3
  - notes
- id: validator
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  data: '0xe35b6f1b0000000000000000000000000000000000000000000000000000000000002ee10000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000090801ee62982507b8b077b0051123d979b89a20a'
  says: 'the gateway lists this contract as its second validator for chain 12001'
  for:
  - what
  - evidence-3
  - notes
- id: validator-before
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  data: '0xe35b6f1b0000000000000000000000000000000000000000000000000000000000002ee10000000000000000000000000000000000000000000000000000000000000001'
  at: 18350000
  is: '0x000000000000000000000000284a4912a39dd710994347cb63853e297f45564f'
  says: 'at block 18,350,000 (October 2023) that place held another validator, 0x284a4912'
  for:
  - evidence-3
  - notes
- id: gateway-owner
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  fn: owner()(address)
  is: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  says: 'the gateway owner is the account that owns this proxy admin'
  for:
  - evidence-3
  - action
  - notes
- id: disable-chain
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  data: '0x33e670120000000000000000000000000000000000000000000000000000000000002ee1'
  from: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  is: '0x'
  says: 'the gateway owner can clear chain 12001 of its validators'
  for:
  - justification
  - action
  - notes
- id: disable-chain-other
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  data: '0x33e670120000000000000000000000000000000000000000000000000000000000002ee1'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can clear it'
  for:
  - notes
- id: set-validators
  call: '0x81de988079b1899cb73694f0c04efc59b51c9bdc'
  data: '0x8a78d2fe0000000000000000000000000000000000000000000000000000000000002ee4000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f8ba83c4b494cce3ef793d1501a7d3a01791dbbe000000000000000000000000000000000000000000000000000000000000000200000000000000000000000045b3ab6a18283af7ac0c5b6dab3bac4a77f15e85000000000000000000000000284a4912a39dd710994347cb63853e297f45564f'
  from: '0xb52cdb81efaec65b6289ecfcdfa037cb67a29347'
  is: '0x'
  says: 'the gateway owner can set the validators of a chain that has none'
  for:
  - justification
  - action
  - notes
- id: no-transfer
  bytecode: '0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5'
  has: 'a9059cbb'
  absent: true
  says: 'the implementation has no ERC-20 transfer selector'
  for:
  - what
  - notes
- id: no-transferfrom
  bytecode: '0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5'
  has: '23b872dd'
  absent: true
  says: 'the implementation has no ERC-20 transferFrom selector'
  for:
  - what
  - notes
- id: no-approve
  bytecode: '0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5'
  has: '095ea7b3'
  absent: true
  says: 'the implementation has no ERC-20 approve selector'
  for:
  - notes
---

## What happens

This contract checks Wormhole messages for a cross-chain gateway and holds no funds. It counts guardian signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, messages stop until the owner sets another verifier or replaces this validator.

## Evidence

- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- The owner sets the verifier by a direct call, and did so in [October 2023](https://etherscan.io/tx/0x6280d593433144aa6fc9ad7922ce40959c980887dbd2b70302c2dd7228da811b).
- The [gateway](https://etherscan.io/address/0x81de988079b1899cb73694f0c04efc59b51c9bdc#code) lists this contract as one of two validators for a chain; the same owner put it there in place of another.

## Reviewer notes

### Mechanism

The check, 0xf90cc436, runs only for the gateway in slot 0x66 and calls the Wormhole core's parseAndVerifyVM. Under EIP-8151 a guardian whose account has real code recovers nothing there and cannot vouch in a call someone else sends, so once seven of the 19 have migrated the 13-signature quorum fails and messages stop; with six or fewer, the rest can still rotate the set.

The owner 0xb52cdb81 can point the contract at another verifier by a direct call: 0x6384255b(address, uint8, address) writes the Wormhole core (slot 0x65), the finality value (0x69) and the gateway (0x66). The committed decompilation shows that function empty, which is wrong. The new verifier has to exist first.

No funds can be locked here. The implementation has one CALL, at 0x3d6, which pays the Wormhole core its message fee; no DELEGATECALL; and no ERC-20 transfer, transferFrom or approve selector.

The gateway 0x81de9880 keeps a list of validators per chain, and this contract is the second of two for chains 12001, 12002 and 12003. Its owner, the same account, can clear a chain (0x33e67012) and set new validators (0x8a78d2fe). This contract replaced 0x284a4912 for chain 12001 between blocks 18,350,000 and 18,362,300 (October 2023). Impact liveness.

### Checks

- Covered by the amended EIP-8151: the owner replaces the verifier by a direct call (0x6384255b returns from the owner and reverts from another account; wormhole() went from zero to the core in the block of the owner's call).
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The gateway owner's two calls were run at the block: clearing chain 12001 returns, and setting two validators on the unused chain 12004 returns; clearing from another account reverts.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.
- 2026-12-21: #4222 (third reader): bytecode walk found no admin token exit; kept a candidate with a narrower question.
- 2026-12-21: #4321 (fourth reader): no token exit exists, because the contract holds no funds, so impact liveness. The owner replaces the verifier by a direct call, which earlier readings missed: covered, moved to fixed/.
