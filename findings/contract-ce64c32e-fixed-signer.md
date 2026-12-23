---
id: contract-ce64c32e-fixed-signer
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
  address: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/35ba539b7777e4f5e3bb7680e1809d60c56d56bb47469786696c929e6d86725a.sol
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
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer recovered with ecrecover, no ERC-1271 path; the payee submits another key's signature, so only the signer's code could vouch. Reopen shows funding restores the path."
  claims: "1b5826a4ca3bad0a945f5df9539ee0798b72012188ced00968f1ff73f8645194"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x0d391ac4'
  is: '0x000000000000000000000000dd93d6118760d3f5be4e187d4d9584c02c13363b'
  says: the contract names 0xdd93d6118760d3f5be4e187d4d9584c02c13363b as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x217f36d0'
  is: '0x0000000000000000000000003463349140bb9846e737e654bd2fb69f96cd0c45'
  says: the contract names the deployer 0x3463349140bb9846e737e654bd2fb69f96cd0c45 as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: token
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x8dbf522d'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: not-funded
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x6168820900000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
  - notes
- id: paid
  tx: '0x8bae3df51c9965839bfd5b17d2c56f6aa00ff271364c78fa7e4bafb44fbf13e3'
  to: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  ok: true
  says: a payee sent the approval and was paid the advance
  for:
  - what
  - evidence-1
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - notes
- id: refund
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0xf7934fd60000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0x3463349140bb9846e737e654bd2fb69f96cd0c45'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0xf7934fd60000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: recover
  bytecode: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  has: 60015afa
  says: the code calls ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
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
  tx: '0x8128a4237dff8d863d073b8b0cb33021529ed28f2d6a98df816f6bbf40b2aeed'
  to: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  ok: true
  says: the last call to it paid the rest
  for:
  - notes
- id: reopen
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x616882090000000000000000000000000000000000000000000000000000000000087018000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414687cb73ef8aef5db44de69c8aaf8a7b8d89fde2d005dfeac41588e796b060cb67efe02b47e9ecf8f17d7c513540c8e44fdb38958ca8aa2ba24c79ba4634df741c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000044aa200'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDC to a payee who submits an approval signed by one key fixed in the code. It is spent and holds nothing, but its deployer can fund it again. If the key's account has real code by then, the payee's call fails and nobody can be approved.

## Evidence

- [A payee](https://etherscan.io/tx/0x8bae3df51c9965839bfd5b17d2c56f6aa00ff271364c78fa7e4bafb44fbf13e3) was paid here after sending an approval; the [decompiled escrow](code/35ba539b7777e4f5e3bb7680e1809d60c56d56bb47469786696c929e6d86725a.sol) recovers its signer with ecrecover.
- The [contract](https://etherscan.io/address/0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own signer, constants and shuffled selectors. The deployer funds it (0xf7934fd6). The payee's call (0x61688209, `(uint256,bytes)`) recovers an EIP-712 approval with ecrecover, compares it with the signer constant 0xdd93d6118760d3f5be4e187d4d9584c02c13363b (getter 0x0d391ac4), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. No flag marks the escrow as completed: the funding function wants only that it is not funded now. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 14,208 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's call no longer stops at the unfunded check and refuses an approval of another key as the wrong signer (0x2e1018c0).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry.
