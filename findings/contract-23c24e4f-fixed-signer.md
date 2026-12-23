---
id: contract-23c24e4f-fixed-signer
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
  address: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/308e8d9cdcb76de0168f7ef6d0dd324c941beb1cfc5afbc8cec2f2c39b2e2f83.sol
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
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer recovered with ecrecover, no ERC-1271 path; the payee submits another key's signature, so only the signer's code could vouch. Reopen shows funding restores the USDT path."
  claims: "5e9248a0dfd653dec31cee7ac1c52e355d89c8aa0cc026b6c3cfebee1cb49eab"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x4d50f6eb'
  is: '0x0000000000000000000000007bbf0b67ce0943ab90084cc67fe4408175b4b605'
  says: the contract names 0x7bbf0b67ce0943ab90084cc67fe4408175b4b605 as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x5cd893e4'
  is: '0x000000000000000000000000934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e'
  says: the contract names the deployer 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: token
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0xf6e952bb'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: the contract pays in USDT
  for:
  - what
  - notes
- id: not-funded
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x8055a71c00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
  - notes
- id: paid
  tx: '0x58821fdc66b3f2a97aee2b2a55222ad07db7031582058546429f8371f3d9b0e6'
  to: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  ok: true
  says: a payee sent the approval and was paid the advance
  for:
  - what
  - evidence-1
  - notes
- id: empty
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  is: '0'
  says: the contract holds no USDT
  for:
  - what
  - evidence-3
  - notes
- id: refund
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x38ae0bd90000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e'
  says: funding it again as its deployer stops at the USDT transfer, which gives no reason; with an allowance it passed on a local fork
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x38ae0bd90000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: recover
  bytecode: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  has: 60015afa
  says: the code calls ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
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
  tx: '0xa954dfbfc19e3539cab1d4ef94f86a7a0cc68ffbedda66fafc2068ed434fc249'
  to: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  ok: true
  says: the last call to it paid the rest
  for:
  - notes
- id: reopen
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x8055a71c000000000000000000000000000000000000000000000000000000000005cd5c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cca15c9e90ad6725880a9d66521167e59a5c79f4a232d0d34647b50677a7bd8c54b9114f4943b2a36475ebe67b6628bf723679bfad28794fe4dffc7a2de323c01b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x23c24e4ff53079dece4f7efe792c065e2600f258':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000032116200'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDT to a payee who submits an approval signed by one key fixed in the code. It is spent and holds nothing, but its deployer can fund it again. If the key's account has real code by then, the payee's call fails and nobody can be approved.

## Evidence

- [A payee](https://etherscan.io/tx/0x58821fdc66b3f2a97aee2b2a55222ad07db7031582058546429f8371f3d9b0e6) was paid here after sending an approval; the [decompiled escrow](code/308e8d9cdcb76de0168f7ef6d0dd324c941beb1cfc5afbc8cec2f2c39b2e2f83.sol) recovers its signer with ecrecover.
- The [contract](https://etherscan.io/address/0x23c24e4ff53079dece4f7efe792c065e2600f258#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0x23c24e4ff53079dece4f7efe792c065e2600f258) holds no USDT. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own signer, constants and shuffled selectors. The deployer funds it (0x38ae0bd9). The payee's call (0x8055a71c, `(uint256,bytes)`) recovers an EIP-712 approval with ecrecover, compares it with the signer constant 0x7bbf0b67ce0943ab90084cc67fe4408175b4b605 (getter 0x4d50f6eb), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. No flag marks the escrow as completed: the funding function wants only that it is not funded now. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 13,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x23c24e4ff53079dece4f7efe792c065e2600f258: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's call no longer stops at the unfunded check and refuses an approval of another key as the wrong signer (0x2e1018c0).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry.
