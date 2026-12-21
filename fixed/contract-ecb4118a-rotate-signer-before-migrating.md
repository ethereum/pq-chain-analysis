---
id: contract-ecb4118a-rotate-signer-before-migrating
format: 2
title: This dormant farm's signing key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: its rewards overflow. If the owner restarts it, deposits and harvests rest on one key the
  owner can replace.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  code: bytecode
  code_url: https://etherscan.io/address/0xecb4118a02564efb3d5330a75b48b7f1159e00c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
value:
  usd: 484
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with dev() before the current key's account takes real code, if the farm is restarted.
evidence_level: bytecode
checks:
- id: deposit-cmp
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 6002549091506001600160a01b03166122e78661153961153461152687612a7c565b6001600160a01b0316146122fa57600080fd
  says: deposit loads the key from slot 2, recovers the signer and reverts unless the two are equal
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: harvest-cmp
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 6002549091506001600160a01b031661153e8661153961153461152687612a7c565b61152f87612b80565b612c58565b612d62565b612d6d565b6001600160a01b03161461155157600080fd
  says: harvest hashes its arguments, recovers the signer and reverts unless it equals the key in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 60018382888860405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: key
  storage: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  slot: 2
  is: '0xabb1fa7f11c8a47f2a85e98a6d6300b9a0c729bb'
  says: the stored signing key (devaddr) is 0xabb1…29bb
  for:
  - evidence-1
  - what
- id: key-then
  storage: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  slot: 2
  is: '0xabb1fa7f11c8a47f2a85e98a6d6300b9a0c729bb'
  at: 11978021
  says: the same key was stored when the March 2021 deposit went through
  for:
  - evidence-2
- id: deposit-tx
  tx: '0x305071cec937834a698d7f271a6efad1adfba34b753e9b36f259b3883a44635d'
  to: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  ok: true
  says: a signed deposit to this contract succeeded
  for:
  - evidence-2
- id: dev-set
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 5b600280546001600160a01b0319166001600160a01b0392909216919091179055
  says: dev writes its address argument into slot 2, the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dev-owner
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  data: '0x8d88a90e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
  is: ''
  says: the owner can call dev to set a new key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dev-other
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  data: '0x8d88a90e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else calling dev is refused
  for:
  - evidence-1
  - what
- id: owner
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  fn: owner()(address)
  is: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
  says: the owner is 0x0891…7d01
  for:
  - action
  - evidence-1
  - what
- id: owner-eoa
  code: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
  is: empty
  says: the owner is an account without code, not a dead or zero address
  for:
  - action
  - justification
- id: signer-nonce
  nonce: '0xabb1fa7f11c8a47f2a85e98a6d6300b9a0c729bb'
  is: 0
  says: the signing key has never sent a transaction; it signs off-chain
  for:
  - notes
- id: reward-overflow
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  fn: getBlockReward(uint256)(uint256)
  args:
  - 26438999
  reverts_with: 'SafeMath: multiplication overflow'
  says: the reward per block overflows at the pinned block
  for:
  - evidence-3
  - justification
  - what
- id: reward-before
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  fn: getBlockReward(uint256)(uint256)
  args:
  - 23887799
  is: '1000000000000000000'
  says: the reward was still computable at block 23,887,799
  for:
  - evidence-3
  - what
- id: update-reverts
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  fn: updatePool(uint256,uint256)
  args:
  - 0
  - 0
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'SafeMath: multiplication overflow'
  says: the only pool cannot be updated
  for:
  - evidence-3
  - what
- id: harvest-update
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 5b336000908152600e602052604090208054600101905561157188886116fa56
  says: after the signature check harvest bumps the caller's nonce and calls updatePool
  for:
  - evidence-3
  - what
- id: deposit-update
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 5b336000908152600f602052604090208054600101905561231a89896116fa56
  says: after the signature check deposit bumps the caller's nonce and calls updatePool
  for:
  - evidence-3
  - what
- id: cap-guard
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 5b600454600160009054906101000a90046001600160a01b03166001600160a01b03166318160ddd
  says: getBlockReward reads slot 4 and asks the reward token for its totalSupply
  for:
  - action
  - justification
  - what
- id: cap-return
  bytecode: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  has: 51111561165e57506000610af356
  says: getBlockReward returns 0 when the reward token's supply exceeds slot 4
  for:
  - what
- id: cap
  storage: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  slot: 4
  is: '0x0000000000000000000000000000000000000000001a0e626bf2373d4f800000'
  says: the cap in slot 4 is 31.5 million tokens
  for:
  - what
- id: supply
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: totalSupply()(uint256)
  is: '3077998644253000000000000'
  says: the reward token's supply is about 3.08 million, below the cap
  for:
  - justification
