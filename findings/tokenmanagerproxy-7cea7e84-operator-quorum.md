---
id: tokenmanagerproxy-7cea7e84-operator-quorum
format: 2
title: Axelar DRAGONX token manager pays out on forgeable operator keys
status: confirmed
severity: HIGH
justification: "Forged Axelar operator keys release the tokens; any fix must pass on the same 31 operators' signatures."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7cea7e8433ce951ef776c5e2cffe995f574dabd2"
  name: "TokenManagerProxy"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7cea7e8433ce951ef776c5e2cffe995f574dabd2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Axelar's gateway to post-quantum operator signatures, through an upgrade its governance approves.
evidence_level: bytecode
checks:
- id: type
  call: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  fn: implementationType()(uint256)
  is: 2
  says: 'the token manager is of the lock/unlock type: it holds the token'
  for:
  - what
  - evidence-1
- id: token
  call: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  fn: tokenAddress()(address)
  is: '0x96a5399d07896f757bd4c6ef56461f58db951862'
  says: its token is DRAGONX
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x96a5399d07896f757bd4c6ef56461f58db951862'
  fn: symbol()(string)
  is: DRAGONX
  says: the token is DRAGONX
  for:
  - evidence-3
- id: balance
  call: '0x96a5399d07896f757bd4c6ef56461f58db951862'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  is: 22878329845397989587800102563
  says: the token manager holds about 22.88 billion DRAGONX
  for:
  - what
  - whose
  - evidence-3
- id: allowance
  call: '0x96a5399d07896f757bd4c6ef56461f58db951862'
  fn: allowance(address,address)(uint256)
  args:
  - '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  - '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the token manager lets the token service move all of its tokens
  for:
  - what
  - evidence-1
- id: service
  call: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  fn: interchainTokenService()(address)
  is: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  says: the token manager serves Axelar's Interchain Token Service
  for:
  - what
  - evidence-1
- id: its-impl
  storage: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001b13a9baf8d3116c56ccdf3aa9049ad532a9c03d'
  says: the token service runs implementation 0x1b13a9ba
  for:
  - evidence-1
- id: its-gate
  source: '0x1b13a9baf8d3116c56ccdf3aa9049ad532a9c03d'
  file: InterchainTokenService.sol
  line: 450
  has: if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, payloadHash)) revert NotApprovedByGateway();
  says: the token service acts on a message only if the gateway approved it
  for:
  - what
  - evidence-2
- id: handler
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: tokenHandler()(address)
  is: '0x383df8e8f96b3df53f9bdc607811c7e96239e7da'
  says: the token service gives tokens through TokenHandler 0x383df8e8
  for:
  - evidence-1
- id: give
  source: '0x383df8e8f96b3df53f9bdc607811c7e96239e7da'
  file: TokenHandler.sol
  line: 48
  has: _transferTokenFrom(tokenAddress, tokenManager, to, amount);
  says: for a lock/unlock manager, a received transfer moves the token from the manager to the recipient
  for:
  - what
  - evidence-1
  - justification
- id: its-gw
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: gateway()(address)
  is: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  says: the token service trusts Axelar's gateway 0x4f449524
  for:
  - what
  - evidence-2
- id: authmod
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  is: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  says: the gateway checks command batches with AxelarAuthWeighted 0x3d3c73e9
  for:
  - what
  - evidence-2
- id: validate
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: AxelarGateway.sol
  line: 519
  has: bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);
  says: the gateway approves a contract call only inside a batch the auth module validates
  for:
  - what
  - evidence-2
- id: recover
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: the auth module recovers each operator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: tm-impl
  source: "0xf7333a9d101f7644fc8e754eb26a029d01dee025"
  file: TokenManagerProxy.sol
  line: 71
  has: implementation_ = _tokenManagerImplementation(interchainTokenService, implementationType);
  says: the token manager's code is whatever the token service names for its type
  for:
  - notes
- id: its-owner
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: owner()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: the token service is owned by AxelarServiceGovernance
  for:
  - action
  - notes
- id: tm-of
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: tokenManagerAddress(bytes32)(address)
  args:
  - '0xd7bc13c82b8f54e4ab54ba40555300f5333be0d64c74e2093409f0600afa5bbc'
  is: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  says: the token service names this address as the token's manager
  for:
  - notes
- id: flow
  call: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  fn: flowLimit()(uint256)
  is: 0
  says: no flow limit is set
  for:
  - notes
- id: tm-code
  call: '0x7cea7e8433ce951ef776c5e2cffe995f574dabd2'
  fn: implementation()(address)
  is: '0x8832f0381707bb29756edecf42580800207f2a9e'
  says: the proxy runs the lock/unlock TokenManager 0x8832f038 the card links
  for:
  - evidence-1
  - notes
- id: its-paused
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: paused()(bool)
  is: false
  says: the token service is not paused, so it executes received transfers
  for:
  - what
  - notes
- id: op-set
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26599508
  to: 26599508
  has: '0x00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000e357000000000000000000000000000000000000000000000000000000000000001f'
  says: the operator set stored at block 26,599,508 has 31 members and a threshold of 58,199
  for:
  - justification
  - notes
- id: op-set-current
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26599509
  count: 0
  says: no other set was stored up to the finding's block, so those 31 operators sign the batches
  for:
  - justification
  - notes
- id: gw-governance
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: only AxelarServiceGovernance can upgrade the gateway to another auth module
  for:
  - justification
  - action
  - notes
