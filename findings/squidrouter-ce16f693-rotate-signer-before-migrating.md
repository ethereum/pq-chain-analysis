---
id: squidrouter-ce16f693-rotate-signer-before-migrating
format: 2
title: Squid's express settlements stop if Axelar's operators take real code
status: confirmed
severity: HIGH
justification: "If Axelar's operators' accounts take real code, whoever fronted tokens isn't repaid unless a change comes first."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xce16f69375520ab01377ce7b88f5ba8c48f8d666"
  name: "SquidRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce16f69375520ab01377ce7b88f5ba8c48f8d666#code
  proxy_of: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7178d1a731a245f7620daa6db6111ef531a91d0d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Axelar's operators rotate their keys with a signed operatorship transfer before any operator account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeWithToken repays the express executor only after the gateway's ECDSA operator proof (AxelarExpressExecutable 54, 86); operators or governance alone replace the set, so third-party holds"
  claims: "ad80458a8ab01df07a16aebbe764c363bb89934ced3730afec90eab87cf261ec"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: the express executor who fronted tokens loses; the router owner's upgrade, or a new operator set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "f4f236f2a98ee06b2a327b2532d6f7fed91651e4dc5c95dd4809e075c31ba2c4"
related: []
unfixed: third-party
checks:
- id: gateway
  call: "0xce16f69375520ab01377ce7b88f5ba8c48f8d666"
  fn: gateway()(address)
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: SquidRouter trusts Axelar's gateway
  for: [what, evidence-2]
- id: express
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/express/AxelarExpressExecutable.sol"
  line: 44
  has: "function executeWithToken("
  says: the gateway-approved message runs executeWithToken
  for: [what, evidence-1]
- id: validate
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/express/AxelarExpressExecutable.sol"
  line: 54
  has: "!gateway.validateContractCallAndMint("
  says: the message runs only after the gateway validates it
  for: [what, evidence-1, evidence-2]
- id: payout
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/express/AxelarExpressExecutable.sol"
  line: 86
  has: "IERC20(gatewayToken).safeTransfer(expressExecutor, amount);"
  says: the gateway-approved message pays the express executor
  for: [what, evidence-1, justification]
- id: expressfront
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/express/AxelarExpressExecutable.sol"
  line: 110
  has: "function expressExecuteWithToken("
  says: an express executor runs the call before the message arrives
  for: [what, justification]
- id: front
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/express/AxelarExpressExecutable.sol"
  line: 144
  has: "IERC20(gatewayToken).safeTransferFrom(expressExecutor, address(this), amount);"
  says: the express executor fronts the token on this chain
  for: [what, justification]
- id: squid
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: contracts/router/SquidRouter.sol
  line: 249
  has: "function _executeWithToken("
  says: SquidRouter executes the destination call with the validated token
  for: [what]
- id: gatewayvalidate
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 267
  has: "function validateContractCallAndMint("
  says: the gateway validates the call and the token mint
  for: [what, evidence-2]
- id: gatewayproof
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 519
  has: "bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);"
  says: the gateway validates each command batch with its auth module
  for: [what, evidence-2]
- id: authmodule
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: authModule()(address)
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: the gateway's auth module is AxelarAuthWeighted
  for: [what, evidence-2]
- id: recover
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: each operator signature is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: weight
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 113
  has: "if (weight >= threshold) return;"
  says: the recovered operators' weights must reach the threshold
  for: [what, evidence-2]
- id: rotate
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 51
  has: "function transferOperatorship(bytes calldata params) external onlyOwner {"
  says: the operator set is replaced only through the gateway, its owner
  for: [action, justification, evidence-3]
- id: gwrotate
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 725
  has: "function transferOperatorship(bytes calldata newOperatorsData, bytes32) external onlySelf {"
  says: a command batch signed by the operators calls transferOperatorship on the auth module
  for: [action, justification, evidence-3]
- id: upgrade
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 439
  has: ") external override onlyGovernance {"
  says: only Axelar's governance can upgrade the gateway
  for: [action, notes, evidence-3]
- id: owner
  call: "0xce16f69375520ab01377ce7b88f5ba8c48f8d666"
  fn: owner()(address)
  is: "0x7178d1a731a245f7620daa6db6111ef531a91d0d"
  says: SquidRouter's owner, which can upgrade it, is a Safe
  for: [admin, upgradeable]
- id: upgradeable
  source: "0xd1373e7ffc30486079f7215b90c49c2251c0d8f8"
  file: "@axelar-network/axelar-gmp-sdk-solidity/contracts/upgradable/Upgradable.sol"
  line: 48
  has: ") external override onlyOwner {"
  says: the implementation's upgrade function is onlyOwner
  for: [upgradeable, admin]
- id: live
  call: "0xce16f69375520ab01377ce7b88f5ba8c48f8d666"
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for: [what]
---

## What happens

SquidRouter repays an express executor on Ethereum through the Axelar gateway's executeWithToken, which validates the message with a weighted operator set signing ECDSA. If operator accounts take real code, their signatures recover nothing and an express executor that fronted tokens is not repaid.

## Evidence

- [SquidRouter](https://etherscan.io/address/0xce16f69375520ab01377ce7b88f5ba8c48f8d666#code) pays the express executor in `executeWithToken` after the gateway validates the message.
- The [gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code) checks each batch with its auth module, which recovers each operator with ECDSA and sums weights.
- Only a signed [operatorship transfer](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code) or a gateway upgrade replaces the operator set.

## Reviewer notes

### Mechanism

SquidRouter inherits Axelar's express executable. An express executor calls `expressExecuteWithToken` (line 110) and transfers the gateway token to the router (line 144); the router runs `_executeWithToken` (SquidRouter line 249) for the user. When the cross-chain message arrives, `executeWithToken` (line 44) calls `gateway.validateContractCallAndMint` (line 54) and pays the express executor the amount (line 86). The gateway validates the command batch through its auth module (`validateProof`, AxelarGateway line 519): AxelarAuthWeighted recovers each operator signature with `ECDSA.recover` (line 105) and sums weights until the threshold is reached (line 113). Under EIP-8151 an operator account with real code recovers no address, so once the remaining operators cannot reach the threshold no message validates and the express executor that fronted tokens is not repaid. The operator set is replaced only by an operatorship transfer inside a command batch signed by the current operators (gateway `transferOperatorship`, line 725, onlySelf; auth `transferOperatorship`, line 51, onlyOwner = gateway), or by an upgrade by Axelar's governance (gateway line 439, onlyGovernance). Whoever sends `executeWithToken` cannot make an operator vouch, so the amended text does not cover it. The operators can withhold their approval today, before any migration, so this is a notice about their keys, not a signature the executor already holds.

### Checks

- Read at block 26,680,000: SquidRouter is a proxy (impl 0xd1373e7f), owner 0x7178d1a7 (a Safe), not paused, value 0; gateway 0x4f449524, auth module 0x3d3c73e9.
- The auth module's card (axelarauthweighted-3d3c73e9-rotate-signer-before-migrating) covers the operator set; this card covers the SquidRouter settlement that depends on it.
- The router holds no funds by design; `rescueFunds` is onlyOwner (SquidRouter line 350).

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-21: #4320 (second reader): read and confirmed; the mechanism says why it is a notice and why it is not covered.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): the express executor who fronted tokens loses; the router owner's upgrade, or a new operator set signed in time, prevents it.
