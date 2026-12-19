---
id: contract-a332b0c5-sender-gas-limits
format: 2
title: Signed reward reservations with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: ecrecover gets all remaining gas, so a new gas estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  code: decompiled
  code_url: code/0xa6e3208d311f2d9b221e1eccb8939cfc9f949e5bf687644b7899a2e837804c1f.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have callers, and any page that sets their gas, re-estimate gas for signed reservations after EIP-8151 activates.
evidence_level: executed
checks:
- id: gas-all
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 82805260015afa15612a
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - notes
- id: signer-get
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0x20f52247'
  is: '0x00000000000000000000000039bc8fbbbb5dc2de302c4c5513a1a09877aa5a27'
  says: the contract reports the signer key 0x39bc8fbb
  for:
  - what
- id: signer-push
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27
  says: the signer key is a constant in the code
  for:
  - what
- id: signer-code
  code: '0x39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: reserve
  storage: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  slot: '0x4'
  at: 26437953
  is: '0x000000000000000000000000d9470a1b286348c41a0e658e2a9d45984caf83ad'
  says: after the signed call the caller is stored as the reserver
  for:
  - what
- id: fund-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000003d5ca9afb232493fc1e97daf4328857062b0133e'
  - '0x000000000000000000000000a332b0c5c306f676d4b491d259d190193a5c71e9'
  from: 26437904
  to: 26437904
  count: 1
  says: the deployer funded the contract with USDC when it deployed it
  for:
  - what
- id: pay-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000a332b0c5c306f676d4b491d259d190193a5c71e9'
  - '0x000000000000000000000000d9470a1b286348c41a0e658e2a9d45984caf83ad'
  from: 26437995
  to: 26437995
  count: 1
  has: 30e140
  says: the contract paid the reserver the reward, 3.203392 USDC
  for:
  - notes
- id: tx
  tx: '0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f'
  to: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  ok: true
  says: the signed reservation was sent straight to this contract and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f'
  run: today
  ok: true
  says: the reservation replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f'
  run: eip8151
  ok: false
  says: the same reservation fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-signer-code
  replay: '0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f'
  run: eip8151_signer_code
  ok: false
  says: 'with real code at the signer the reservation fails: the recovered key is checked'
  for:
  - what
- id: not-funded
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xa63684e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414daf29f512c7b11497ca739b4f5ba5c534ee6eb9cea3375f7563da260e76e560248a459ade0f115e2346456c9b3eb649491c20ffef6c820eee3626f1ddc6accc1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd9470a1b286348c41a0e658e2a9d45984caf83ad'
  reverts_with: '0xd5ef09ba'
  says: the same signed reservation reverts NotFunded at the block
  for:
  - what
- id: funded-flag
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xf3ae367e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract reports itself unfunded
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  is: 0
  says: the contract holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: withdraw
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xa1d9c9bc'
  from: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  reverts_with: '0xd5ef09ba'
  says: the deployer's withdrawal has nothing to move at the block
  for:
  - notes
- id: refund
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xca7c43bc00000000000000000000000000000000000000000000000000000000000e89c6'
  from: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  reverts_with: 'ERC20: transfer amount exceeds allowance'
  says: funding from the deployer passes the contract's guards and stops only at the USDC allowance
  for:
  - what
- id: refund-other
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xca7c43bc00000000000000000000000000000000000000000000000000000000000e89c6'
  from: '0xd9470a1b286348c41a0e658e2a9d45984caf83ad'
  reverts_with: '0x618bbdd5'
  says: anyone else's funding call reverts OnlyDeployer
  for:
  - what
- id: deployer-code
  code: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  is: empty
  says: the deployer is a key without code
  for:
  - what
- id: deployer-nonce
  nonce: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  min: 16
  says: the deployer's key has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a332b0c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification and action: ''a new gas estimate fixes it'' has no eip8151_more_gas run in the
    record (PQ-18''s detection needs one); add that run or move the claim to Questions, and keep the LOW rating
    pending it.'
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified USDC game: its one real reservation (987 gas to spare) fails under EIP-8151 at its sender''s
    limit; the code fixes no gas amount. LOW PQ-18 candidate; dormant (reward paid out; the deployer key can fund
    it again). The refuter objected that no more-gas run backs the fix by a new estimate; resolved: the justification
    rests on the bytecode check that the recovery is given all remaining gas, and the missing more-gas run is the
    card''s open question, which keeps it a candidate.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GAS-forwarded STATICCALL to 0x01 in bytecode, tx 0x938546fa left 987 gas (102,949/101,962) and fails in the eip8151 replay; dormant: funded flag 0, deployer can refund"
  claims: "b7045334b344d5c8a0844ef4b19e3aeddab0b13ff63254a37570336e047ad8b3"
related: []
---

## What happens

This contract pays a USDC reward its deployer funds; a caller reserves it with a signature from a key fixed in the code, and ecrecover gets all remaining gas. The one real reservation runs out of gas when replayed under EIP-8151. It is dormant: unfunded until its deployer funds it again.

## Evidence

- [The contract's code](https://etherscan.io/address/0xa332b0c5c306f676d4b491d259d190193a5c71e9#code) is unverified; its recovery gives ecrecover all remaining gas.
- [The real reservation](https://etherscan.io/tx/0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f) succeeds as sent and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode, a decompiler's reading and calls. Selector 0xa63684e1 takes a 65-byte signature, recovers it with a STATICCALL to address 1 given GAS, and needs the key 0x39bc8fbb that the code holds as a constant (getter 0x20f52247). It reverts NotFunded unless the deployer funded the reward. On success it stores the caller as the reserver (slot 4) and a deadline 75 blocks ahead (slot 5); selector 0xdd4bb05b, called by the reserver, then pays the reward. Funding (0xca7c43bc) is callable only by the deployer 0x3d5ca9af, a constant in the code, and pulls USDC with transferFrom. Transaction 0x938546fa (block 26,437,953, 2026-11-17) from 0xd9470a1b calls this contract directly, gas limit 102,949, used 101,962: 987 left, less than the 3,100 more a recovery costs under EIP-8151. The study's replay succeeds as sent and runs out of gas under EIP-8151 alone, using the whole limit, with the signer still codeless; with code at the signer it reverts. Block 26,437,995: the reserver was paid the reward, 3.203392 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given GAS (gas-all).
- Ruled out: a failure caused by code at the signer: 0x39bc8fbb has no code and nonce 0 at the block, and the eip8151 run keeps it codeless.
- Ruled out: an ERC-1271 path: the bytecode has no 0x1626ba7e selector (no-1271).
- Ruled out: a bundled step that checks the same signer: the transaction calls this contract directly with selector 0xa63684e1 and emits no logs.
- Ruled out: a closed path: the deployer's key is live (no code, nonce 16) and the funding call from it passes the deployer and funded guards, failing only on the missing USDC allowance.
- Ruled out: the signer key's own migration notice: the key is fixed in the code, so it must not move to real code while the contract is used; a separate issue, not folded here.
- Ruled out: holdings: the only token it ever received is USDC (Etherscan token lists, a lead); it holds no USDC and no ETH at the block. The deployer's withdrawal 0xa1d9c9bc reverts NotFunded at the block.
- Ruled out: copies: the dossier lists none.

### Questions

- Replay 0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f with run eip8151_more_gas: no such run exists, so that more gas fixes it rests on the code forwarding all gas to the recovery. The study's published replays.tsv holds none of this transaction's runs; the today and eip8151 runs come from the study's dossier record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
