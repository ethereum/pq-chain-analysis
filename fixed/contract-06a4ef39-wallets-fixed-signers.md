---
id: contract-06a4ef39-wallets-fixed-signers
format: 2
title: Wallet holding 19 ETH locks once four of its five fixed owners take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move to real code; nobody can replace them, so funds must move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  code: decompiled
  code_url: code/0x2743f758e8212287c1af08447957bee1d5fcd567005b986a307678c0fb73ef25.sol
  copies: 74
  family: cd61b9c1f06011b88b0a15a37fb04339
  upgradeable: 'no'
value:
  usd: 34884
  basis: held
activity:
  txs_90d: 1378
impact: funds-locked
action: Move the funds to a wallet with changeable signers before a fourth of its five owners moves to real code.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  has: 6080604052600436106100c75760003560e01c8063843b1a0911610074578063c0ee0b8a1161004e578063c0ee0b8a1461077e578063c1278cc514610846578063f0b9e5ba1461088d576100c7565b8063843b1a091461054857806398ad68a71461055d578063bba85f2814610735576100c7565b8063158ef93e116100a5578063158ef93e1461044657806360b5bb3f1461046f5780637db218b714610521576100c7565b806308405166146101505780630adcf4641461019a578063150b7a0214610373575b
  says: the dispatcher lists nine functions; none replaces an owner after initialisation
  for:
  - notes
- id: req
  bytecode: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the relayed spend reverts unless signerNum signatures are given
  for:
  - justification
  - what
- id: owner
  bytecode: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: every recovered signature must belong to a stored owner
  for:
  - what
- id: distinct
  bytecode: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  has: 5369676e696e67206f776e657273206d75737420626520646966666572656e742e
  says: a repeat signer is refused
  for:
  - what
- id: init
  bytecode: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize refuses a second call, so owners are set only once
  for:
  - justification
  - what
- id: num
  call: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  fn: signerNum()(uint256)
  is: '2'
  says: two owner signatures are needed per spend
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initcall
  call: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  fn: initialized()(bool)
  is: true
  says: the wallet is initialised
  for:
  - notes
- id: inittx
  tx: '0x1d3c4cb83bfc806ea00cf5459f899ddbdd13ed220dca8ef097105ed0b6f52456'
  to: '0x1d88a8d54785d0e36e2ec1d2635c1203da836c37'
  ok: true
  says: the factory call that initialised this wallet with five owners and signerNum 2
  for:
  - what
- id: own1
  storage: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  slot: '0xe209a6abc48eb343696a1a9279444d2947ea88ae14d55a04a919baedb2308ba1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x8c3e51d25516b52bb782aaa4dfd9316bbe72450b is a stored owner (owners mapping, slot 1)
  for:
  - action
  - what
- id: code1
  code: '0x8c3e51d25516b52bb782aaa4dfd9316bbe72450b'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: own2
  storage: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  slot: '0x4f3b3dc11fee302039781933c4cdcf6956354aa3b13474cec3a16070fd0f612c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xb523c33122234bc88b92e0035b6adc83db4e3f17 (a signer seen in a real call) is a stored owner
  for:
  - action
  - what
- id: code2
  code: '0xb523c33122234bc88b92e0035b6adc83db4e3f17'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: own3
  storage: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  slot: '0xb0bb5edeffcf1ee412335eea4f8306539460bc9b2f6837a3147d948274f68113'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x2f44fe97cf756e89dfb97d3dd6e02fa7fc9a7be1 (the other signer seen) is a stored owner
  for:
  - action
  - what
- id: code3
  code: '0x2f44fe97cf756e89dfb97d3dd6e02fa7fc9a7be1'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: own4
  storage: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  slot: '0x307da0439ef9db439cd449c9e9cac300b78c68e4079972c3078c5301a14e91ac'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0a3305eb193f61376a80d042013caa301d03e1c0 is a stored owner (owners mapping, slot 1)
  for:
  - action
  - what
- id: code4
  code: '0x0a3305eb193f61376a80d042013caa301d03e1c0'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: own5
  storage: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  slot: '0xc270479959d09e996f2802566a9107d8c4d93e9d6c4c8daf75a5bc110b842bfb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9f355762f20125bb7a2fad4931d9983d8a52d62d is a stored owner (owners mapping, slot 1)
  for:
  - action
  - what
