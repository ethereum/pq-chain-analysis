---
id: contract-09beeedf-signer-quorum
format: 2
title: "Oraichain bridge pays batches on forgeable validator ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out the bridge; its admin Safe can move the funds to a new one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 72
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures and move the funds there."
evidence_level: bytecode
checks:
- id: "prefix"
  bytecode: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the code hashes signed data with the Ethereum Signed Message prefix before recovering it"
  for:
  - evidence-1
  - action
- id: "threshold"
  bytecode: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  has: "63aaaaaaaa"
  says: "the power threshold 0xaaaaaaaa, two thirds of 2^32, is pushed in the signature check"
  for:
  - what
  - evidence-1
  - justification
- id: "batch"
  selector: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "submitBatch((address[],uint256[],uint256,uint256,address),(uint8,bytes32,bytes32)[],uint256[],address[],uint256[],uint256,address,uint256)"
  says: "the code has the Gravity bridge's signed batch payout"
  for:
  - what
  - evidence-1
- id: "valset"
  selector: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "updateValset((address[],uint256[],uint256,uint256,address),(address[],uint256[],uint256,uint256,address),(uint8,bytes32,bytes32)[])"
  says: "the code has the Gravity bridge's validator set update, signed by the current set"
  for:
  - evidence-1
- id: "valset-nonce"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "state_lastValsetNonce()(uint256)"
  is: 80
  says: "the validator set has been replaced, the latest at nonce 80"
  for:
  - notes
- id: "deposit"
  selector: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "sendToCosmos(address,string,uint256)"
  says: "users deposit tokens to the bridge with sendToCosmos"
  for:
  - what
  - whose
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x09beeedf51aa45718f46837c94712d89b157a9d3"]
  is: 38734513
  says: "the bridge holds about 34 USDT of bridged tokens"
  for:
  - what
  - whose
- id: "no1271"
  bytecode: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  has: "1626ba7e"
  absent: true
  says: "no ERC-1271 isValidSignature(bytes32,bytes) call"
  for:
  - notes
- id: "admin"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "getAdminAddress()(address)"
  is: "0xd7f771664541b3f647cba2be9ab1bc121beec913"
  says: "the admin is the Safe 0xd7f7...c913"
  for:
  - evidence-3
  - justification
  - admin
- id: "admin-safe"
  call: "0xd7f771664541b3f647cba2be9ab1bc121beec913"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the admin is a Safe with a threshold of 3"
  for:
  - evidence-3
- id: "admin-withdraw"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  data: "0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd7f771664541b3f647cba2be9ab1bc121beec913"
  is: "0x"
  says: "withdrawToken (0x9e281a98) from the admin Safe moves USDT out"
  for:
  - evidence-3
  - justification
- id: "other-withdraw"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  data: "0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x10049c176e29f1ab862cfd9595b743ccbc5f6e09"
  reverts: true
  says: "withdrawToken from another account reverts"
  for:
  - evidence-3
- id: "tx"
  tx: "0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c"
  to: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  ok: true
  says: "a signed batch payout succeeded at block 26,421,213"
  for:
  - evidence-2
- id: "no-pause"
  selector: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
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
  note: "tools/verify_card.py, another model, from --prepare: the Gravity-style code ECDSA-recovers validators up to 0xaaaaaaaa of power for batches and valsets; the cited batch paid out; admin Safe withdraws; no pause selector"
  claims: "fc3c8b6e0f14e75c6808448e7ca8f7c493a529e3c005bac42ee027f6e47b0eaf"
related:
- contract-09beeedf-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens users sent to Oraichain. It pays batches of withdrawals that validators with two thirds of the power sign with ECDSA. A quantum attacker who derives those keys can sign batches that pay the tokens to any address.

## Evidence

- [The code](https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code) checks the signers' power against two thirds of the total, for batches and for new validator sets.
- [A batch](https://etherscan.io/tx/0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c) succeeded in block 26,421,213.
- The admin, a [3-signature Safe](https://etherscan.io/address/0xd7f771664541b3f647cba2be9ab1bc121beec913), can withdraw tokens by a direct call.

## Reviewer notes

### Mechanism

Unverified Gravity bridge code. submitBatch, submitLogicCall and updateValset check the current set against the stored checkpoint, recover each signature with ecrecover and sum power until it exceeds 0xaaaaaaaa of 2^32. The set has been replaced 80 times, each on the current set's signatures. The contract isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment; the admin can move the funds.

### Checks

- eth_getCode at block 26,700,000: 13,604 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x09beeedf51aa45718f46837c94712d89b157a9d3: not verified
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $72
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: a validator set matching the stored checkpoint, signatures over two thirds of its power and a new batch nonce; the code has no pause. The path is live (a batch paid out in block 26,421,213).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards read; MEDIUM kept (step 3: a new deployment, the admin Safe moving the funds meanwhile).
