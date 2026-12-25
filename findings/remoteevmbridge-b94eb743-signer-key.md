---
id: remoteevmbridge-b94eb743-signer-key
format: 2
title: "USDC bridge releases on its one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the bridge's USDC; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"
  name: "RemoteEVMBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb94eb74361285c281fe84a18fd1d1c9f287c6e37#code
  proxy_of: "0x700f4bae6f498bd6ddcf0d91409075b322ec2f64"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd5e2b3d455e3ab1f3856d405a399c15b676f5ee8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures on releases."
evidence_level: source
checks:
- id: "recover"
  source: "0x700f4bae6f498bd6ddcf0d91409075b322ec2f64"
  file: "contracts/RemoteEVMBridge.sol"
  line: 611
  has: "(address signer, ECDSA.RecoverError err, ) = ECDSA.tryRecover(digest, signatures[i]);"
  says: "_verifyValidatorQuorum recovers a signer with ECDSA"
  for:
  - what
  - evidence-1
  - action
- id: "setter"
  selector: "0x700f4bae6f498bd6ddcf0d91409075b322ec2f64"
  fn: "grantRole(bytes32,address)"
  says: "the code has grantRole"
  for:
  - evidence-3
- id: "signed-tx"
  tx: "0xecd77d13f78a23a4db6bbb3d65c87c8e570e0b1b061a00116fa9d2332e35b2ef"
  ok: true
  says: "a transaction in which this contract recovered a signature"
  for:
  - evidence-2
- id: "no-1271"
  bytecode: "0x700f4bae6f498bd6ddcf0d91409075b322ec2f64"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "quorum"
  call: "0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"
  fn: "quorumThreshold()(uint256)"
  says: "the validator signatures a release needs"
  is: 1
  for:
  - what
  - evidence-1
  - justification
- id: "count"
  call: "0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"
  fn: "validatorCount()(uint256)"
  says: "the validators the bridge lists"
  is: 1
  for:
  - what
  - evidence-1
  - justification
- id: "pay"
  source: "0x700f4bae6f498bd6ddcf0d91409075b322ec2f64"
  file: "contracts/RemoteEVMBridge.sol"
  line: 587
  has: "USDC_TOKEN.safeTransfer(req.receiver, req.usdcAmountToRelease);"
  says: "after the check, the release pays the receiver"
  for:
  - what
  - evidence-1
- id: "up-admin"
  storage: "0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d5e2b3d455e3ab1f3856d405a399c15b676f5ee8"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0xd5e2b3d455e3ab1f3856d405a399c15b676f5ee8"
  fn: "owner()(address)"
  is: "0xb4f98d22dd011671b2eeddfa4b582b9e263a9859"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb94eb74361285c281fe84a18fd1d1c9f287c6e37"]
  is: 5805
  says: "the bridge holds 0.0058 USDC at the block"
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
  note: "tools/verify_card.py, another model, from --prepare: _verifyValidatorQuorum tryRecovers each signature, needs the one listed validator (RemoteEVMBridge.sol:611), then the release pays USDC (587); not paused; the proxy admin upgrades"
  claims: "37b17b70c73ece5ad6520d844be241c0ef2b1a35f26ace2e6b37c1e5c5412f88"
related:
- remoteevmbridge-b94eb743-rotate-signer-before-migrating
---

## What happens

This bridge takes USDC for another chain and pays it back when its one validator signs the release with ECDSA. A quantum attacker who derives that key can sign releases of its USDC to any address.

## Evidence

- [_verifyValidatorQuorum](https://etherscan.io/address/0x700f4bae6f498bd6ddcf0d91409075b322ec2f64#code) recovers each signature with ECDSA and stops at the quorum, one of one today.
- [A transaction](https://etherscan.io/tx/0xecd77d13f78a23a4db6bbb3d65c87c8e570e0b1b061a00116fa9d2332e35b2ef) in which the bridge recovered a signature succeeded.
- The admin can grant and revoke [validators](https://etherscan.io/address/0x700f4bae6f498bd6ddcf0d91409075b322ec2f64#code), who still sign with ECDSA.

## Reviewer notes

### Mechanism

The release (RemoteEVMBridge.sol 582-587) calls _verifyValidatorQuorum over the request's digest, then transfers USDC to its receiver. The check recovers each signature with ECDSA.tryRecover, requires a listed validator without repeats and returns at quorumThreshold. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x700f4bae6f498bd6ddcf0d91409075b322ec2f64
- EIP-1967 admin slot at block 26,700,000: 0xd5e2b3d455e3ab1f3856d405a399c15b676f5ee8
- Sourcify and Etherscan (a Similar Match only) for 0xb94eb74361285c281fe84a18fd1d1c9f287c6e37: not verified; Etherscan shows only a Similar Match of 0x8efced1ac631610d19b7989bc2a502fb79335bb4, a lead
- Sourcify for 0x700f4bae6f498bd6ddcf0d91409075b322ec2f64: verified, name RemoteEVMBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on the release at the block: whenNotPaused (false), an unfulfilled request id recomputed from the payload, this chain and the expected source bridge, a live deadline and the one validator's signature. The path is live; it holds 0.0058 USDC.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and the balance read; MEDIUM kept (step 3: the proxy admin's upgrade).
