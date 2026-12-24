---
id: contract-23c5a1bc-signer-quorum
format: 2
title: "Bridge releases tokens on three of four fixed ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys release the bridged token held; nobody can change the keys, but they still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/2063dae8b1cc26759068867c347e446d288ae5123a034969597edacf2ff0ce09.sol"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x47c07b022033d7b76c33757c4bbdb55e4c96b33c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop deposits here and move to a bridge that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "released"
  tx: "0x8feee1a7916e5cd62efa9949a7925a5d716d53b3259f668eda07a585b0062feb"
  to: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  ok: true
  says: "a user sent the release itself and received the tokens"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "quorum"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x2e80d9b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "three signatures are needed"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "v0"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x02b1ecaa"
  is: "0x000000000000000000000000ae50f12be86692743c6bcca33dc9805e9d50d452"
  says: "validator 0 is 0xae50f12be86692743c6bcca33dc9805e9d50d452"
  for:
  - evidence-2
  - what
- id: "v0-code"
  bytecode: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  has: "ae50f12be86692743c6bcca33dc9805e9d50d452"
  says: "the address of validator 0 is written into the code"
  for:
  - evidence-2
- id: "v1"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x3ee569bf"
  is: "0x000000000000000000000000d36be45f9b8dad634e5c665539e492e4339c8788"
  says: "validator 1 is 0xd36be45f9b8dad634e5c665539e492e4339c8788"
  for:
  - evidence-2
  - what
- id: "v2"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x96cd25ef"
  is: "0x000000000000000000000000e9029b670601435ea0d35367f800aadc8623c800"
  says: "validator 2 is 0xe9029b670601435ea0d35367f800aadc8623c800"
  for:
  - what
- id: "v3"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x2fb42d70"
  is: "0x000000000000000000000000ef3a7614f2a57aed7ab71148e53022bd64f96bff"
  says: "validator 3 is 0xef3a7614f2a57aed7ab71148e53022bd64f96bff"
  for:
  - what
- id: "empty"
  call: "0x772358ef6ed3e18bde1263f7d229601c5fa81875"
  fn: "balanceOf(address)(uint256)"
  args: ["0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"]
  is: "0"
  says: "it holds 0 SNPad at the block"
  for:
  - what
- id: "no-rescue"
  call: "0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d"
  data: "0x7a4e4ecf000000000000000000000000772358ef6ed3e18bde1263f7d229601c5fa818750000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0xe8034176"
  from: "0x47c07b022033d7b76c33757c4bbdb55e4c96b33c"
  says: "the admin cannot take the bridged token out"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-23c5a1bc-fixed-signer
---

## What happens

This bridge pays a token to users whose proof three of its four validators have signed with ECDSA. The four addresses are fixed in the code. A quantum attacker who derives three keys can release whatever the bridge holds. It is empty at the block.

## Evidence

- [A user](https://etherscan.io/tx/0x8feee1a7916e5cd62efa9949a7925a5d716d53b3259f668eda07a585b0062feb) released tokens with three validators' signatures; with one digit of a signature changed, the call is refused.
- The [contract](https://etherscan.io/address/0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d#code) names four validators and a quorum of three, all written into its code.

## Reviewer notes

### Mechanism

The contract checks block headers of another chain (SNP_CHAIN_ID 4744). It recovers each header signature with ecrecover and wants three different addresses among V0 to V3; an unknown address reverts 0xe021c4. 0xf0c51931 pays the token to the recipient named in the proof; 0xabf5e67e sells it first and pays a tip to the sender. Neither names a sender; the second wants an account without code. 0x1b1710f8, 0x66273772 and 0xe3c32a49 also reach the check. The admin can pause, set the operator and the guardian, and rescue other tokens, not the bridged one (0x772358ef6ed3e18bde1263f7d229601c5fa81875). Rated MEDIUM (exposure rubric, step 3): the validators signed releases in October 2026, so users can leave for a new deployment.

### Checks

- eth_getCode at block 26,700,000: 19,732 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x47c07b022033d7b76c33757c4bbdb55e4c96b33c
- Sourcify and Routescan for 0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
