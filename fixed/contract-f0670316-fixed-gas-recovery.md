---
id: contract-f0670316-fixed-gas-recovery
format: 2
title: 'Provable randomDS proof check fails for good: ecrecover gets a fixed 3,000 gas'
status: confirmed
severity: CRITICAL
justification: The runtime code calls the ecrecover precompile with a literal 3,000 gas, and the bytecode has no
  proxy slot.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  code: decompiled
  code_url: code/0x4e2d0868808394cb8c9fa555f2695cfcace71913b3390d8b16a5277ac7d98094.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xdcab943ee2012671d11d0439d9758e39d77deb24'
value:
  usd: 29
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move this topic-assignment service to a contract giving ecrecover full gas; the creator can withdraw the
  ETH meanwhile.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  has: 6001610bb8f1
  says: the runtime code pushes address 1 and a literal 3,000 gas immediately before a CALL (PUSH1 0x01, PUSH2 0x0bb8,
    CALL)
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: withdraw
  call: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  data: '0xed583078'
  from: '0xdcab943ee2012671d11d0439d9758e39d77deb24'
  is: ''
  says: the creator can empty the contract's ETH (simulated)
  for:
  - action
  - whose
- id: withdrawx
  call: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  data: '0xed583078'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused ("You must be the creator of this Topic")
  for:
  - action
  - whose
- id: creator
  call: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000dcab943ee2012671d11d0439d9758e39d77deb24'
  says: the stored creator address
  for:
  - action
- id: creatorcode
  code: '0xdcab943ee2012671d11d0439d9758e39d77deb24'
  is: empty
  says: the creator is an account with no code
  for:
  - action
- id: creatornonce
  nonce: '0xdcab943ee2012671d11d0439d9758e39d77deb24'
  is: 75
  says: the creator has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  is: '15939221687800700'
  says: ETH held at the block
  for:
  - whose
- id: ownsender
  tx: '0xbdbf7bde5198afb95395656d4f56fbde1ab7d0bc01087719d158e889ae904bd1'
  to: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  ok: true
  says: a 2020 query to this contract was sent by 0x000042425e06b0b1e8e20a811c91d6864608324b, Provable's second
    known callback sender
  for:
  - evidence-2
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender, which answered this contract, is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: topic
  bytecode: '0xf067031675997b0a1d576bedc8fca65dc8f9353f'
  has: 556e61626c6520746f20706572666f726d2072616e646f6d20746f7069632061737369676e6d656e74
  says: 'the code reverts with ''Unable to perform random topic assignment'': a topic-assignment service, not a
    game with draws'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f0670316-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified random-topic-assignment service: its Provable callback''s proof recovers with a literal
    3,000 gas, no proxy or setter, so under EIP-8151 the callback never settles; Provable dormant (its query was
    answered by the second known sender, now unregistered). Only the creator deposits and withdraws: whose operator.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objections (whose; not a game)
    were applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6001610bb8f1 send a literal 3,000 gas to address 1 in the Ledger proof check; no proxy slot and none of the ten selectors sets that gas."
  claims: "2b69144d0348d68e48ad3edee174fd208f6425cf77635cab6dfb14790d321c4f"
related: []
---

## What happens

The callback checks a Ledger proof with a fixed 3,000 gas to hand out a random topic; under EIP-8151 every recovery fails and no assignment settles. Provable's two known senders, silent since early 2022, are not registered; its admin can register one. The second sender answered this contract.

## Evidence

- [runtime bytecode](https://etherscan.io/address/0xf067031675997b0a1d576bedc8fca65dc8f9353f) has PUSH1 0x01 PUSH2 0x0bb8 CALL: a fixed 3,000 gas sent to address 1, the ecrecover precompile.
- [a past query](https://etherscan.io/tx/0xbdbf7bde5198afb95395656d4f56fbde1ab7d0bc01087719d158e889ae904bd1) was answered by Provable's second known callback sender, now unregistered.

## Reviewer notes

### Mechanism

The unverified contract runs the standard Oraclize/Provable usingOraclize library: it resolves the mainnet resolver (0x1d3b2638...06ed, present as a literal address in the runtime code) to the connector 0x3dbdc81a...fdcf6, then checks the caller against the connector's cbAddress() before accepting a callback (decompiled.sol, the getAddress/cbAddress staticcall sequence). The random-proof signature check calls the ecrecover precompile with PUSH1 0x01 PUSH2 0x0bb8 CALL ahead of the comparison: a literal 3,000 gas, below EIP-8151's up-to-6,100 cost, so every recovery call fails and no proof ever verifies once the change is live. The decompiled selectors (0x27dc297e, 0x38bbfa50, 0x3d2e83f0, 0x811f287e, 0x8f3737d2, 0x902701b7, 0xccb40d8f, 0xec634e27, 0xed583078, 0xf0f22eb4) include no setter that reaches this gas value: it is a literal, and the contract is not a proxy. A creator-only check (msg.sender == the stored creator, reverting "You must be the creator of this Topic") gates a no-argument function (selector 0xed583078) that sends the whole ETH balance to the caller: simulated from the creator, it succeeds; from another address, it reverts with that message. A real query on 2020-06-02 (block 9,587,735) was answered by Provable's second known callback sender (0x000042425e06b0b1e8e20a811c91d6864608324b), which has sent nothing since block 14,000,000 (2022-01-13).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no setter among the contract's ten selectors touches it, the gas is a literal CALL operand, and there is no proxy (EIP-1967 slot empty, and the tool reads upgradeable: no).
- Ruled out: locked funds: the stored creator can withdraw the whole ETH balance with the no-argument function at selector 0xed583078 (simulated), without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas recovery, so it is covered by this card.
- Ruled out: the callback path is dormant, not closed for good: the connector's admin can register a callback sender again (same mainnet connector as the other Provable sweep cards, confirmed present as a literal in this contract's own bytecode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
