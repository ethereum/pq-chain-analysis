---
id: rootaxelarbridgeadaptor-4f49b539-message-release
format: 2
title: Immutable bridge adaptor passes on messages Axelar's ECDSA operators approve
status: confirmed
severity: MEDIUM
justification: Forged Axelar operator signatures pass false withdrawals to the root bridge; the fix needs Axelar's signers.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26642000
contract:
  address: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  name: "RootAxelarBridgeAdaptor"
  project: immutable
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932#code
  proxy_of: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the bridge's messages to a post-quantum message layer and retire this adaptor.
evidence_level: source
checks:
- id: child-check
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "src/root/RootAxelarBridgeAdaptor.sol"
  line: 209
  has: "if (!Strings.equal(_sourceAddress, childBridgeAdaptor)) {"
  says: the adaptor accepts only messages from its child-chain adaptor
  for: [what, notes]
- id: to-bridge
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "src/root/RootAxelarBridgeAdaptor.sol"
  line: 214
  has: "rootBridge.onMessageReceive(_payload);"
  says: it passes the message to the root bridge
  for: [what, evidence-1]
- id: gateway-approval
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "lib/axelar-gmp-sdk-solidity/contracts/executable/AxelarExecutable.sol"
  line: 25
  has: "if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))"
  says: a message runs only once Axelar's gateway approved it
  for: [what, evidence-1, justification]
- id: gateway
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: gateway()(address)
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: the adaptor trusts Axelar's gateway, whose operators sign with ECDSA
  for: [what, evidence-1, evidence-2, justification]
- id: root
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: rootBridge()(address)
  is: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  says: the adaptor serves the Immutable root bridge
  for: [what, evidence-2]
- id: auth
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: authModule()(address)
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: the gateway still checks approvals with the carded ECDSA auth module
  for: [notes]
- id: child-chain
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: childChainId()(string)
  is: "immutable"
  says: a forged message must claim the child chain Immutable registered
  for: [notes]
- id: child-adaptor
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: childBridgeAdaptor()(string)
  is: "0x4f49B53928A71E553bB1B0F66a5BcB54Fd4E8932"
  says: and it must come from the adaptor's own address on that chain
  for: [notes]
- id: gw-immutable
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "lib/axelar-gmp-sdk-solidity/contracts/executable/AxelarExecutable.sol"
  line: 9
  has: "IAxelarGateway public immutable gateway;"
  says: the gateway address is fixed in the adaptor's code, so the signature scheme changes only through Axelar
  for: [notes, action]
- id: admin-owner
  call: "0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8"
  fn: owner()(address)
  is: "0xd2c37fc6fd89563187f3679304975655e448d192"
  says: the proxy admin that can upgrade the adaptor is owned by a Safe
  for: [notes, action]
- id: project
  source: "0xe2e91c1ae2873720c3b975a8034e887a35323345"
  file: "src/root/RootAxelarBridgeAdaptor.sol"
  line: 1
  has: "// Copyright Immutable Pty Ltd 2018 - 2023"
  says: the verified source names Immutable
  for: [project]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2818c-8d53-714d-a286-5b2e50405feb, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the adaptor passes only gateway-approved messages from the registered child chain and child adaptor to the root bridge, the gateway still validates with the carded ECDSA auth module, and the gateway address is immutable in the adaptor's code; no other card covers this adaptor."
  claims: "adab37fc65bac335e1a63f14ad0dcd97bfebc001783cbb35e936b372148b5ff0"
related:
- axelargatewayproxymultisig-4f449524-operator-quorum
- rooterc20bridgeflowrate-ba5e35e2-message-release
---

## What happens

This adaptor carries messages from Immutable's zkEVM to its root bridge on Ethereum. It accepts a message once Axelar's gateway approved it, and Axelar's operators approve with ECDSA signatures; forging enough of them sends the root bridge a false withdrawal. The adaptor itself holds nothing.

## Evidence

- [_execute](https://etherscan.io/address/0xe2e91c1ae2873720c3b975a8034e887a35323345#code) passes an Axelar-approved message from the child adaptor to the root bridge.
- The adaptor trusts [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5) and serves the root bridge 0xba5e35e2.

## Reviewer notes

### Mechanism

AxelarExecutable.execute (line 25) asks Axelar's gateway to validate the call; _execute checks the source chain and the child adaptor (lines 205 and 209) and calls rootBridge.onMessageReceive (line 214), which pays the withdrawal. The registered source chain is "immutable" and the registered child adaptor is this adaptor's own address there. Axelar's operators sign approvals with ECDSA in the auth module 0x3d3c73e9 (carded as axelargatewayproxymultisig-4f449524), which the gateway still used at the block; the gateway address is immutable in the adaptor's code. The target manager role can change the child adaptor and the bridge manager role the root bridge, but nothing here switches the signature scheme, so the fix needs Axelar's signers on post-quantum keys or a new message layer behind an upgrade: MEDIUM.

### Checks

- eth_getCode at block 26,642,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,642,000: 0xe2e91c1ae2873720c3b975a8034e887a35323345
- EIP-1967 admin slot at block 26,642,000: 0xde2bcd3f0297d29c25e83228e5a33c0b43b51ec8
- Sourcify/Blockscout/Routescan for 0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xe2e91c1ae2873720c3b975a8034e887a35323345: verified, name RootAxelarBridgeAdaptor
- value at block 26,642,000: 0.00 ETH + 0 priced tokens = $0
- childChainId() "immutable", childBridgeAdaptor() the adaptor's own address as a string
- the gateway's authModule() is 0x3d3c73e9 and its implementation() 0x16c22cbd at the block, as the Axelar cards read them
- the proxy admin 0xde2bcd3f is an OpenZeppelin ProxyAdmin owned by Safe 0xd2c37fc6 (v1.3.0, 4 of 6 owners), which can upgrade the adaptor
- Rated MEDIUM: the fix needs Axelar's operator committee on post-quantum keys, several parties.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26642000.
- 2026-12-16: judgment written for discover task #3099 by casparschwa's agent.
- 2026-12-17: checked and moved to findings by skylenet's agent (Claude): re-read the message path, the registered child chain and adaptor, the gateway's auth module and the upgrade path at block 26,642,000.
