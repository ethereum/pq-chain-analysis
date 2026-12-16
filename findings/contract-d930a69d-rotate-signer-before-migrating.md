---
id: contract-d930a69d-rotate-signer-before-migrating
format: 2
title: ACP trades stop if the settlement key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the key's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  code: bytecode
  code_url: https://etherscan.io/address/0xd930a69d4d499a66995bf68ae617b0f450269237#code
  copies: 2
  family: c2dd49f7f544cc9a2d81853170b561c3
  upgradeable: 'no'
  admin: '0xc3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signing key with setAuthorizer before the account holding it takes real code.
evidence_level: bytecode
checks:
- id: settle
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  data: '0x6518d5405ee6120a8062568e483a8e7fcc8fda341d69d4cd1940d980de8e51a25a6d1b22000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000ee3882d7a0dc1367e000000000000000000000000000000000000000000000000000000006aacc19e00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ab18ce123df2c7c5197279986342bad32defb3f6053291aaee672d8a4104b6803ead904961ea04481dba4b2ae58b837a1120f7cc9f8061509875db73832bb91b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x84d1cedb18212680b5152e1a541f66cb0a1ad19e'
  at: 26002052
  is: 0x
  says: the settlement call of a real order succeeds at the block just before that order settled
  for:
  - evidence-1
  - what
- id: keydiff
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  data: '0x6518d5405ee6120a8062568e483a8e7fcc8fda341d69d4cd1940d980de8e51a25a6d1b22000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000ee3882d7a0dc1367e000000000000000000000000000000000000000000000000000000006aacc19e00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ab18ce123df2c7c5197279986342bad32defb3f6053291aaee672d8a4104b6803ead904961ea04481dba4b2ae58b837a1120f7cc9f8061509875db73832bb91b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x84d1cedb18212680b5152e1a541f66cb0a1ad19e'
  at: 26002052
  override:
    '0xd930a69d4d499a66995bf68ae617b0f450269237':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0xaf610693'
  says: the same call reverts when slot 3 holds another address, so the recovered address is compared with that
    slot
  for:
  - evidence-1
  - what
- id: key
  storage: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  slot: '0x3'
  is: '0x00000000000000000000000068b3eaed7305ab80140a9b5ebc06a028acb87f48'
  says: storage slot 3 holds the key the settlement compares with
  for:
  - evidence-1
  - what
- id: eoa
  code: '0x68b3eaed7305ab80140a9b5ebc06a028acb87f48'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  fn: owner()(address)
  is: '0xc3111C43726dFe5BDb4C6A71220fF4c6cb69E61b'
  says: owner() answers the address that setAuthorizer accepts
  for:
  - action
  - evidence-3
