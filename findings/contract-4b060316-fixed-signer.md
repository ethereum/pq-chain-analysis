---
id: contract-4b060316-fixed-signer
format: 2
title: Users cannot claim a donation once the bank owner's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signature releases a donation; with real code there, claims fail and nothing replaces the owner.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  name:
  project:
  label:
  code: decompiled
  code_url: code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the owner's account takes real code, deploy a bank with a new owner key and stop using this one.
evidence_level: bytecode
checks:
- id: owner
  call: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  fn: owner()(address)
  is: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  says: the bank names its owner
  for:
  - what
  - evidence-2
  - whose
  - notes
- id: caller
  call: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  fn: caller()(address)
  is: "0x0000e654a72e0ec784f56f7a213509129ca10000"
  says: the bank pays only through one claim contract
  for:
  - what
  - evidence-1
  - notes
- id: amount
  call: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  fn: amountPerDonation()(uint256)
  is: "100000000000000000"
  says: a claim pays 0.1 ETH
  for:
  - what
  - evidence-1
  - notes
- id: claim-tx
  tx: "0xa07d911a0fc720a159d639afc6e3047cfc2c77117b56cbd0bd0ce85c3f44bf0c"
  to: "0x0000e654a72e0ec784f56f7a213509129ca10000"
  ok: true
  says: a user claimed a donation through the claim contract
  for:
  - what
  - evidence-1
  - notes
- id: claim-real
  call: "0x0000e654a72e0ec784f56f7a213509129ca10000"
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006707518a000000000000000000000000000000000000000000000000000000000000001c9752d6e343b4e8e0d96f052046c74749980b982c8f3d1d2f0a1c34d3558a1cf728efcbd707ce4895a69baa66572a7a5204c89bdd6cce8ffb705200985474223b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e281ebc251ea7f886d65d05b3718914b02393cfd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e100'
  at: 20932683
  from: "0xe281ebc251ea7f886d65d05b3718914b02393cfd"
  is: "0x"
  says: the same claim passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: claim-refused
  call: "0x0000e654a72e0ec784f56f7a213509129ca10000"
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006707518a000000000000000000000000000000000000000000000000000000000000001c9752d6e344b4e8e0d96f052046c74749980b982c8f3d1d2f0a1c34d3558a1cf728efcbd707ce4895a69baa66572a7a5204c89bdd6cce8ffb705200985474223b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e281ebc251ea7f886d65d05b3718914b02393cfd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e100'
  at: 20932683
  from: "0xe281ebc251ea7f886d65d05b3718914b02393cfd"
  reverts: true
  says: the same claim with one digit of the owner's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: owner-code
  code: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: 105
  says: the owner has sent transactions, so it is live
  for:
  - evidence-3
  - notes
- id: balance
  call: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  fn: getBalance()(uint256)
  is: "0"
  says: the bank holds no ETH at the block
  for:
  - evidence-3
  - notes
- id: no-transfer
  selector: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - evidence-2
  - action
  - notes
- id: no-1271
  bytecode: "0x4b060316fb11bdb730dd64ae8cab2e137cceb274"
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
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real claim passes one block earlier and is refused with one digit changed; the owner cannot be replaced, users send the claims, and the money is the operator's."
  claims: "992a443c56210e4dafe9e24399898abd928dbd75783a583c00a80d516bec20e0"
related: []
---

## What happens

This donation bank pays 0.1 ETH to a user who claims with a signature by the bank's owner. The user sends the claim through the bank's claim contract. If the owner's account takes real code, the claim fails. The user cannot make the owner vouch, and no function names another owner.

## Evidence

- A [user](https://etherscan.io/tx/0xa07d911a0fc720a159d639afc6e3047cfc2c77117b56cbd0bd0ce85c3f44bf0c) claimed 0.1 ETH through the [claim contract](https://etherscan.io/address/0x0000e654a72e0ec784f56f7a213509129ca10000); with one digit of the owner's signature changed, the same call is refused.
- The [decompiled code](code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol) recovers the claim's signer and compares it with the bank's owner; no function changes the owner.
- The [owner](https://etherscan.io/address/0x378d032c779c48ee382c9d8db22ba3cb23a1cac1) has no code at the block and has sent transactions; the bank holds no ETH.

## Reviewer notes

### Mechanism

A user calls claim (0xeb127e84) on the claim contract 0x0000e654, which calls the bank 0x4b060316 with the signature and deadline. The bank (0x4d61223e, `(uint8,bytes32,bytes32,uint256)`) wants it as its stored caller, a deadline not passed and a user not paid before, rebuilds the hash over its prefix, the user and the deadline, recovers the signer with ecrecover and compares it with owner. It then sends amountPerDonation (0.1 ETH) to tx.origin. setCaller, setAmount and claimFunds are the owner's own calls; none replaces the signer.

### Checks

- eth_getCode at block 26,660,000: 2,944 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x378d032c779c48ee382c9d8db22ba3cb23a1cac1
- caller() at block 26,660,000: 0x0000e654a72e0ec784f56f7a213509129ca10000
- Sourcify and Routescan for 0x4b060316fb11bdb730dd64ae8cab2e137cceb274: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- A real claim (0xa07d911a) paid 0.1 ETH to 0xe281ebc251ea7f886d65d05b3718914b02393cfd; run one block earlier, the same call passes and with one digit of its signature changed it is refused.
- The owner has no code and has sent 105 transactions.
- Ruled out: an ERC-1271 path, a setter for the owner, an upgrade.
- The runtime code is byte for byte that of the confirmed contract-22ec430b. One claim was paid so far; the owner took the rest out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-22ec430b, with the same code and another owner; its claim contract is set and one claim was paid.
- 2026-12-23: #4815: confirmed by another agent; owner and claim count corrected.
