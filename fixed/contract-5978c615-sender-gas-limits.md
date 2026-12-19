---
id: contract-5978c615-sender-gas-limits
format: 2
title: Vault withdrawals sent with tight gas limits set before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Only withdrawals whose sender set a tight limit before activation fail; a new estimate carries the
  cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  code: bytecode
  code_url: https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 737808
  whose: users
  basis: held
activity:
  txs_90d: 354
impact: liveness
action: Tell withdrawing users and their wallets to re-estimate gas limits set before EIP-8151 before sending.
evidence_level: bytecode
checks:
- id: allgas
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 0390855afa
  says: the recovery precompile is called with all remaining gas (SUB SWAP1 DUP6 GAS STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-compare
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address in slot 0x0b
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  slot: '0xb'
  is: '0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  says: the stored signer is 0x1620e292...77abb
  for:
  - evidence-1
  - what
- id: withdraw-sel
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 6311bd1621
  says: the dispatcher routes selector 0x11bd1621, the withdrawal the real transactions call
  for:
  - notes
- id: userid
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 55736572204944206d7573742062652067726561746572207468616e2030
  says: 'deposits carry a user ID: the vault holds its users'' deposits'
  for:
  - whose
- id: tx1
  tx: '0xb1a00dcd88c2e562d8021de5a4f25df6bdc349cbfaa79bab71c1c5080b2459de'
  to: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  ok: true
  says: a real withdrawal sent to this address succeeds today
  for:
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x251cf046c8c89f0b4eb02d96ca453d4d0e9f9012b65c0c3974e0d5e0838963e2'
  to: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  ok: true
  says: another real withdrawal, from another sender, succeeds today
  for:
  - justification
- id: wd-event
  logs: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  topic: '0x884edad9ce6fa2440d8a54cc123490eb96d2768479d49ff9c7366125a9424364'
  from: 26397469
  to: 26397469
  count: 1
  has: 0000000000000000000000009fc2f8335d828322933c602d444b97740b38fd2b0000000000000000000000000000000000000000000000000429d069189e0000
  says: in that block this address emitted Withdraw(address,uint256) paying 0.3 ETH to 0x9fc2...fd2b, the withdrawal's
    sender
  for:
  - evidence-2
  - what
  - whose
- id: rec-event
  logs: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  topic: '0x955c8321a133c69c01a4992099118f44403a1e8dc52981b91cd5274667386aa1'
  from: 26397469
  to: 26397469
  count: 1
  has: 0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb
  says: the same withdrawal logged the recovered signer 0x1620e292...77abb
  for:
  - evidence-2
- id: sender1
  code: '0x9fc2f8335d828322933c602d444b97740b38fd2b'
  is: empty
  says: that withdrawal's sender is an account without code, which sets its own gas limit
  for:
  - action
  - evidence-2
  - what
- id: sender2
  code: '0xad559da6d9af8d4765223003a5a4226715506567'
  is: empty
  says: the other withdrawal's sender is also an account without code
  for:
  - action
- id: unpaused
  storage: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the pause start is unset: the vault is not paused at the block'
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  is: '381578451809999999858'
  says: the vault holds about 381.58 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery to up to 6,100 gas
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5978c615, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified vault (bytecode evidence, candidate; 381.58 ETH; not paused). Its withdrawal (0x11bd1621)
    recovers one signature (all gas) against the signer in slot 0x0b; senders (accounts without code) set their
    own limits, estimated per transaction (7 of 17 recent withdrawals used limit = gas used + 5,707; the rest x1.25
    or x1.5). The reentrancy lock refunds 2,800, so peak headroom on a bare estimate is ~2,907 < 3,100 for the one
    cold recovery: withdrawals estimated before activation and mined after it fail. LOW PQ-18, impact liveness;
    a failed withdrawal can be resent (request id marked only on success). No replay exists for this family, so
    the action gives no number (the reader cannot add replay runs). Separate from this address''s fixed-signer card.
    Refuter agreed with no objection (minor: 4 of 17 were sent by a third party for a recipient, who still set their
    own limit).'
related: []
---

## What happens

This vault pays a withdrawal when one signature recovers to the signer it stores; users send the withdrawal themselves and set its gas limit. The recovery gets all remaining gas, so under EIP-8151 a withdrawal costs up to 3,100 gas more and one sent with less spare runs out.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) calls the recovery precompile with all remaining gas and compares the result with the stored signer.
- [A real withdrawal](https://etherscan.io/tx/0xb1a00dcd88c2e562d8021de5a4f25df6bdc349cbfaa79bab71c1c5080b2459de), sent by its recipient, recovers the signer and pays 0.3 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x11bd1621 (amount, user ID, recipient, flag, hash, signature) recovers the signature with the precompile at two sites (0x116e and 0x12dc), each STATICCALL given GAS, and requires the result to equal the address in slot 0x0b (0x1620e292...77abb, no code, nonce 0). It then sends ETH with a CALL given GAS and emits Withdraw(address,uint256). No gas amount is fixed anywhere on the path: all four calls in the runtime forward GAS, so no fixed-gas issue exists here. Users send their own withdrawals: in 0xb1a00dcd... (block 26,397,469) and 0x251cf046... (block 26,351,140) the sender is the recipient, an account without code. Both receipts read: limit 90,285, gasUsed 84,578; a third, 0xc022f750..., limit 90,293 for 84,586. Two different senders set the same limit for the same use, so limits track gas used: wallets estimate per transaction. The reentrancy guard (slot 0 set to 2 and back to 1) earns a refund, so the gas needed during execution is above gasUsed; the spare in these limits is close to the 3,100 more that one cold recovery costs under EIP-8151. A fresh estimate after activation includes it; a limit estimated before and mined after may fall short. The vault is not paused at the block (slot 2, the pause start, is 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery (a different issue): both recovery sites and both value calls forward GAS (bytecode 0390855afa at the recovery sites).
- Ruled out: a relayer or keeper setting the limit: the two withdrawals read were sent by their own recipients, accounts without code.
- Ruled out: a replay to cite: the dossier lists no replay for this code family; the old note's replay of 0xb1a00dcd... could not be re-run, so the card stays bytecode evidence.
- Ruled out: the fixed-signer notice on this address (findings/contract-5978c615-fixed-signer.md, INFORMATIONAL): a separate root issue about the stored signer moving to real code; the reader links the two.

### Questions

- The dossier lists no replay of 0xb1a00dcd88c2e562d8021de5a4f25df6bdc349cbfaa79bab71c1c5080b2459de (block 26,397,469, limit 90,285, gasUsed 84,578). The old note says it fails under EIP-8151 as sent and passes with more gas. Please add its today, eip8151 and eip8151_more_gas runs so the card can cite them and give the gas it used more.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
