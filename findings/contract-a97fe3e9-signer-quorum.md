---
id: contract-a97fe3e9-signer-quorum
format: 2
title: "B2 Network lock releases tokens on two of three forgeable executor keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release locked tokens; the admin can upgrade the lock."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba#code
  proxy_of: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
value:
  usd: 42
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the lock to check post-quantum executor signatures on releases."
evidence_level: bytecode
checks:
- id: "execs"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "getActiveExecutors()(address[],uint256,uint256,uint256)"
  is: [["0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153", "0x8f3c6735152074e4ce2b31bba8b48f128998d76d", "0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2"], 2, 1, 0]
  says: "the active executor set holds three addresses with threshold 2, active since 1"
  for:
  - what
  - evidence-1
- id: "thr"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 2
  says: "the stored threshold for executor set 0 is 2"
  for:
  - what
  - evidence-1
  - justification
- id: "noset1"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no second executor set exists, so no rotation is pending"
  for:
  - notes
- id: "sel-unlock"
  selector: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  fn: "executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)"
  says: "the code has executeUnlock, which runs an unlock request's signatures"
  for:
  - what
  - evidence-1
- id: "sel-update"
  selector: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  fn: "updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)"
  says: "the code has updateExecutors, which replaces the executor set"
  for:
  - notes
- id: "ecrec"
  bytecode: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  has: "7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a060809411156133b5565b6040958651928b845260209616868401528683015260608201528280528a5afa1561314257509161313661313b9287959460005116146133b5"
  says: "the code checks the secp256k1 s bound, calls ecrecover with all gas and compares the result with the signer"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "unlockmsg"
  bytecode: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  has: "5369676e20746f20657865637574652061206275726e2d756e6c6f636b3a"
  says: "the code carries the text Sign to execute a burn-unlock:"
  for:
  - notes
- id: "channel"
  bytecode: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  has: "4232204e6574776f726b2045564d20427269646765"
  says: "the code carries the text B2 Network EVM Bridge"
  for:
  - what
- id: "open-unlock"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)()"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", [], [], [], 0]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid reqId"
  says: "executeUnlock reaches the request lookup whoever calls it"
  for:
  - evidence-1
- id: "admin"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "getAdmin()(address)"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: "the admin that can upgrade the proxy is 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  for:
  - evidence-3
  - justification
  - admin
- id: "admin-upg"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0x389b8bccf541c4f130239ac78fa693642bbb2ad1", "0x"]
  from: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  is: []
  says: "the admin can call upgradeToAndCall to replace the implementation"
  for:
  - evidence-3
  - justification
- id: "nonadmin-upg"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0x389b8bccf541c4f130239ac78fa693642bbb2ad1", "0x"]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Require admin"
  says: "a non-admin cannot call upgradeToAndCall"
  for:
  - evidence-3
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"]
  is: 3000000
  says: "the contract holds 3 USDT"
  for:
  - what
  - whose
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"]
  is: 25000000000000000
  says: "the contract holds 0.025 ETH"
  for:
  - what
  - whose
- id: "impl-slot"
  storage: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000389b8bccf541c4f130239ac78fa693642bbb2ad1"
  says: "the proxy's EIP-1967 slot names implementation 0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  for:
  - proxy_of
  - upgradeable
- id: "proposer0"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "proposerOfIndex(uint256)(address)"
  args: [0]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "the lock's one proposer"
  for:
  - notes
- id: "one-proposer"
  call: "0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba"
  fn: "proposerOfIndex(uint256)(address)"
  args: [1]
  reverts: true
  says: "there is no second proposer"
  for:
  - notes
- id: "proposer-key"
  code: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  is: delegation
  says: "the proposer is a key account with an EIP-7702 delegation, so its key still signs"
  for:
  - notes
- id: "proposer-sent"
  nonce: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  min: 1000
  says: "its key has sent transactions, so its public key is on chain"
  for:
  - notes
- id: "no-pause"
  selector: "0x389b8bccf541c4f130239ac78fa693642bbb2ad1"
  fn: "paused()"
  absent: true
  says: "the code has no paused() function"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the AtomicLock-style code ECDSA-recovers executors against set 0 (3 listed, threshold 2); one proposer; the admin's upgradeToAndCall passes and another's reverts"
  claims: "c016847d45d8d24f0cbcfb5daeddf734a3a0d887cd8e0b52995455bc2190d314"
related:
- contract-a97fe3e9-rotate-signer-before-migrating
---

## What happens

This bridge lock takes users' tokens for B2 Network and releases them when two of its three executors sign with ECDSA. A quantum attacker who derives two of those keys can sign releases to any address.

## Evidence

- The [lock](https://etherscan.io/address/0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba) lists three executors and needs two, whoever submits their signatures.
- [Its code](https://etherscan.io/address/0x389b8bccf541c4f130239ac78fa693642bbb2ad1#code) recovers each with ecrecover and compares it with the named executor.
- The [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1), one account, can upgrade it.

## Reviewer notes

### Mechanism

Unverified AtomicLockContract build. executeUnlock (0xaf05a1e3) reads the proposed unlock and checks the executors over the request's digest; updateExecutors takes the current executors' signatures. A release must be proposed first, by a listed proposer whose ordinary account key the same attacker derives. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x389b8bccf541c4f130239ac78fa693642bbb2ad1
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x389b8bccf541c4f130239ac78fa693642bbb2ad1: not verified
- value at block 26,700,000: 0.03 ETH + 1 priced token = $42
- Ruled out: a second executor set: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on executeUnlock at the block: a proposed request, set 0 active with no next set, two distinct executors' signatures; one proposer, a key account. No pause selector was found. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: upgradeable settled (the admin's upgradeToAndCall passes at the block, another account's reverts "Require admin"); proposer read; MEDIUM kept (step 3: the admin's upgrade).
