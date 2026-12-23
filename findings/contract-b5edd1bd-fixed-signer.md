---
id: contract-b5edd1bd-fixed-signer
format: 2
title: No payee can be approved once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Spent today. If the deployer funds it again and the fixed key has real code, no payee can be approved.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/1c7c8423f303befab2c211417f9870ab06af380c8b6da6fb0c8340e07c1484f8.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Do not fund this escrow again once the signing key's account takes real code; deploy one with a new signing key.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c3-05c8-7633-8027-2d6a215b3151, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer recovered with ecrecover, no ERC-1271 path; the payee submits another key's signature, so only the signer's code could vouch. Takeback and reopen show the cancellation cleared and the path restored."
  claims: "62439a8cb551ae3c0534f90a3f24e7e692b7d648bff8e52ee27f291112b6c790"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xff3bee45'
  is: '0x00000000000000000000000083632412d868dd81d99ff6029a4b8c74b5fcd6e3'
  says: the contract names 0x83632412d868dd81d99ff6029a4b8c74b5fcd6e3 as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xf4fdf779'
  is: '0x0000000000000000000000000f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the contract names the deployer 0x0f5a5994774544504d2dba88870a20d8cd37d21d as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: token
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xec1f524d'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: not-funded
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xd85c182700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - notes
- id: refund
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x03687c530000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x03687c530000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: recover
  bytecode: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  has: 60015afa
  says: the code calls ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: closed
  tx: '0x667dd988c819b0545d034a9b52328918a9d331d9adfec90f96805521a0055050'
  to: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  ok: true
  says: the last call to it took the money back
  for:
  - notes
- id: takeback
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x1d2fb9b6'
  is: 0x
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the deployer takes back its cancellation by a direct call
  for:
  - what
  - notes
- id: cancel-state
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xd85c182700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x24793289'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001010000000000'
  says: funded but with the cancellation still standing, the payee's call stops at the cancellation
  for:
  - what
  - notes
- id: reopen
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xd85c182700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000000'
  says: once the deployer has taken back its cancellation and funded it, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDC to a payee who submits an approval signed by one key fixed in the code. It is spent and holds nothing, but its deployer can fund it again. If the key's account has real code by then, the payee's call fails and nobody can be approved.

## Evidence

- The [decompiled escrow](code/1c7c8423f303befab2c211417f9870ab06af380c8b6da6fb0c8340e07c1484f8.sol) recovers the signer of a payee's approval with ecrecover and pays only when it is the fixed key.
- The [contract](https://etherscan.io/address/0xb5edd1bd92cb83f38fcff4702a9164d99fdce211#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0xb5edd1bd92cb83f38fcff4702a9164d99fdce211) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own signer, constants and shuffled selectors. The deployer funds it (0x03687c53). The payee's call (0xd85c1827, `(uint256,bytes)`) recovers an EIP-712 approval with ecrecover, compares it with the signer constant 0x83632412d868dd81d99ff6029a4b8c74b5fcd6e3 (getter 0xff3bee45), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. No flag marks the escrow as completed: the funding function wants only that it is not funded now. The deployer had also cancelled; it takes that back with 0x1d2fb9b6. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 13,610 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xb5edd1bd92cb83f38fcff4702a9164d99fdce211: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, with the cancellation taken back, the payee's call no longer stops at the unfunded check and refuses an approval of another key as the wrong signer (0x2e1018c0).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry.
