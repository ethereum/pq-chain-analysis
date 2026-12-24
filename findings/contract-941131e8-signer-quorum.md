---
id: contract-941131e8-signer-quorum
format: 2
title: "USDC claim contract pays on three validators' forgeable ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged validator keys claim the contract's USDC; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x941131e857a6100a37298c2c571c7f4c823caded"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x941131e857a6100a37298c2c571c7f4c823caded#code
  proxy_of: "0xf5656c7d6533c49928ca46e08189d174d285023e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x568a23222363c923aef0268696b68e43c932e7df"
value:
  usd: 3461
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum validator signatures on claims."
evidence_level: bytecode
checks:
- id: "claimsel"
  selector: "0xf5656c7d6533c49928ca46e08189d174d285023e"
  fn: "claim(uint256,bytes32,bytes[],address[])"
  says: "the implementation has the signed claim function"
  for:
  - what
  - evidence-1
- id: "noerc1271"
  bytecode: "0xf5656c7d6533c49928ca46e08189d174d285023e"
  has: "631626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "min3"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "minValidator()(uint32)"
  is: "3"
  says: "three validator signatures are required"
  for:
  - what
  - evidence-1
  - justification
- id: "vals"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: "3"
  says: "three validators hold the role"
  for:
  - what
  - evidence-1
  - justification
- id: "usdc"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "usdcAddress()(address)"
  is: "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"
  says: "the contract pays in USDC"
  for:
  - what
- id: "bal"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x941131e857a6100a37298c2c571c7f4c823caded"]
  is: "3461438253"
  says: "the contract holds about 3,461 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "tx1"
  tx: "0x0f3ab03ac7677ea7f6102daf1e3ab201fea65ea5dbe2fc49e27f8be95960114e"
  to: "0x941131e857a6100a37298c2c571c7f4c823caded"
  ok: true
  says: "a signed claim succeeded"
  for:
  - evidence-2
  - what
- id: "addok"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "addValidator(address)()"
  args: ["0x1111111111111111111111111111111111111111"]
  from: "0x3688d570E3A3015EA417549a79547FDbD4AA29D8"
  is: ""
  says: "the admin can add a validator"
  for:
  - evidence-3
- id: "revok"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "revokeValidator(address)()"
  args: ["0x11c27eC908dCD8aA37A41F0654aA26256f1ac9E1"]
  from: "0x3688d570E3A3015EA417549a79547FDbD4AA29D8"
  is: ""
  says: "the admin can revoke a validator"
  for:
  - evidence-3
- id: "addno"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "addValidator(address)()"
  args: ["0x1111111111111111111111111111111111111111"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "Yata: caller is not admin"
  says: "other callers cannot add validators"
  for:
  - evidence-3
- id: "notpaused"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "paused()(bool)"
  is: "false"
  says: "claims are not paused"
  for:
  - notes
- id: "dep"
  call: "0x941131e857a6100a37298c2c571c7f4c823caded"
  fn: "depositOf(address)(uint256)"
  args: ["0x3d63d018a14ebe525e90d49a03ed3d8764555d34"]
  is: "7000000000"
  says: "the evidence claimer deposited 7,000 USDC"
  for:
  - what
  - whose
- id: "up-admin"
  storage: "0x941131e857a6100a37298c2c571c7f4c823caded"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000568a23222363c923aef0268696b68e43c932e7df"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0x568a23222363c923aef0268696b68e43c932e7df"
  fn: "owner()(address)"
  is: "0x3688d570e3a3015ea417549a79547fdbd4aa29d8"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the real claim recovered three validators with ecrecover, minValidator is 3 with three role holders, claims are not paused, and the admin contract's owner can upgrade"
  claims: "80bd8915af817dfcb0f30aceb87f9cc2377e2e9401390fdaabf3c6431c371631"
related:
- contract-941131e8-rotate-signer-before-migrating
---

## What happens

This contract holds USDC users deposited. It pays a claim that carries ECDSA signatures of three validators; three are listed. A quantum attacker who derives the three keys can sign claims of all the USDC for any address.

## Evidence

- [The contract](https://etherscan.io/address/0x941131e857a6100a37298c2c571c7f4c823caded) needs three validator signatures, and three accounts hold the validator role.
- [A signed claim](https://etherscan.io/tx/0x0f3ab03ac7677ea7f6102daf1e3ab201fea65ea5dbe2fc49e27f8be95960114e) succeeded.
- It holds [3,461 USDC](https://etherscan.io/address/0x941131e857a6100a37298c2c571c7f4c823caded); the admin can add and revoke validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation. claim(uint256,bytes32,bytes[],address[]) recovers the signatures with ecrecover and needs minValidator (3) holders of VALIDATOR_ROLE. addValidator and revokeValidator are the admin's. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,280 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf5656c7d6533c49928ca46e08189d174d285023e
- EIP-1967 admin slot at block 26,700,000: 0x568a23222363c923aef0268696b68e43c932e7df
- Sourcify and Etherscan for 0x941131e857a6100a37298c2c571c7f4c823caded: not verified
- Sourcify and Etherscan for 0xf5656c7d6533c49928ca46e08189d174d285023e: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $3,461
- Ruled out: a pause in force: paused() is false.
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade through the admin contract).
