---
id: liquiditygaugev6-e9cb5654-signed-shortcut-lost
format: 2
title: Gauge permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve still works and an EIP-7702 delegation
  recovers.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe9cb5654c8f64b36959e406d91cee593a12b25ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly for an account that takes real code, or keep an EIP-7702 delegation.
evidence_level: source
checks:
- id: ecrec
  source: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when the recovery returns the owner
  for:
  - evidence-1
  - what
- id: ownernonzero
  source: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: the owner can never be the zero address the empty recovery returns
  for:
  - what
- id: deadline
  source: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: the only other guard on the signed path is the deadline
  for:
  - notes
- id: promise
  source: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  file: LiquidityGaugeV6.vy
  line: 547
  has: Supports smart contract wallets which implement ERC1271
  says: permit's notes promise ERC-1271 smart-contract-wallet support
  for:
  - evidence-1
- id: team
  source: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  file: LiquidityGaugeV6.vy
  line: 6
  has: Curve.Fi
  says: the source names Curve.Fi as the author
  for:
  - project
- id: erc1271a
  bytecode: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - evidence-2
  - what
- id: erc1271b
  bytecode: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code
  for:
  - evidence-2
  - what
- id: gas
  bytecode: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  has: '0x60015afa'
  says: 'the one call to the recovery precompile pushes GAS before STATICCALL: all remaining gas, no fixed amount'
  for:
  - notes
- id: supply
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: totalSupply()(uint256)
  is: 0
  says: nothing is staked at this address
  for:
  - what
- id: domain
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x56c5b159809d282ccb473bb82084df9326cbc0c31b94598373738d1f44dee3b0'
  says: the demo digest is built from this gauge's own domain separator
  for:
  - notes
- id: valid
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c7'
  - '0x4435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  is: true
  says: a valid signature by a plain-key owner is accepted today
  for:
  - notes
- id: realrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1b07a853072c203d77433c37de7f8ac86775300dd2df3f1adc45cd4c2628c73b000000000000000000000000000000000000000000000000000000000000001b8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c74435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  is: '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with this gauge's permit digest, the precompile recovers the owner from the valid signature
  for:
  - notes
- id: emptyrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1b07a853072c203d77433c37de7f8ac86775300dd2df3f1adc45cd4c2628c73b000000000000000000000000000000000000000000000000000000000000001b8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c64435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  is: 0x
  says: 'with one bit of that r changed, the precompile returns empty output: the answer the change returns for
    an account with real code'
  for:
  - what
- id: nearrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1b07a853072c203d77433c37de7f8ac86775300dd2df3f1adc45cd4c2628c73b000000000000000000000000000000000000000000000000000000000000001b8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c34435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  is: '0x0000000000000000000000006c149ae5b13a5964197f47ded89979c62464997f'
  says: 'another single-bit change of the same signature recovers an address: the empty answer is the no-signer
    answer, not a broken input'
  for:
  - notes
- id: wrongsig
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c6'
  - '0x4435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  reverts: true
  says: 'permit with that empty-recovery signature reverts: the owner is never the zero address the empty answer
    returns'
  for:
  - justification
  - what
- id: stub
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x8b1e6b337b00f0e5f83e95e0302baa6ba8c989c2a34e15b14f7028c1201790c6'
  - '0x4435f0cc4a5bef0658c89d27b7522e6314f1d29f5b8ec045328051073a8daca6'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same permit still reverts when the owner''s code answers the ERC-1271 magic value: the wallet is not
    asked'
  for:
  - evidence-2
  - what
