---
id: contract-e8e53328-fixed-signer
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
  address: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/2755af292ab2467a0b69317cacbbcf491bdb01846072faaea7d60836c7999ea4.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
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
  claims: "6c24e716a30df7988e392e623fef6fe46551264e6daa8a0de8c5b5542bcfff6f"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x5cd9b721'
  is: '0x000000000000000000000000669e426999d22062614a48ee41708be44b2b37ff'
  says: the contract names 0x669e426999d22062614a48ee41708be44b2b37ff as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x92d40e0e'
  is: '0x0000000000000000000000003463349140bb9846e737e654bd2fb69f96cd0c45'
  says: the contract names the deployer 0x3463349140bb9846e737e654bd2fb69f96cd0c45 as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: token
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0xb97052ed'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: not-funded
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x5cf8eb1d00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
  - notes
- id: paid
  tx: '0xd99d5cf51f3f9bbb2f6c812e990fd3efc8c04762c5e64431cc67070f07415760'
  to: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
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
  - '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - notes
- id: refund
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x16ce7cfb0000000000000000000000000000000000000000000000000000000002faf080'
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
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x16ce7cfb0000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: recover
  bytecode: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  has: 60015afa
  says: the code calls ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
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
  tx: '0x8f7c7abdf5f1edf909f3b4048e5996900324a23f26559fb5846979cef8b7fd0e'
  to: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  ok: true
  says: the last call to it paid the rest
  for:
  - notes
- id: reopen
  call: '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78'
  data: '0x5cf8eb1d000000000000000000000000000000000000000000000000000000000004628000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041bc4b592ed1aa79ec71cc477423505489a1726175555c2faee7617ecdeaa55d2211a195af7b6123f49e6132a592948ef57a1f6a0a6303f6d995a81b810839318b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000017d7840'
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

- [A payee](https://etherscan.io/tx/0xd99d5cf51f3f9bbb2f6c812e990fd3efc8c04762c5e64431cc67070f07415760) was paid here after sending an approval; the [decompiled escrow](code/2755af292ab2467a0b69317cacbbcf491bdb01846072faaea7d60836c7999ea4.sol) recovers its signer with ecrecover.
- The [contract](https://etherscan.io/address/0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own signer, constants and shuffled selectors. The deployer funds it (0x16ce7cfb). The payee's call (0x5cf8eb1d, `(uint256,bytes)`) recovers an EIP-712 approval with ecrecover, compares it with the signer constant 0x669e426999d22062614a48ee41708be44b2b37ff (getter 0x5cd9b721), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. No flag marks the escrow as completed: the funding function wants only that it is not funded now. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 14,408 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's call no longer stops at the unfunded check and refuses an approval of another key as the wrong signer (0x2e1018c0).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry.
