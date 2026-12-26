---
id: contract-34699696-signer-quorum
format: 2
title: "Bridge gateway pays unwraps on four of five signers' forgeable ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys unwrap the locked ETH; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x34699696d60259bd5278518d043328be3c6179e6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x34699696d60259bd5278518d043328be3c6179e6#code
  proxy_of: "0x94e124528f1d3e273ed9acaf158a9e4d76801b33"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7345e8036c5bd171d36db09285d77f987016e0da"
value:
  usd: 2303
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check post-quantum signer signatures on unwraps."
evidence_level: bytecode
checks:
- id: "signers"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "signers()(address[])"
  is: ["0x01665bb8f78fda7d7afd4d7a68d91d837dd748df", "0xa69b069950410b1cdfd027d6a89f28893798b4df", "0x1a19c09bfbbc8d4cbf656ffe7f39d90e33252833", "0x2d39eb4e5fdba85f784f1df73939dd0bde2443a8", "0x67bc8522fd5d89cb19cc4dba288f2c524c98835d"]
  says: "the gateway stores five signer addresses"
  for:
  - what
  - evidence-1
- id: "quorum5"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "quorum(uint256)(uint256)"
  args: [5]
  is: 4
  says: "with five signers, four signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "rotate"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "updateSigners(bytes)()"
  args: ["0x0000000000000000000000000000000000000000010000000000000000000000000000000100"]
  reverts_with: "no quorum"
  says: "updateSigners refuses a message without the signers' quorum"
  for:
  - notes
- id: "unwrapq"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "unwrap(bytes)()"
  args: ["0x0000000000000000000000000000000000000000010000000000000000000000000000000100"]
  reverts_with: "no quorum"
  says: "unwrap refuses a message without the signers' quorum"
  for:
  - what
  - evidence-1
- id: "invalid"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  data: "0xcd11c9fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012e040073018991065e1f1f2ad75ab180950145b956e1c2b9d6efcad9a8e65f3223c82b406b6bd29362bbbeece4cb513825b0bbfce8c1bac9d173fc21156a77b7eb02af0101c76fbd87dd6c5cf7fc4404886bfabca2a056a796e8f01fd5de16d666b6d47b713a9e7fcf77523967079a125a34e52bc884acfcff90a2927ff3f716ba043408ba0102dc1e4931d5961ee80df3a12ad68302c5aa27ae9d7a62e1cd34890e8afe550ffe19b785175611ec419c89167bd101ccb0bf4c28f6717c8fd6c99ee1de3b97ba0600030d4bdb4d87525bc185983e64734ffa58128f0bfa37142f811a3eb396bfc828f142a278d81c5b3f1597ba5c91a6ecc3e8e586beeba02e6a0b9f177a13ec5c66b10000000000000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000000000000"
  reverts_with: "GatewayMessageParser: signature is invalid"
  says: "four valid ECDSA signatures from keys outside the stored list are refused: each recovered address must match a stored signer"
  for:
  - what
  - evidence-1
  - justification
- id: "prefix"
  bytecode: "0x94e124528f1d3e273ed9acaf158a9e4d76801b33"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the implementation hashes with the Ethereum signed-message prefix used for ECDSA signatures"
  for:
  - action
- id: "no1271"
  bytecode: "0x94e124528f1d3e273ed9acaf158a9e4d76801b33"
  has: "1626ba7e"
  absent: true
  says: "the final ERC-1271 selector is not in the implementation"
  for:
  - notes
- id: "owner"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "owner()(address)"
  is: "0x7345e8036c5bd171d36db09285d77f987016e0da"
  says: "the owner at the block"
  for:
  - evidence-3
  - justification
  - admin
- id: "upgrade"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  data: "0x3659cfe600000000000000000000000094e124528f1d3e273ed9acaf158a9e4d76801b33"
  from: "0x7345e8036c5bd171d36db09285d77f987016e0da"
  is: "0x"
  says: "the owner can call upgradeTo at the block"
  for:
  - evidence-3
  - justification
  - upgradeable
  - action
- id: "notowner"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  data: "0x3659cfe600000000000000000000000094e124528f1d3e273ed9acaf158a9e4d76801b33"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "upgradeTo is limited to the owner"
  for:
  - evidence-3
  - upgradeable
- id: "paused"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused"
  for:
  - notes
- id: "locked"
  call: "0x34699696d60259bd5278518d043328be3c6179e6"
  fn: "lockedAmount(address)(uint256)"
  args: ["0x0000000000000000000000000000000000000001"]
  is: 1476692244132548874
  says: "the gateway counts 1.4767 ETH as locked by users who wrapped it"
  for:
  - what
  - evidence-2
  - whose
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x34699696d60259bd5278518d043328be3c6179e6"]
  is: 1476692244132548874
  says: "the gateway holds exactly the ETH it counts as locked"
  for:
  - what
  - evidence-2
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: five signers with quorum four, four valid signatures from other keys are refused, the gateway holds exactly the 1.48 ETH it counts as locked, and only the owner can upgradeTo"
  claims: "fc8548aa84e4b796490d27f42c96de341bf2828918b2f81c2a9e954f7dec3005"
related:
- contract-34699696-rotate-signer-before-migrating
---

## What happens

This gateway holds ETH users wrapped for another chain. It pays an unwrap that four of its five stored signers sign with ECDSA. A quantum attacker who derives four keys can sign unwraps of the ETH to any address.

## Evidence

- [The gateway](https://etherscan.io/address/0x34699696d60259bd5278518d043328be3c6179e6) lists five signers and needs four signatures; four signatures from other keys are refused.
- It holds [1.48 ETH](https://etherscan.io/address/0x34699696d60259bd5278518d043328be3c6179e6), exactly the amount it counts as locked by users.
- Its [owner](https://etherscan.io/address/0x7345e8036c5bd171d36db09285d77f987016e0da) can upgrade it.

## Reviewer notes

### Mechanism

Unverified UUPS code. Every signed function (unwrap, updateSigners, upgrade(bytes) and others) parses a list of 66-byte signatures with signer indexes, hashes the body, needs quorum(n) = 2n/3+1 and compares each ecrecover result with signers[index]. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x94e124528f1d3e273ed9acaf158a9e4d76801b33
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x7345e8036c5bd171d36db09285d77f987016e0da
- Sourcify for 0x34699696d60259bd5278518d043328be3c6179e6: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x94e124528f1d3e273ed9acaf158a9e4d76801b33: not verified
- value at block 26,700,000: 1.48 ETH + 1 priced token = $2,303
- Ruled out: a contract signer: no isValidSignature selector.
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000: upgradeTo passes from the owner and reverts for another account; MEDIUM kept (exposure rubric, step 3).
