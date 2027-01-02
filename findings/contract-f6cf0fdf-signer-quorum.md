---
id: contract-f6cf0fdf-signer-quorum
format: 2
title: "PulseChain bridge pool pays out tokens on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged signer keys release what it holds; the team's operator can move the tokens to new code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf6cf0fdf91de0121aff7fa9827bed7846541e16d#code
  proxy_of:
  copies: 28
  family: '0x4e64ae91c7e528d39239a131c214156c6a07b0b6bf1d3fd491e802f34d1f66e4'
  upgradeable: "no"
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 72
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the pool's tokens to a bridge contract that checks post-quantum signatures once one exists."
evidence_level: bytecode
checks:
- id: "ecdsa"
  bytecode: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "deposit"
  tx: "0xa16572491034e75464a611dd7513c460df9584f13ec4907d845c4d943231198f"
  to: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  ok: true
  says: "a user's deposit of DAI into the pool succeeded at block 26,675,049"
  for:
  - evidence-2
- id: "relayer-flag"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  data: "0x541d5548000000000000000000000000d81aad0c4e1e7a38257339f1abf62b7162bba8de"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the relayer that released from the sibling pool is a relayer here too"
  for:
  - what
  - notes
- id: "signers"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  fn: "getSigners()(address[])"
  is: ["0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2", "0xf9dd704b12701f93f6411c52faaef1367ce7c395", "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"]
  says: "three signers are stored"
  for:
  - what
- id: "threshold"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two signatures are required"
  for:
  - what
- id: "not-paused"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  fn: "paused()(bool)"
  is: false
  says: "the pool is not paused"
  for:
  - what
  - notes
- id: "held"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"]
  is: "72025067000000000000"
  says: "the pool holds 72.03 DAI at the block"
  for:
  - what
  - notes
- id: "owner"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  fn: "owner()(address)"
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner is this address"
  for:
  - evidence-3
  - notes
- id: "operator"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  fn: "getOperators()(address[])"
  is: ["0x2d27241351649ba6e491bb1e220c898528ba868e"]
  says: "one operator is listed"
  for:
  - evidence-3
  - justification
  - action
- id: "op-withdraw"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  data: "0x771f7c190000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x2d27241351649ba6e491bb1e220c898528ba868e"
  is: "0x"
  says: "the operator can withdraw the pool's tokens to an address it names, with no signature"
  for:
  - evidence-3
  - justification
  - action
- id: "op-withdraw-other"
  call: "0xf6cf0fdf91de0121aff7fa9827bed7846541e16d"
  data: "0x771f7c190000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x3d9adf1c"
  says: "the same withdrawal from an address that is not an operator reverts"
  for:
  - evidence-3
  - justification
- id: "signer-key"
  nonce: "0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2"
  is: 0
  says: "the first signer is a key that has sent no transaction"
  for:
  - notes
- id: "operator-live"
  nonce: "0x2d27241351649ba6e491bb1e220c898528ba868e"
  min: 1538
  says: "the operator key has sent at least 1,538 transactions"
  for:
  - justification
  - action
  - notes
- id: last-sweep-tx
  tx: '0x52d2b25adf4fc4ac4d466941b45766b2d105d51ca1fc9a21a8a25e3f45bbdd6c'
  to: '0xf6cf0fdf91de0121aff7fa9827bed7846541e16d'
  ok: true
  says: the operator's last withdrawal from the pool, at block 26,618,865, took its 7,754.93 DAI
  for:
  - notes
  - whose
- id: after-sweep-empty
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args: ['0xf6cf0fdf91de0121aff7fa9827bed7846541e16d']
  at: 26618865
  is: '0'
  says: the pool held no DAI right after that withdrawal
  for:
  - notes
  - whose
- id: dai-out-since
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f6cf0fdf91de0121aff7fa9827bed7846541e16d'
  from: 26618866
  to: 26733000
  count: 0
  says: no DAI left the pool after that withdrawal
  for:
  - notes
  - whose
- id: deposits-since
  logs: '0xf6cf0fdf91de0121aff7fa9827bed7846541e16d'
  topic: '0xf7c34bb271504693c435f040f449ee63698136470ed50d720c904e2aa4e1c741'
  from: 26618866
  to: 26733000
  count: 2
  says: the pool's own Deposit event was logged twice since then
  for:
  - notes
  - whose
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pool's DAI history backs whose=users: it was empty after the operator's sweep (block 26,618,865), no DAI left since, and 2 Deposit events followed; the 72 DAI at the block is deposits."
  claims: "357679aca3eb2809531b919e93f430dd185fea065c8e00659d4cb5bb6241f284"
related:
- contract-4dac8619-signer-quorum
- contract-18f03421-signer-quorum
---

## What happens

This pool pays out tokens bridged from PulseChain when a relayer brings ECDSA signatures from two of its three signers. A quantum attacker who derives two signer keys and a relayer's key can pay itself what the pool holds.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf6cf0fdf91de0121aff7fa9827bed7846541e16d#code) recovers each signature with the ecrecover precompile.
- A [deposit](https://etherscan.io/tx/0xa16572491034e75464a611dd7513c460df9584f13ec4907d845c4d943231198f) put DAI into the pool to bridge to PulseChain.
- The [owner](https://etherscan.io/address/0xd79ee932cae422adb5df10ac5590d8205de63395) and its [operator](https://etherscan.io/address/0x2d27241351649ba6e491bb1e220c898528ba868e) run the pool; the operator can withdraw its tokens without a signature.

## Reviewer notes

### Mechanism

Unverified code; judged from the disassembly, its transactions and calls at the block. It is another deployment by the deployer as the pool of contract-4dac8619-signer-quorum (nonce 8 of 0x58ac18aa; 4dac8619 is another nonce), with the same signers, threshold, owner and operator. Releases (selector 0x8e208caf, in this code too) come from a relayer; 0xd81a...a8de, which releases from the sibling pools, is flagged as a relayer here (0x541d5548). No release log is found back to block 26,233,000; the last log is a deposit at block 26,675,049. The code calls the ecrecover precompile once and needs 2 of the 3 stored signers, keys that have sent no transaction. The pool is not paused. The operator 0x2d27...868e can withdraw any amount of a token to an address it names (0x771f7c19, the call the sibling's operator used at block 26,438,607); another sender reverts NotAuthorizedOperator (0x3d9adf1c). The pool holds 72.03 DAI. Rated MEDIUM (exposure rubric, step 3): the operator can move the tokens to a new contract.

### Checks

- eth_getCode at block 26,733,000: 18,042 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,733,000: 0xd79ee932cae422adb5df10ac5590d8205de63395
- Sourcify and Routescan for 0xf6cf0fdf91de0121aff7fa9827bed7846541e16d: not verified
- value at block 26,733,000: 0.00 ETH + 1 priced token = $72
- deployer 0x58ac18aa33d50143e14962788d8da7f4de72e286 (an account), nonce 8; its creation at nonce 5 is a second pool of this kind (contract-18f03421)
- last log at block 26,675,049 (a deposit); no release log back to block 26,233,000
- operator withdrawal run as a read-only call from the operator and from 0x...beef at the block
- Ruled out: a way to pass the check without the keys.
- Whose: users. The operator's last sweep emptied the pool, nothing left it since, and the two Deposit events since then are users' bridge deposits (checks `last-sweep-tx`, `after-sweep-empty`, `dai-out-since`, `deposits-since`).

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000; found by listing the creations of the deployer of contract-4dac8619 (#6288).
- 2026-12-29: whose read as users from the pool's DAI history since the operator's last sweep; confirmed (#6398).