- id: code5
  code: '0x9f355762f20125bb7a2fad4931d9983d8a52d62d'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  is: '19330835785892992002'
  says: the wallet holds 19.33 ETH
  for:
  - evidence-2
- id: tx1
  tx: '0x8d8b8d81b20dee8c2ed268cd81d50fff5b1288219a6f26c12ca0e45d4c2c9159'
  to: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  ok: true
  says: a real spend on this address succeeded, recovering two of the five owners
  for:
  - notes
- id: copy-code
  bytecode: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  has: 6080604052600436106100c75760003560e01c8063843b1a0911610074578063c0ee0b8a1161004e578063c0ee0b8a1461077e578063c1278cc514610846578063f0b9e5ba1461088d576100c7565b8063843b1a091461054857806398ad68a71461055d578063bba85f2814610735576100c7565b8063158ef93e116100a5578063158ef93e1461044657806360b5bb3f1461046f5780637db218b714610521576100c7565b806308405166146101505780630adcf4641461019a578063150b7a0214610373575b
  says: the copy that was replayed runs byte-identical code
  for:
  - evidence-1
- id: replay-tx
  tx: '0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d'
  to: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  ok: true
  says: the replayed spend is a direct call to a copy of this wallet
  for:
  - notes
- id: replay-today
  replay: '0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d'
  run: eip8151
  ok: true
  says: the same spend passes under EIP-8151 when nobody migrates
  for:
  - evidence-1
- id: replay-code
  replay: '0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d'
  run: eip8151_signer_code
  ok: false
  says: the same spend reverts under EIP-8151 once the signer has real code
  for:
  - evidence-1
  - what
- id: replay-deleg
  replay: '0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d'
  run: eip8151_signer_delegated
  ok: true
  says: it still passes when that signer only has an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-06a4ef39-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (19 ETH): its setup transaction stored five owners and a spend needs any two
    owners'' ECDSA signatures; owners fixed. Locks once four of the five take real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. The first refuter found the author''s 2-of-2 reading wrong; the author corrected it to 2-of-5 and a second
    refuter agreed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out on ECDSA signatures from two of its five fixed owners, recovered from a relayed spend; owners are set once, at init. An owner with real code stops counting (a delegation still counts); once four of five have real code, only one remains and two signatures are unreachable.

## Evidence

- [A real spend](https://etherscan.io/tx/0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d) on a copy of this wallet's code reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2) holds 19.33 ETH and needs 2 of its 5 owners; all five hold no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler's control flow is unreliable but its revert strings and storage reads match the bytecode). initialize (0x60b5bb3f) sets the owner flags and signerNum once and reverts 'This contract has already been initialized.' on a second call; initialized() (0x158ef93e) reads that flag, true at the block. The initialising call (tx 0x1d3c4cb8…) wrote five owner addresses into the owners mapping and set signerNum to 2. The relayed spend (0x0adcf464) recovers signerNum (2) ECDSA signatures from the calldata, reverting 'Message was not signed by enough number of signers.' if fewer are given, 'Signer must be the owner.' unless each recovered address is one of the five stored owners, and 'Signing owners must be different.' on a repeat signer; only then does it send ETH or a token and bump spendNonce. No function in the dispatcher rewrites the owner flags or signerNum after initialisation. Because any 2 of the 5 owners suffice, an owner taking real code does not by itself block a spend: the wallet locks only once 4 of the 5 stored owners have real code, leaving at most one usable signature. A real spend on a byte-identical copy of this code (0xffb78b2d039dfa18edabbf93a987fc3d9094afdd) shows the recovery itself reverts once a signer has real code and still passes with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the dispatcher has no ERC-1271 selector; the spend only ever calls ecrecover-style recovery.
- Ruled out: a function that replaces an owner or signerNum: only initialize writes the owner flags, and it refuses once already initialized.
- Ruled out: an upgrade: the tool reads this address as not a proxy; no delegatecall in the dispatcher.
- Ruled out: a fixed gas amount for the recovery: the only two call-outs with GAS forward all remaining gas to the recipient, not the recovery (the precompile call itself is inline, not reached via CALL/STATICCALL).
- Ruled out: breaks under the change alone: the replayed spend succeeds under EIP-8151 with nobody migrating (gas 89,064 vs 84,104 today).
- Ruled out: that this card speaks for every copy: the 73 other addresses running this code have their own owners and balances; the replayed spend went to the copy 0xffb78b2d039dfa18edabbf93a987fc3d9094afdd, not this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