- id: tlt-owner
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: owner()(address)
  is: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  says: the farm owns the reward token
  for:
  - what
- id: xfer-owner
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  data: '0x970601e100000000000000000000000008913b2371dce0af5f68a1535804b6c4b7457d01'
  from: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
  is: ''
  says: the farm's owner can hand the reward token's ownership over
  for:
  - what
- id: xfer-other
  call: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  data: '0x970601e100000000000000000000000008913b2371dce0af5f68a1535804b6c4b7457d01'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - what
- id: mint-farm
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  data: '0x40c10f1900000000000000000000000008913b2371dce0af5f68a1535804b6c4b7457d0100000000000000000000000000000000000000000052b7d2dcc80cd2e4000000'
  from: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
  is: ''
  says: the token's owner can mint 100 million tokens, past the cap
  for:
  - what
- id: mint-other
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  data: '0x40c10f1900000000000000000000000008913b2371dce0af5f68a1535804b6c4b7457d0100000000000000000000000000000000000000000052b7d2dcc80cd2e4000000'
  from: '0x08913b2371dce0af5f68a1535804b6c4b7457d01'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the token's owner can mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ecb4118a-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified farm: deposit and harvest need a signature from the key in slot 2, which the live
    owner replaces through dev(). Deposits and harvests revert today on a reward overflow (since block 23,887,800),
    but the owner can restart them by taking over the reward token, so the path is dormant, not closed. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. First refuter''s objection (card claimed the path open) sent to
    a fresh author, whose card now states the dormancy and the restart; second refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show deposit/harvest require ecrecover == slot 2 key, owner-only dev() rewrites it; getBlockReward/updatePool(0) revert with overflow at the block; Mar 2021 deposit succeeded"
  claims: "a507213efbc4adc3fdd13bff3cdfa6381a27f95fe5b15abf051c8cd5d67b0d82"
related: []
---

## What happens

This farm takes deposits and harvests only with a signature from one stored key. Both fail today: the reward formula overflows unless the owner pushes the reward token's supply past a cap. If the key's account takes real code, the owner must set a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xecb4118a02564efb3d5330a75b48b7f1159e00c3#code) reverts a deposit or harvest unless the recovered signer is the stored key; the owner's dev function replaces that key.
- A [deposit on 5 March 2021](https://etherscan.io/tx/0x305071cec937834a698d7f271a6efad1adfba34b753e9b36f259b3883a44635d) went through with a signature from that same key.
- At this block the [reward function](https://etherscan.io/address/0xecb4118a02564efb3d5330a75b48b7f1159e00c3#code) reverts with a multiplication overflow, and every deposit and harvest updates the pool through it.

## Reviewer notes

### Mechanism

deposit (0xd9c26b85) and harvest (0x93d8df9a) hash their arguments with a per-caller nonce, recover the signer with ecrecover (STATICCALL to 0x01, all gas) and revert unless it equals slot 2 (devaddr, 0xabb1...29bb, no code, nonce 0). Right after, both call updatePool (0x16fa; at 0x2316 and 0x156d). updatePool returns early if the pool holds no stake (0x17ae); else getMultiplier calls getBlockReward, which returns 0 when the reward token's totalSupply exceeds slot 4 (31.5M tokens), else computes tPerBlock*9^n/10^n with n=(block-startBlock)/192000 by SafeMath mul; from n=62 (block 23,887,800) that overflows, so pool 0 (stake: the reward token itself, last updated at block 12,625,484) cannot be updated. startBlock, halfPeriod, tPerBlock and slot 4 have no setter. The reward token's owner is the farm; the farm's owner can hand that ownership over with transferTokenOwnerShip, and the token's owner can mint without a cap. With the supply above slot 4, getBlockReward returns 0 and a harvest with a valid key signature goes through (tested in an eth_call with slots 2 and 4 overridden). dev(address) (owner-only) writes slot 2; the owner 0x0891...7d01 is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the recovered address goes straight to an EQ with slot 2 and a revert; no other branch.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 is given GAS, so nothing breaks under the new price with nobody migrating.
- Ruled out: withdraw and emergencyWithdraw: the recovery is entered only from harvest and deposit, so those exits need no signature.
- Ruled out: a path closed for good: the overflow blocks deposits and harvests today, but the owner can lift it (transferTokenOwnerShip, then mint the reward token past 31.5M), and a pool the owner adds with add() holds no stake, so updatePool skips the reward for its first deposit. The notice therefore stands with the dormancy stated.
- Ruled out: the owner's own migration: dev() checks msg.sender, not a signature, so an owner account with real code still calls it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
