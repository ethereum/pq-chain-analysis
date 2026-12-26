---
id: axelarcarbongateway-4ab44c7e-rotate-signer-before-migrating
format: 2
title: AxelarCarbonGateway withdrawals stop if Axelar's operators take real code
status: confirmed
severity: HIGH
justification: "If Axelar's operators' accounts take real code, users' assets stay locked unless the admin Safe upgrades the gateway."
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
  admin: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
value:
  usd: 620
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Have the admin Safe upgrade the gateway to release what is still locked, before any Axelar operator account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence rests on a check that re-ran: users' withdrawals need Axelar operators' signatures that relayers send; only the admin Safe's upgrade avoids them."
  claims: "a6eaa5ca3b95345a47d11e84362d430c9da03709c7af4a0a5134e28511463501"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only the admin Safe's upgrade of this gateway prevents it. The checks were re-read at the card's block."
  claims: "ccb7c4c618a9de5f9ec335ddbc706c391cb8c03d5cd61b60df63e80503413dbc"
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
  for: [action, justification, admin, notes]
- id: adminsafe
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"]
  is: true
  says: the Safe 0x69cfa6d0 holds the admin role at the block
  for: [admin, action, justification, notes]
- id: adminsafe-upgrades
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: upgradeToAndCall(address,bytes)()
  args: ["0x6165353fc873328316d5299b86e855b74fd83389", "0x"]
  from: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
  reverts_with: "Cannot upgrade to the same implementation"
  says: the Safe passes the upgrade's role check (it stops only because the code is the same)
  for: [admin, action, justification, notes]
- id: adminsafe-threshold
  call: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
  fn: getThreshold()(uint256)
  is: 3
  says: three owners must sign for the Safe
  for: [notes]
- id: governance
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: governance()(address)
  is: "0x7acbae6cba67d78aaf69e47000884ae00f9b2525"
  says: Axelar's governance contract is 0x7acbae6c
  for: [justification, evidence-3, notes]
- id: governance-gateway
  call: "0x7acbae6cba67d78aaf69e47000884ae00f9b2525"
  fn: gateway()(address)
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: that contract takes its messages from the same gateway
  for: [justification, evidence-3, notes]
- id: governance-execute
  source: "0x7acbae6cba67d78aaf69e47000884ae00f9b2525"
  file: contracts/governance/InterchainGovernance.sol
  lines: [128, 133]
  has: ") internal override onlyGovernance(sourceChain, sourceAddress) {"
  says: a governance decision reaches it only as a message
  for: [justification, evidence-3, notes]
- id: admin
  logs: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21162885
  to: 21162885
  has: "df1c818d3ee61e8276653c44c8f8789d69980972"
  says: the gateway's admin role was granted at deployment to 0xdf1c818d
  for: [notes]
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

Users deposit assets here for Carbon; Carbon's messages release them to a named receiver. A message runs only after Axelar's gateway validates it with its operators' ECDSA signatures. If operators take real code, they cannot vouch, and withdrawals stop unless this gateway is upgraded.

## Evidence

- [AxelarCarbonGateway](https://etherscan.io/address/0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b#code) locks an asset in `deposit` and pays a Withdraw message's receiver in `_withdraw`.
- [AxelarGateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code) runs a message only after `validateContractCall`, which needs the operators' proof in `execute`.
- The [auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers operators with ECDSA; a new set, or a new decision of Axelar's governance, needs the current operators' proof.

## Reviewer notes

### Mechanism

`deposit` (line 169) takes a user's asset and sends a payload to Carbon through Axelar's gateway. A message from Carbon must pass `gateway.validateContractCall` (AxelarCarbonExecutable line 29) before `_execute` (line 408); a Withdraw payload then pays the receiver it names (lines 379, 316).

Axelar's gateway approves a call only from a command batch it executed (AxelarGateway line 240), after the auth module validates the operators' proof (line 519). AxelarAuthWeighted recovers each operator with `ECDSA.recover` (line 105) and needs their weight to reach the threshold (line 113). Under EIP-8151 an operator with real code recovers no address, and the relayer that calls `execute` cannot make it vouch.

A new operator set needs the current operators' proof (AxelarGateway line 725). Only Axelar's governance upgrades Axelar's gateway (lines 435-439), and it takes each new decision as a message through the same gateway (InterchainGovernance lines 128-133), so it needs that proof too. The holder of this gateway's DEFAULT_ADMIN_ROLE can upgrade it without the operators (AxelarCarbonGateway line 127).

### Checks

- Read at block 26,680,000: proxy 0x4ab44c7e (EIP-1967 implementation 0x6165353f), upgradeable yes, gateway 0x4f449524, auth module 0x3d3c73e9, not paused, value 0.00 ETH + 12 priced tokens = $620.
- The gateway's admin role was granted at deployment (block 21,162,885) to 0xdf1c818d (`admin`), which no longer holds it (`adminnow`); the Safe 0x69cfa6d0 (three owners must sign) does (`adminsafe`), and its upgrade call passes the role check.
- Demex, the exchange on Carbon, is closing: it planned withdrawals on Arbitrum only, for 90 days after a 30-day review from the end of October 2026 (https://blog.dem.exchange/demex-is-sunsetting).
- Deposits are users': `deposit` pulls the asset from the caller and only a validated Carbon message pays it out; the gateway has no fee withdrawal.
- Value counts only ETH and priced tokens; 12 priced tokens are held, most USDC, WBTC, DAI and LINK.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: checked by casparschwa: nothing on the Carbon gateway replaces the gateway it trusts (set only in initialize), and it has no admin withdrawal; stays a candidate on who holds its admin role.
- 2026-12-22: casparschwa corrected the upgrade path: only Axelar's governance upgrades the gateway; the proxy has no admin upgrade.
- 2026-12-22: #4544: the admin is the Safe 0x69cfa6d0; Axelar's governance is no way around the operators, since its decisions come through the same gateway; justification, action and evidence corrected, and confirmed.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only the admin Safe's upgrade of this gateway prevents it.
