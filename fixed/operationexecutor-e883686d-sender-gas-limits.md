---
id: operationexecutor-e883686d-sender-gas-limits
format: 2
title: Relayed OxidePortal withdrawals with tight gas limits run out under EIP-8151
status: candidate
severity: LOW
justification: Real relayed withdrawals had under 1,100 gas spare; the relayers set the limit, and raising it fixes
  it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  name: OperationExecutor
  code: verified
  code_url: https://etherscan.io/address/0xe883686d9ec4e0430f2233a6bf12b2d226a39e19#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the withdrawal relayers re-estimate their gas limits under EIP-8151 before it activates, while pre-freeze
  withdrawals remain.
evidence_level: source
checks:
- id: tx1
  tx: '0xa23e5f0d40bab248c8857bc5689a4ab92fd9b966fc4fe78273fc077d9f4b3fcb'
  to: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  ok: true
  says: a relayed portal withdrawal, gas limit 199,187, sent to the executor; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x311dd3367d252285215de4c743f28a30008fbaed38b2cc0f31ef5c3a25bd441e'
  to: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  ok: true
  says: the last relayed withdrawal found, block 26,275,215, gas limit 232,181; it succeeded
  for:
  - evidence-3
  - justification
  - what
- id: tx3
  tx: '0xf667ba9ca759ae7c3db47dcb88c48704bf76c52fc6f29366cb8efacea1deb6e0'
  to: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  ok: true
  says: a relayed withdrawal at block 26,273,750, gas limit 232,119; it succeeded
  for:
  - justification
  - what
- id: snd1code
  code: '0x58738fca1ce38449300ebf40ab33cdda211e9876'
  is: empty
  says: the first relayer is a plain account that sets its own gas limit
  for:
  - action
- id: snd2code
  code: '0xd05d6cf1f29c095da1b88493413a313a6e1baf1b'
  is: empty
  says: the second relayer is a plain account that sets its own gas limit
  for:
  - action
- id: snd1nonce
  nonce: '0x58738fca1ce38449300ebf40ab33cdda211e9876'
  is: 278
  says: the first relayer has nonce 278 at the block
  for:
  - notes
- id: snd2nonce
  nonce: '0xd05d6cf1f29c095da1b88493413a313a6e1baf1b'
  is: 1437
  says: the second relayer has nonce 1437 at the block
  for:
  - notes
- id: sel
  selector: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  fn: execute(address,bytes,address,uint256)
  says: the executor's code holds the execute selector the withdrawals called
  for:
  - what
- id: exe
  source: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  file: src/periphery/OperationExecutor.sol
  line: 18
  has: Address.functionCall(_target, _data);
  says: execute passes the relayed call to its target
  for:
  - evidence-2
  - what
- id: lowcall
  source: '0xe883686d9ec4e0430f2233a6bf12b2d226a39e19'
  file: node_modules/@openzeppelin/contracts/utils/LowLevelCall.sol
  line: 21
  has: success := call(gas(), target, value, add(data, 0x20), mload(data), 0x00, 0x00)
  says: the call to the target forwards gas with no fixed amount
  for:
  - evidence-2
  - justification
  - what
- id: wd
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 254
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: the portal's withdraw checks a TEE signature
  for:
  - what
- id: rec
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  lines:
  - 633
  - 634
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: the TEE signer is recovered with ECDSA and must be active
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: node_modules/@aztec/l1-artifacts/l1-contracts/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  has: 90526080810186905260019060a0016020604051602081039080840390855afa
  says: the portal's recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-2
  - justification
  - what
- id: gate
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  lines:
  - 282
  - 284
  has: require(_anchorCheckpoint <= $freezeCheckpointNumber, Errors.OxidePortal__CheckpointPastFreeze());
  says: a frozen portal still pays withdrawals from checkpoints up to the freeze
  for:
  - action
  - evidence-3
  - what
- id: frozen
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: $frozen()(bool)
  is: true
  says: the portal is frozen at the block
  for:
  - what
- id: frozennow
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: $frozen()(bool)
  at: 26538999
  is: true
  says: and still frozen at block 26,538,999
  for:
  - evidence-3
  - what
- id: frozelog
  logs: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  topic: '0x6c893ed5e721bcf26bc97b003f48d831620e5c0c52f5145b549800b3f64427a7'
  from: 26275000
  to: 26276999
  count: 1
  says: the portal's Frozen event, at block 26,275,686 (2026-10-26)
  for:
  - evidence-3
  - what
- id: k1nonce
  nonce: '0xdfd008642f54acd44a2a03438a86a25f55c4d3bc'
  is: 0
  says: the first TEE key has nonce 0
  for:
  - notes
