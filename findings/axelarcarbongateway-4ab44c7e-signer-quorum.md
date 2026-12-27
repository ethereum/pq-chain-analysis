---
id: axelarcarbongateway-4ab44c7e-signer-quorum
format: 2
title: "Carbon bridge gateway pays withdrawals on Axelar's forgeable operator keys"
status: confirmed
severity: MEDIUM
justification: "Forged operator keys release the locked assets; the gateway's admin Safe can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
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
  usd: 626
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway so that a withdrawal also needs a post-quantum attestation."
evidence_level: source
checks:
- id: "gateway"
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: "gateway()(address)"
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: "the gateway trusts Axelar's gateway"
  for:
  - what
  - evidence-1
- id: "deposit"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 169
  has: "function deposit(address tokenSender, string calldata carbonReceiver, address asset, uint256 amount)"
  says: "a user locks an asset in the gateway to send it to Carbon"
  for:
  - what
  - whose
- id: "validate"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonExecutable.sol"
  line: 29
  has: "if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, payloadHash)) {"
  says: "a message runs only after the gateway validates it"
  for:
  - what
  - evidence-1
  - justification
- id: "execute"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 408
  has: "function _execute(string calldata sourceChain_, string calldata sourceAddress_, bytes calldata payload_)"
  says: "Carbon's messages carry withdraw, execute and token actions"
  for:
  - what
  - evidence-1
- id: "withdraw"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 379
  has: "uint256 transferredAmount = _transferOut(decodedData.asset, decodedData.receiver, decodedData.amount);"
  says: "a Withdraw message pays the receiver it names"
  for:
  - what
  - evidence-1
- id: "transferout"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 316
  has: "SafeERC20.safeTransfer(IERC20(asset), receiver, amount);"
  says: "the gateway sends the locked asset to that receiver"
  for:
  - what
  - evidence-1
- id: "gatewayproof"
  source: "0x16c22cbdd77350b1ac88adda344f691c12f41960"
  file: "contracts/AxelarGateway.sol"
  line: 519
  has: "bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);"
  says: "each command batch is checked against the auth module's operator proof"
  for:
  - evidence-2
- id: "authmodule"
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: "authModule()(address)"
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: "the gateway's auth module is AxelarAuthWeighted"
  for:
  - evidence-2
- id: "recover"
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: "contracts/auth/AxelarAuthWeighted.sol"
  line: 105
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: "each operator signature is recovered with ECDSA"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "weight"
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: "contracts/auth/AxelarAuthWeighted.sol"
  line: 113
  has: "if (weight >= threshold) return;"
  says: "the recovered operators' weights must reach the threshold"
  for:
  - evidence-2
- id: "upgrade"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 127
  has: "if (!hasRole(DEFAULT_ADMIN_ROLE, _msgSender())) {"
  says: "the gateway's admin role can upgrade the gateway"
  for:
  - evidence-3
  - justification
  - action
- id: "adminsafe"
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"]
  is: true
  says: "the Safe 0x69cfa6d0 holds the admin role at the block"
  for:
  - evidence-3
  - justification
  - admin
- id: "adminsafe-upgrades"
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0x6165353fc873328316d5299b86e855b74fd83389", "0x"]
  from: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
  reverts_with: "Cannot upgrade to the same implementation"
  says: "the Safe passes the upgrade's role check (it stops only because the code is the same)"
  for:
  - evidence-3
- id: "adminsafe-threshold"
  call: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owners must sign for the Safe"
  for:
  - evidence-3
- id: "live"
  call: "0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused, so the path is live"
  for:
  - notes
- id: "withdraw-paused-gate"
  source: "0x6165353fc873328316d5299b86e855b74fd83389"
  file: "src/AxelarCarbonGateway.sol"
  line: 375
  has: "function _withdraw(bytes memory data_) internal whenNotPaused {"
  says: "a withdrawal stops only while the gateway is paused"
  for:
  - notes
- id: safe-no-guard
  storage: "0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the Safe has no guard that could stop the transaction
  for: [justification, action, notes]
- id: safe-exec
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c05e827be84094226fac3069ea4825fd6d2a0e35/safe-fixes/README.md"
  says: "on a fork, the Safe's own execTransaction with 3 approvals upgrades the gateway"
  for: [justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Withdraw runs after Axelar's validateContractCall, whose auth module ECDSA-recovers weighted operators; _transferOut pays the named receiver; not paused; the Safe can upgrade"
  claims: "bf97fa5c7267090b08845400a6d3292036d4f4c3b072ec0f4289c69e43458710"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _withdraw pays the receiver once the gateway validates the message (AxelarCarbonGateway.sol:375-379), AxelarAuthWeighted recovers each operator by ECDSA (:105); the 3-of-5 Safe holds the upgrade role"
  claims: "198f8a2f06358dfed360fa4f778781f57feb9d26e206b6edc4a5d226bfacd95a"
related:
- axelarcarbongateway-4ab44c7e-rotate-signer-before-migrating
---

## What happens

This gateway holds assets users locked to move them to the Carbon chain. It pays a withdrawal that arrives as an Axelar message, and Axelar's operators sign those with ECDSA. A quantum attacker who derives enough operator keys can send itself the assets.

## Evidence

- [The gateway](https://etherscan.io/address/0x6165353fc873328316d5299b86e855b74fd83389#code) pays the receiver a message names, once Axelar's gateway validates the message.
- [Axelar's auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers each operator signature with ECDSA and adds up their weight.
- A [3-signature Safe](https://etherscan.io/address/0x69cfa6d0f45c02ae6a24db4a214013d0de4c6016) can upgrade this gateway.

## Reviewer notes

### Mechanism

execute (AxelarCarbonExecutable) calls gateway.validateContractCall; a Withdraw payload then runs _transferOut. Axelar's gateway 0x4f449524 approves calls only from command batches whose proof AxelarAuthWeighted accepts: ECDSA.recover per operator, weight at least the threshold. Rated MEDIUM (exposure rubric, step 3): a contract upgrade, here or at Axelar.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6165353fc873328316d5299b86e855b74fd83389
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x4ab44c7e881ee37cb02bc0c98547a0bbfad9291b: not verified
- Sourcify for 0x6165353fc873328316d5299b86e855b74fd83389: verified, name AxelarCarbonGateway
- value at block 26,700,000: 0.00 ETH + 12 priced tokens = $626
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on a withdrawal at the block: Axelar's validation, the source chain and address the payload names, a new nonce, and whenNotPaused (paused is false). The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: AxelarCarbonGateway is the most derived contract; its _authorizeUpgrade requires DEFAULT_ADMIN_ROLE, which the Safe holds and passes, so upgradeable stands. MEDIUM kept (step 3: an upgrade by the 3-signature Safe, or at Axelar).
- 2026-12-26: checked that the Safe has no guard and can send the upgrade itself, with no Axelar vote (#5580); MEDIUM kept.