- id: gov-by-operators
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: a governance proposal reaches Ethereum only as a call the gateway approved, in a batch the operators signed
  for:
  - justification
  - notes
- id: gov-operator
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 79
  - 82
  has: 'if (!operatorApprovals[proposalHash]) revert NotApproved();'
  says: the governance's own operator account runs only proposals approved that way
  for:
  - justification
  - notes
- id: twin
  source: '0xf7333a9d101f7644fc8e754eb26a029d01dee025'
  file: TokenManagerProxy.sol
  line: 17
  has: contract TokenManagerProxy is BaseProxy, ITokenManagerProxy {
  says: the same code is verified as TokenManagerProxy at 0xf7333a9d; the two differ only in the values set at deployment
  for:
  - name
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000007cea7e8433ce951ef776c5e2cffe995f574dabd2000000000000000000000000000000000000000000000000000000000000011d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a8000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x52c2421410b9d394d2cce19390cb56abff8361188bc09ce8992fc1c075b2f85e"
  says: "this contract's code, its 3 immutable words zeroed, hashes to this"
  for: [notes]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000f7333a9d101f7644fc8e754eb26a029d01dee025000000000000000000000000000000000000000000000000000000000000011d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a8000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x52c2421410b9d394d2cce19390cb56abff8361188bc09ce8992fc1c075b2f85e"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [notes]
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lock/unlock manager (tm-code) with unlimited allowance to ITS, which is unpaused and acts on gateway approvals the auth module checks with ECDSA"
  claims: "31b52e1c4c82899da1b168e69ef452b50f7199ba451631a19f63dc4b4b3913e2"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 26 checks re-ran ok at block 26,600,000: lock/unlock manager pays out through the token service on gateway approvals signed by ECDSA operators; the fix is a governance upgrade the 31 operators sign."
  claims: "5cfa6410f8c4e885bd43b39fdf9751c1a333643accf591bff19e25a65c7f0052"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the code matches the verified TokenManagerProxy twin once the 3 immutable words are zeroed."
  claims: "b60b3692506544afb5ab4e08a21fd46cf3214c79ed97a3c3e8ea2890d36d6d98"
related:
- axelarauthweighted-3d3c73e9-operator-quorum
---

## What happens

This Axelar token manager holds about 22.88 billion DRAGONX for transfers to other chains, paid out by Axelar's token service on messages the gateway approved. The gateway approves what Axelar operators sign with ECDSA, so a quantum attacker who derives enough operator keys can release them.

## Evidence

- The [token manager](https://etherscan.io/address/0x8832f0381707bb29756edecf42580800207f2a9e#code) is of the lock/unlock type and lets the [token service](https://etherscan.io/address/0x1b13a9baf8d3116c56ccdf3aa9049ad532a9c03d#code) move its tokens, which it does to a received transfer's recipient.
- The token service acts only on messages the [gateway](https://etherscan.io/address/0x16c22cbdd77350b1ac88adda344f691c12f41960#code) approved, in batches the [auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) checks by recovering operator ECDSA signatures.
- It holds about 22.88 billion [DRAGONX](https://etherscan.io/token/0x96a5399d07896f757bd4c6ef56461f58db951862?a=0x7cea7e8433ce951ef776c5e2cffe995f574dabd2).

## Reviewer notes

### Mechanism

InterchainTokenService.execute requires gateway.validateContractCall to consume an approval; the gateway records approvals only from approveContractCall commands inside a batch whose proof AxelarAuthWeighted validates by recovering operator signatures with ECDSA until their weight reaches the threshold. For a transfer payload, the token service delegatecalls TokenHandler.giveToken, which for a lock/unlock manager (implementationType 2) calls transferFrom from the manager to the recipient, using the unlimited allowance the manager gave the service at setup. No flow limit is set (flowLimit() is 0). The token manager's code comes from the token service, which AxelarServiceGovernance 0x7acbae6c upgrades; the gateway is upgraded by the same governance (see the auth module's card).

### Checks

- eth_getCode at block 26,600,000: 1,065 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- no EIP-1967 slot: TokenManagerProxy takes its implementation from the token service for its type; implementation() is the lock/unlock TokenManager 0x8832f038 (check tm-code).
- InterchainTokenService.execute is whenNotPaused; paused() is false at the block (check its-paused).
- owner() and admin() at block 26,600,000: no answer
- Etherscan shows source for 0x7cea7e8433ce951ef776c5e2cffe995f574dabd2 only as a Similar Match of 0xf7333a9d101f7644fc8e754eb26a029d01dee025 (TokenManagerProxy), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found through the token service's InterchainTransferReceived logs in ten 1,000-block windows between blocks 25,789,001 and 26,600,000; tokenManagerAddress(tokenId) names this address.
- The verifier itself is carded (axelarauthweighted-3d3c73e9); this entry covers a contract holding money behind it, as the gateway's entry does.
- Rated HIGH: the only fix is an upgrade by Axelar's governance, whose proposals arrive in batches the forgeable operators sign. The set has 31 operators and at least 20 must sign, more than ten independent parties (the owner's census ruling, #5330, 2026-12-26).
- Verified at the twin 0xf7333a9d, not here: the 1,065 bytes differ only in immutable values.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards and names noted in Checks.
- 2026-12-26: MEDIUM to HIGH (step 2): the operators whose keys are forgeable are the only ones who can pass the fix, and they are 31.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
