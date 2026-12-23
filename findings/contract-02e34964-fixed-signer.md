---
id: contract-02e34964-fixed-signer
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
  address: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/83524fbe76662361b75c26a6417c550224f5461e5b4b158d7074a31d7144ee4b.sol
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
  claims: "1a39adb5986e39edd73f03ce26e36e4b255a81e8d82b2f6f7aa8594714a1c551"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0xb549d6f2'
  is: '0x0000000000000000000000002dc30c3240c35175c5a080debb84791e5b9237db'
  says: the contract names 0x2dc30c3240c35175c5a080debb84791e5b9237db as its signer
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0x4913aeb4'
  is: '0x000000000000000000000000f579a21c77499e454c83b07202ad73023fc89192'
  says: the contract names the deployer 0xf579a21c77499e454c83b07202ad73023fc89192 as its owner
  for:
  - what
  - whose
  - action
  - notes
- id: token
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0x100f52f8'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: not-funded
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0x02bd90b400000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd5ef09ba'
  from: '0x1111111111111111111111111111111111111111'
  says: at the block an approval is refused because the escrow is not funded, before its signature is read
  for:
  - what
  - evidence-3
  - notes
- id: paid
  tx: '0xf5d4d8d79c36ed117bb2cfd18d74a9e152cedb0024e30a5b5e4582a17d714fcb'
  to: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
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
  - '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - notes
- id: refund
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0xca2d82530000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0xf579a21c77499e454c83b07202ad73023fc89192'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0xca2d82530000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: recover
  bytecode: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  has: 60015afa
  says: the code calls ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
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
  tx: '0x1aaebb49085ce1c200e2ec2e7bf4c38a7891bbf37cf2b05e329c4768969c4665'
  to: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  ok: true
  says: the last call to it paid the rest
  for:
  - notes
- id: reopen
  call: '0x02e34964ed54f4116ee0d4d72d023043bfbc5059'
  data: '0x02bd90b40000000000000000000000000000000000000000000000000000000000044b4c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417c6727b903b94c5dd41ea7cdbf5270a56c80f5744c7dce0690bec028f5a7dc6f6c2be1f5c3100e8cac34763b9b802285b2e153b708608cd26f7ee7c59fbbcdb71c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x02e34964ed54f4116ee0d4d72d023043bfbc5059':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000017d78400'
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

- [A payee](https://etherscan.io/tx/0xf5d4d8d79c36ed117bb2cfd18d74a9e152cedb0024e30a5b5e4582a17d714fcb) was paid here after sending an approval; the [decompiled escrow](code/83524fbe76662361b75c26a6417c550224f5461e5b4b158d7074a31d7144ee4b.sol) recovers its signer with ecrecover.
- The [contract](https://etherscan.io/address/0x02e34964ed54f4116ee0d4d72d023043bfbc5059#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0x02e34964ed54f4116ee0d4d72d023043bfbc5059) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own signer, constants and shuffled selectors. The deployer funds it (0xca2d8253). The payee's call (0x02bd90b4, `(uint256,bytes)`) recovers an EIP-712 approval with ecrecover, compares it with the signer constant 0x2dc30c3240c35175c5a080debb84791e5b9237db (getter 0xb549d6f2), pays the caller an advance and stores it; a second call pays the rest against a Groth16 proof. No flag marks the escrow as completed: the funding function wants only that it is not funded now. The payee submits a signature that is not its own, and only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,680,000: 13,969 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x02e34964ed54f4116ee0d4d72d023043bfbc5059: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's call no longer stops at the unfunded check and refuses an approval of another key as the wrong signer (0x2e1018c0).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow whose signed path a new funding reopens is dormant and gets an entry.