- id: k2nonce
  nonce: '0xefc45b71e9432a6149a7d52f11a125a19e3a11dc'
  is: 0
  says: the second TEE key has nonce 0
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e883686d, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the receipts show about 23,300-23,800 gas unused, not 574-1,078. Write: "Real relayed
    withdrawals had limits only 574 to 1,078 gas above the least that succeeds (eth_call at the block before), under
    the 3,100 EIP-8151 adds."; evidence-1: say what 198,613 is. Write: "A relayed withdrawal had a 199,187 gas limit;
    the least that succeeds at block 26,189,547 is 198,613, leaving 574, below the 3,100 more EIP-8151 can charge.";
    action: drop the flat "above 3,100" (AUTHOR.md: no per-signature f (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: OperationExecutor relays OxidePortal 0xdf41...9449 withdrawals with no
    fixed gas; the portal recovers a cold TEE key (+3,100). Relays 0xa23e5f0d, 0x311dd336, 0xf667ba9c had limits
    574-1,078 above the least that succeeds (author''s and refuter''s bisects). Dormant: the portal froze 2026-10-26
    and no withdrawal has run since, but pre-freeze withdrawals stay payable and the TEE keys still sign. LOW PQ-18,
    liveness, candidate (no replays). Refuter objected to the ''left'' wording, ''needed'', the action''s flat figure
    and the missing whose sentence; the reader applied the fixes and resubmitted ACCEPTED.'
related: []
---

## What happens

OperationExecutor relays OxidePortal withdrawals, which need a TEE key's ECDSA signature; no gas is fixed. Relayed withdrawals had limits 574 to 1,078 over the least that passes, under EIP-8151's 3,100. The portal froze 2026-10-26 with the last withdrawal found; a failed relay delays a payout.

## Evidence

- A [relayed withdrawal](https://etherscan.io/tx/0xa23e5f0d40bab248c8857bc5689a4ab92fd9b966fc4fe78273fc077d9f4b3fcb) had a 199,187 gas limit; the least that succeeds is 198,613, leaving 574, below the 3,100 more EIP-8151 can charge.
- [OperationExecutor](https://etherscan.io/address/0xe883686d9ec4e0430f2233a6bf12b2d226a39e19#code) calls the portal with no fixed gas amount; [the portal](https://etherscan.io/address/0xdf410ad448a0f7165181fbdb32f8896f4a0d9449#code) recovers the TEE signature with ECDSA.
- The [last withdrawal found](https://etherscan.io/tx/0x311dd3367d252285215de4c743f28a30008fbaed38b2cc0f31ef5c3a25bd441e) came before the freeze; withdrawals from checkpoints up to the freeze stay payable.

## Reviewer notes

### Mechanism

execute (OperationExecutor.sol line 18) calls its target through Address.functionCall, i.e. call(gas(), ...) (LowLevelCall.sol line 21). Relayers call it with OxidePortal 0xdf410ad448a0f7165181fbdb32f8896f4a0d9449 as target and withdraw as data; withdraw (line 254) recovers the TEE signer with ECDSA.recover (line 633; a STATICCALL to address 1 with GAS) and requires a binding. Both TEE keys have nonce 0 and the access lists are empty, so the recovery pays the cold 3,100 surcharge. Smallest passing limits by eth_call bisect at the block before (not re-runnable): 0xa23e5f0d...3fcb (sender 0x58738fca...9876) 198,613 of 199,187 (574 spare); 0xf667ba9c...b6e0 (same sender) 231,126 of 232,119 (993); 0x311dd336...441e (sender 0xd05d6cf1...af1b) 231,103 of 232,181 (1,078). gasUsed (175,913 for 0xa23e5f0d) is after refunds. Out of gas in the portal reverts the executor's call and the whole transaction. The portal froze at block 26,275,686 (no unfreeze); _enforceFreezeGate (lines 278-289) still lets withdraw pay messages up to the freeze. Its WithdrawalOrRefund events from 26,051,097 to 26,538,999: 412 withdrawals, 411 in transactions to this executor, the last at 26,275,215; after the freeze only refunds (320).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the executor's call and the portal's recovery forward gas with no fixed amount.
- Ruled out: a path closed for good: frozen, but withdraw still pays withdrawals up to the freeze; dormant (none found from 26,275,216 to 26,538,999).
- Ruled out: the portal's TEE key notice is the separate card oxideportal-df410ad4-rotate-signer-before-migrating; the tight transactions call this executor.
- Ruled out: post-freeze refunds through this executor: it sent no DAI from 26,275,218 to 26,538,999.

### Questions

- No replay of the three transactions is in the dossier. Please add today, eip8151 and eip8151_more_gas runs; until then failure rests on the bisects against the cold 3,100 surcharge, and the fix on the code forwarding all but 1/64 of the gas.
- Does any withdrawal from before the freeze (26,275,686) remain unclaimed in the Outbox? If none can, the path is closed for good and the row is not affected.
- The executor also relayed about 2,600 calls to other targets (Multicall3, 0x03b21bba8e75a1bd0354c5ecbec078cf59c85343, 0x3b5d8c731364902eafa46be327afb044c10c5952 and others); whether any recovers a signature on a tight limit was not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