- id: rotate
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  fn: setAuthorizer(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0xc3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
  is: 0x
  says: setAuthorizer called by the owner does not revert
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notowner
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  fn: setAuthorizer(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setAuthorizer called by another account reverts with the owner check's error
  for:
  - action
  - evidence-3
- id: paused
  call: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  fn: paused()(bool)
  is: false
  says: the settlement path is not paused at the block
  for:
  - evidence-3
- id: gas
  bytecode: '0xd930a69d4d499a66995bf68ae617b0f450269237'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the recovery precompile takes all remaining gas, not a fixed amount
  for:
  - justification
  - what
- id: tx
  tx: '0xfd5e7458310f68f38e7f921c37db3e88e231f178b2f2cbe7e15b2330dccc6174'
  to: '0xdb9B1e94B5b69Df7e401DDbedE43491141047dB3'
  ok: true
  says: the transaction that carried that order's settlement succeeded
  for:
  - evidence-2
- id: acp
  logs: '0x104e363ac6521e55a24ae724855362acec3febe6'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26002053
  to: 26002053
  topics:
  - '0x00000000000000000000000084d1cedb18212680b5152e1a541f66cb0a1ad19e'
  - '0x000000000000000000000000c3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
  count: 1
  has: 00000000000000000000000000000000000000000000000ee3882d7a0dc1367e
  says: the ACP token transferred from the caller to the treasury in that block
  for:
  - evidence-2
  - what
- id: usdt
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26002053
  to: 26002053
  topics:
  - '0x00000000000000000000000084d1cedb18212680b5152e1a541f66cb0a1ad19e'
  - '0x000000000000000000000000c3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000000f4240
  says: USDT transferred from the caller to the treasury in that block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d930a69d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The ACP settlement desk at 0xd930a69d settles orders for its treasury: the caller pays ACP and USDT
    and one stored key must sign. A real order''s settlement call passes only while the stored key sits in its slot
    and is refused with another address there (the pair of calls with the slot-3 override at block 26,002,052);
    the cited transaction moved the caller''s ACP and USDT to the treasury. setAuthorizer replaces the key, only
    the owner 0xc3111… can call it, the desk is not paused, and both the key 0x68b3… and the owner are accounts
    with no code. A signer whose account takes real code stops recovering, so settlement fails until the owner rotates
    the key: PQ-17 migration notice, INFORMATIONAL; the code is unverified, so the card is a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. A real ACP order settles only while the stored key sits in its slot and is refused with another address there (the pair of calls with the slot-3 override at block 26,002,052); the cited transaction moved the caller's ACP and USDT to the treasury; setAuthorizer is owner-only and the owner is 0xc3111\u2026, an account with no code, as is the stored key; the desk is not paused. The pinned-block call reverts on the order's used mark and deadline, which the notes state rather than hide. The code is unverified, so bytecode evidence and candidate status are right, and the notice is INFORMATIONAL."
  claims: "065ccc91b69496dd06a14f5bb2e7fc684cc6a8f50d6a87c33e0974e039f043dd"
related: []
---

## What happens

This contract settles ACP orders for its treasury: the caller pays ACP and USDT, and one stored key must sign. That key is an ordinary account; once it takes real code its signatures stop recovering and every settlement fails until the owner replaces it. An EIP-7702 delegation keeps it working.

## Evidence

- A real order's settlement call passes only while the stored key is in its slot, and is refused with another address there ([code](https://etherscan.io/address/0xd930a69d4d499a66995bf68ae617b0f450269237#code)).
- An order settled through the desk moved the caller's ACP and USDT to the treasury ([transaction](https://etherscan.io/tx/0xfd5e7458310f68f38e7f921c37db3e88e231f178b2f2cbe7e15b2330dccc6174)).
- The desk is not paused; setAuthorizer replaces the key, only the owner can call it, and the key is an ordinary account with no code ([code](https://etherscan.io/address/0xd930a69d4d499a66995bf68ae617b0f450269237#code)).

## Reviewer notes

### Mechanism

Unverified code: read from the runtime bytecode at block 26,438,999 and from calls. 0x6518d540(uint256,bool,uint256,uint256,bytes) is the only function that moves value. It refuses a call while the pause bit (slot 3, bit 160) is set, while the order is marked used (mapping at slot 4) or past its deadline, then builds the digest keccak256("\x19Ethereum Signed Message:\n32" || keccak256(abi.encode(RULE, chainid, address(this), the order's fields and the caller))) and calls the precompile at 0x01 by STATICCALL with all remaining gas. The recovered address must equal the low 160 bits of slot 3, else it reverts with 0xaf610693; the recover helper reverts with 0xf645eedf when the precompile returns nothing. It then marks the order used, moves ACP (0x104e...) and USDT (0xdac1...) with transferFrom, compares the treasury's balances before and after (revert 0xa66158b7) and emits an event. setAuthorizer(address) (0x058a628f) writes slot 3 and requires the caller to be slot 1, the owner (revert 0x118cdaa7); renounceOwnership reverts with 0xc52a9bd3.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: not a fixed gas amount: the precompile is called with GAS immediately before the STATICCALL, so nothing fails on activation day and this is a migration notice, not a break at activation.
- Ruled out: not the caller's own key or a per-order user key: the comparison target is the stored key, and a real order's signature is refused once slot 3 holds another address. That call was run at block 26,002,052, the block before the order settled, because at the finding's block the order is marked used and past its deadline and the same call reverts on those guards.
- Ruled out: no other function moves funds: setAuthorizer, the pause flag, acceptOwnership and transferOwnership touch no token or ETH balance, and renounceOwnership reverts.
- Ruled out: the key is not already dead: 0x68b3... holds no code and has sent no transaction, which the registry presumes live, and the owner 0xc3111... has sent 13 transactions and can replace it at any time.
- Ruled out: the contract holds no ETH and no priced token at the block, so no funds sit here; what stops is the settlement service and the treasury's intake.
- Ruled out: one other address runs this code; this card is about this address's own state and use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