- id: approve
  call: '0xe9cb5654c8f64b36959e406d91cee593a12b25ad'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: change
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cd61bb590b98d5943231e643728af8bccbb997a5/studies/eip-8151-impact/README.md
  says: 'the study''s record of the change: the recovery returns the address only for empty code or a 7702 delegation
    indicator, empty otherwise'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9cb5654, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: permit''s whole-file read shows line
    573''s assert ecrecover(digest, _v, _r, _s) == _owner is the only signature check, the declared ERC-1271 interface
    (lines 27-28) is never called and both selectors (1626ba7e, 20c13b0b) are absent from the 10,725-byte runtime
    code, so a holder whose account takes real code loses the signed path while signature-free approve keeps working;
    at block 26438999 the gauge is live with totalSupply 0, 0 LP and 0 ETH, so nothing is locked; the change''s
    behavior rests on the pinned study README ref, with the precompile''s empty return shown by raw 0x01 calls whose
    neighbor flip recovers a wrong signer; confirmed INFORMATIONAL PQ-19 migration notice, project curve, value
    0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: the whole-file read shows line 573's ecrecover == owner assert as the only signature check, both ERC-1271 selectors absent with the declared interface never called, approve signature-free, and the gauge live and empty at the block; the change's behavior rests on the pinned study ref with the precompile's empty return shown by raw 0x01 calls whose neighbor flip recovers a wrong signer."
  claims: "84dcf57f0f3e52647b3ca509248d3a35c86449936958cd6a52aa2e498aaf0dbd"
related: []
---

## What happens

A permit sets an allowance only when the recovery equals the owner; it never asks the owner's wallet. A holder whose account takes real code loses this signed path under the change; approve from the account still works. Nothing is staked here at the block (total supply 0).

## Evidence

- [permit](https://etherscan.io/address/0xe9cb5654c8f64b36959e406d91cee593a12b25ad#code) requires the recovery to equal the owner, though its notes promise ERC-1271 wallet support.
- Neither ERC-1271 selector is in the [code](https://etherscan.io/address/0xe9cb5654c8f64b36959e406d91cee593a12b25ad#code); an owner whose code answers the magic value is still refused.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy:533-579) asserts the owner is not the zero address (line 558) and the deadline has not passed (559), reads the owner's nonce (561), builds the EIP-712 digest from the gauge's own domain separator (562-572), and asserts ecrecover(digest, _v, _r, _s) == _owner (573) before writing the allowance (575). No other guard reads the signature. The ERC-1271 interface declared at lines 27-28 is never called: neither ERC-1271 selector (0x1626ba7e, the final one, or 0x20c13b0b, the legacy one) appears in the runtime code, and a permit whose owner's code answers the magic value still reverts (stub). approve (513-530) writes the same allowance for msg.sender with no signature. The one precompile call pushes GAS before the staticcall (gas): no fixed gas amount gates the recovery. Under the change the precompile returns the recovered address only when the account's code is empty or an EIP-7702 delegation indicator, and empty output otherwise (change); the empty answer already fails this assert today (emptyrec, wrongsig). The demo signature is over this gauge's digest: keccak256(0x1901, the domain separator (domain), keccak256(abi.encode(Permit typehash, owner 0x70997970C51812dc3A010C7d01b50e0d17dc79C8, spender 0x2222222222222222222222222222222222222222, 100, nonce 0, maximum deadline))), signed with the throwaway key 0x59c6995e998f97a5a0044966f0945389dc9e86dae88c7a8412f4603b6b78690d behind the owner; the three precompile reads flip single low bits of that r.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for the owner: neither ERC-1271 selector is in the runtime code (erc1271a, erc1271b), and a permit whose owner's code answers the magic value still reverts (stub).
- Ruled out: a fixed gas amount gating the recovery: the single precompile call site pushes the GAS opcode, not a constant (gas), so no fixed-gas card sits beside this notice.
- Ruled out: a real transaction failing under the change on the sender's gas limit: the dossier lists no replay of this address's transactions, and the recovery forwards all gas (gas).
- Ruled out: a stored signer this card should name instead: the recovery is compared with the _owner argument of the call (ecrec); the gauge stores no signer key to rotate.
- Ruled out: the path closed for good: a valid signature is accepted today (valid), depositors can still arrive, and the gauge is only empty (supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
