---
id: contract-17e410df-guardian-signatures
format: 2
title: "Dola pools pay withdrawals on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged signatures pay out the whole pool; Dola's own governance message can put another adapter in this one's place."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  name:
  project:
  label:
  code: decompiled
  code_url: code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Register an adapter with post-quantum checks as the pool's spender, and delete this one, by a governance message."
evidence_level: source
checks:
- id: "core"
  call: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receivewithdraw-fn"
  selector: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "receiveWithdraw(bytes)"
  says: "the adapter pays a withdrawal on a message"
  for: [what, evidence-1, justification]
- id: "relayer-on"
  call: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "registeredRelayers(address)(bool)"
  args: ["0x252cde02ec05bb96381fec47dcc8c58c49499681"]
  is: true
  says: "the relayer that sent the last withdrawal is still registered"
  for: [what, notes, evidence-1]
- id: "real-pay"
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000aa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"]
  from: 22780561
  to: 22780561
  min: 1
  says: "a real withdrawal paid WBTC out of the pool"
  for: [what, evidence-1, notes]
- id: "real-tx"
  tx: "0x1d7b5f3fcf9723fe75c8bded26b843385511919f605c8aa1a8c08e340f55f467"
  to: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  ok: true
  says: "that withdrawal carried a guardian-signed message"
  for: [evidence-1, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "gov-register"
  selector: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "registerSpender(bytes)"
  says: "a governance message can add a spender to the pool"
  for: [evidence-3, justification, notes, action]
- id: "gov-delete"
  selector: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "deleteSpender(bytes)"
  says: "a governance message can delete a spender"
  for: [evidence-3, justification, notes, action]
- id: "pool-register"
  selector: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "registerSpender(address)"
  says: "the pool lets a spender register another one"
  for: [evidence-3, justification, notes, action]
- id: "spender-now"
  call: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "allSpenders(uint256)(address)"
  args: ["0"]
  is: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  says: "this adapter is the pool's first spender"
  for: [evidence-3, notes]
- id: "spender-only"
  call: "0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc"
  fn: "allSpenders(uint256)(address)"
  args: ["1"]
  reverts: true
  says: "the pool has no second spender"
  for: [notes]
- id: "emitter-sui"
  call: "0x17e410df2f4c54785d05b18bb58a312047620bf9"
  fn: "registeredEmitters(uint16)(bytes32)"
  args: ["21"]
  is: "0xabbce6c0c2c7cd213f4c69f8a685f6dfc1848b6e3f31dd15872f4e777d5b3e86"
  says: "the adapter takes messages from this contract on Sui (Wormhole chain 21)"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay or mint path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "e50e912b288c22cfdb9b1236073bbc708eafe97810c5b800261fe2f9076a0aa4"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled adapter passes a guardian-signed governance message from Dola's Sui contract to the pool, which lets Dola register another spender and delete this adapter."
  claims: "28bb7d411044abcb0f68149ea35bd6ba70479cca020ddb1dbed25ce9ae6c237a"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-17e410df-rotate-signer-before-migrating
---

## What happens

This adapter has Dola's pool pay a withdrawal when one of its relayers hands in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys and a relayer's key can empty the pool.

## Evidence

- [receiveWithdraw](code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol) has Wormhole's core bridge verify a message a [relayer](https://etherscan.io/address/0x252cde02ec05bb96381fec47dcc8c58c49499681) sends, then has the [pool](https://etherscan.io/address/0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc) pay the user it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- A message from Dola's contract on Sui can [register another spender](code/1379ac53f8611b172c4ba0db7b727c4d8be71279e24fc39d28e8452176d5cc0d.sol) on the [pool](https://etherscan.io/address/0xaa8b23b45cb51ce8f49d7757ff27ba397d05b6fc#code) and delete this one.

## Reviewer notes

### Mechanism

Decompiled code. receiveWithdraw requires a registered relayer as sender, calls the core bridge's parseAndVerifyVM and has the pool 0xaa8b23b4 transfer the tokens. A relayer is a plain account whose public key is on chain, so its key falls to the same attacker. Relayers and spenders are themselves changed by governance messages the guardians sign, and nothing changes the core bridge's address. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 10,619 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x17e410df2f4c54785d05b18bb58a312047620bf9: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the relayer check stopping a forger: the relayer's key is ECDSA too.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: Dola's side can. The adapter's registerSpender and deleteSpender pass a guardian-signed governance message on to the pool, so a new adapter with post-quantum checks can replace this one, which is today the pool's first and only spender. The only emitter read as registered is on Wormhole chain 21, Sui. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on its team's own message, no longer on the Wormhole guardians.
