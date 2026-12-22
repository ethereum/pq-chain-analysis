---
id: axelarcarbongateway-4ab44c7e-rotate-signer-before-migrating
format: 2
title: AxelarCarbonGateway withdrawals stop if Axelar's operators take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit operator signatures; operators with code cannot vouch, and only operators or governance replace them.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  name: "AxelarCarbonGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b#code
  proxy_of: "0x6165353fc873328316d5299b86e855b74fd83389"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdf1c818d3ee61e8276653c44c8f8789d69980972"
value:
  usd: 620
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Have Axelar's operators rotate their keys with a signed operatorship transfer before any operator account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: gateway
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: gateway()(address)
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: the gateway trusts Axelar's gateway
  for: [what, evidence-2]
- id: deposit
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonGateway.sol
  line: 169
  has: "function deposit(address tokenSender, string calldata carbonReceiver, address asset, uint256 amount)"
  says: a user locks an asset in the gateway to send it to Carbon
  for: [what, evidence-1, whose]
- id: validate
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonExecutable.sol
  line: 29
  has: "if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, payloadHash)) {"
  says: a message runs only after the gateway validates it
  for: [what, evidence-1, evidence-2]
- id: execute
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonGateway.sol
  line: 408
  has: "function _execute(string calldata sourceChain_, string calldata sourceAddress_, bytes calldata payload_)"
  says: Carbon's messages carry withdraw, execute and token actions
  for: [what]
- id: withdraw
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonGateway.sol
  line: 379
  has: "uint256 transferredAmount = _transferOut(decodedData.asset, decodedData.receiver, decodedData.amount);"
  says: a Withdraw message pays the receiver it names
  for: [what, evidence-1]
- id: transferout
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonGateway.sol
  line: 316
  has: "SafeERC20.safeTransfer(IERC20(asset), receiver, amount);"
  says: the gateway sends the locked asset to that receiver
  for: [what, evidence-1, justification]
- id: gatewayvalidate
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 240
  has: "function validateContractCall("
  says: the gateway approves a call only from a command batch it executed
  for: [what, evidence-2]
- id: gatewayproof
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 519
  has: "bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);"
  says: each command batch is checked against the auth module's operator proof
  for: [what, evidence-2, justification]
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
- id: gatewayrotate
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  line: 725
  has: "function transferOperatorship(bytes calldata newOperatorsData, bytes32) external onlySelf {"
  says: the gateway replaces the operator set only after its own execute proof
  for: [action, justification, evidence-3]
- id: gatewayupgrade
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: contracts/AxelarGateway.sol
  lines: [435, 439]
  has: "onlyGovernance"
  says: only Axelar's governance can upgrade the gateway
  for: [action, notes]
- id: upgrade
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: src/AxelarCarbonGateway.sol
  line: 127
  has: "if (!hasRole(DEFAULT_ADMIN_ROLE, _msgSender())) {"
  says: the gateway's admin role can upgrade the gateway
  for: [notes]
- id: admin
  logs: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21162885
  to: 21162885
  has: "df1c818d3ee61e8276653c44c8f8789d69980972"
  says: the gateway's admin role was granted at deployment to 0xdf1c818d
  for: [admin, notes]
- id: live
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: paused()(bool)
  is: false
  says: the gateway is not paused, so the path is live
  for: [what]
- id: adminnow
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xdf1c818d3ee61e8276653c44c8f8789d69980972"]
  is: false
  says: 0xdf1c818d does not hold the default admin role at the block
  for: [notes]
---

## What happens

Users deposit assets into AxelarCarbonGateway for Carbon; Carbon's messages release them to a named receiver. A message runs only after Axelar's gateway validates it with its operators' ECDSA signatures. If operators take real code, they cannot vouch and withdrawals stop until the set is replaced.

## Evidence

- [AxelarCarbonGateway](https://etherscan.io/address/0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b#code) locks an asset in `deposit` and pays a Withdraw message's receiver in `_withdraw`.
- [AxelarGateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code) runs a message only after `validateContractCall`, which needs the operators' proof in `execute`.
- The [auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers operators with ECDSA; only an operatorship proof or a gateway upgrade changes the set.

## Reviewer notes

### Mechanism

`deposit` (line 169) pulls a user's asset into the gateway and sends a payload to Carbon through Axelar's gateway. A message from Carbon reaches `execute` (AxelarCarbonExecutable line 21), which calls `gateway.validateContractCall` (line 29) before `_execute` (AxelarCarbonGateway line 408). A Withdraw payload calls `_withdraw` (line 375), which calls `_transferOut` (line 379) and transfers the asset to the receiver the message names (line 316); WithdrawAndExecute also runs a call through `CarbonGenericCaller`.

Axelar's gateway approves a call only from a command batch it executed (`validateContractCall`, AxelarGateway line 240), and `execute` accepts a batch only after the auth module validates the operators' proof (line 519). AxelarAuthWeighted recovers each operator with `ECDSA.recover` (line 105) and requires the recovered weight to reach the threshold (line 113). The set changes only through the gateway's `transferOperatorship` (AxelarAuthWeighted line 51, onlyOwner; the gateway calls it from `execute` after `validateProof` returns allowOperatorshipTransfer, AxelarGateway line 725). Only Axelar's governance can upgrade the gateway (AxelarGateway lines 435-439, onlyGovernance; the proxy only forwards to that code); the holder of the Carbon gateway's DEFAULT_ADMIN_ROLE can upgrade this gateway (line 127).

Under EIP-8151 an operator account with real code recovers no address, so its signature stops counting. The relayer that calls `execute` cannot make operators vouch. With fewer valid operators than the threshold, Carbon's messages are not validated: withdrawals and executions stop and deposits stay locked in the gateway until the operators rotate their keys or the gateway is upgraded.

### Checks

- Read at block 26,680,000: proxy 0x4ab44c7e (EIP-1967 implementation 0x6165353f), upgradeable yes, admin 0xdf1c818d as scaffolded, gateway 0x4f449524, auth module 0x3d3c73e9, not paused, value 0.00 ETH + 12 priced tokens = $620.
- The gateway's admin role was granted at deployment (block 21,162,885) to 0xdf1c818d (`admin`), but hasRole(DEFAULT_ADMIN_ROLE, 0xdf1c818d) is false at the block (`adminnow`).
- Deposits are users': `deposit` pulls the asset from the caller and only a validated Carbon message pays it out; the gateway has no fee withdrawal.
- Value counts only ETH and priced tokens; 12 priced tokens are held, most USDC, WBTC, DAI and LINK.

### Questions

- Who holds DEFAULT_ADMIN_ROLE at the block? 0xdf1c818d was granted it at deployment, but hasRole is false at 26,680,000.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: checked by casparschwa: nothing on the Carbon gateway replaces the gateway it trusts (set only in initialize), and it has no admin withdrawal; stays a candidate on who holds its admin role.
- 2026-12-22: casparschwa corrected the upgrade path: only Axelar's governance upgrades the gateway; the proxy has no admin upgrade.
