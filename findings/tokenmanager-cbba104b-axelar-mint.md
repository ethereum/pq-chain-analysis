---
id: tokenmanager-cbba104b-axelar-mint
format: 2
title: "Forged Axelar approvals mint NYA without backing"
status: confirmed
severity: MEDIUM
justification: "19 forged operator keys, or its operator's one key, mint NYA; a setting switches the gateway, to none PQ-safe."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  name: "TokenManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcbba104b6cb4960a70e5dfc48e76c536a1f19609#code
  proxy_of: "0x448bf2d777038419b31c85b36340959eb5346546"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch to a verifier that checks post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x448bf2d777038419b31c85b36340959eb5346546"
  file: "contracts/TokenManager.sol"
  line: 380
  has: "tokenAddress.safeCall(abi.encodeWithSelector(IERC20MintableBurnable.mint.selector, to, amount));"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "gateway-rule"
  source: "0x448bf2d777038419b31c85b36340959eb5346546"
  file: "contracts/TokenManager.sol"
  line: 166
  has: "if (!gateway.validateContractCall(commandId, sourceChain, sourceAddress, keccak256(payload))) revert NotApprovedByGateway();"
  says: "a call counts once Axelar's gateway has approved it"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "tokenAddress()(address)"
  is: "0x38f9bf9dce51833ec7f03c9dc218197999999999"
  says: "the token it mints, NYA"
  for: [what]
- id: "gateway"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "gateway()(address)"
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: "Axelar's Ethereum gateway"
  for: [what, evidence-2]
- id: "auth"
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: "authModule()(address)"
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: "the gateway's auth module, which checks the operators' signatures"
  for: [what, evidence-2]
- id: "operators-ecdsa"
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: "contracts/auth/AxelarAuthWeighted.sol"
  line: 105
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: "each operator signature is recovered with ECDSA"
  for: [what, evidence-2]
- id: "operators-set"
  source: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  file: "contracts/auth/AxelarAuthWeighted.sol"
  line: 40
  has: "if (operatorsEpoch == 0 || epoch - operatorsEpoch >= OLD_KEY_RETENTION) revert InvalidOperators();"
  says: "the signers must be an operator set of the last 16 epochs"
  for: [notes]
- id: "epoch"
  call: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  fn: "currentEpoch()(uint256)"
  is: 63
  says: "the current operator epoch"
  for: [notes]
- id: "trusted"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["binance"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "its twin on BNB Chain is a trusted sender"
  for: [what, notes]
- id: "trusted-base"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["base"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and on Base"
  for: [notes]
- id: "trusted-polygon"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["Polygon"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and on Polygon"
  for: [notes]
- id: "trusted-optimism"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["optimism"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and on Optimism"
  for: [notes]
- id: "trusted-arbitrum"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["arbitrum"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and on Arbitrum"
  for: [notes]
- id: "trusted-avalanche"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["Avalanche"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and on Avalanche"
  for: [notes]
- id: "trusted-init-only"
  source: "0x448bf2d777038419b31c85b36340959eb5346546"
  file: "contracts/TokenManager.sol"
  line: 86
  has: "_setTrustedAddress(trustedChainNames[i], trustedAddresses[i]);"
  says: "trusted senders are set only at initialization; no function changes them later"
  for: [notes]
- id: "one-gateway"
  source: "0x448bf2d777038419b31c85b36340959eb5346546"
  file: "contracts/TokenManager.sol"
  line: 36
  has: "IAxelarGateway public gateway;"
  says: "one gateway serves every trusted chain, so every route has the same verifiers"
  for: [what, notes]
- id: "epoch-47"
  call: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  fn: "currentEpoch()(uint256)"
  at: 26628221
  is: 47
  says: "epoch 48, the oldest set still accepted at epoch 63, begins at block 26,628,222"
  for: [notes]
- id: "op-set-current"
  logs: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  topic: "0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac"
  from: 26735573
  to: 26735573
  has: "000000000000000000000000000000000000000000000000000000000000df42000000000000000000000000000000000000000000000000000000000000001f"
  says: "the set of epoch 63 has 31 operators and a threshold of 57,154"
  for: [what, justification, notes]
- id: "epoch-62"
  call: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  fn: "currentEpoch()(uint256)"
  at: 26735572
  is: 62
  says: "the set stored at block 26,735,573 is epoch 63's, still the current one at the finding's block"
  for: [notes]
- id: "op-sets"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/40a1e9930ffb6ca9238d4cd2c154754dc1bd6e23/axelar-operator-sets/README.md"
  says: "the 16 accepted sets: the current one needs 19 signatures, and none needs fewer"
  for: [what, justification, notes]
- id: "minter-role"
  call: "0x38f9bf9dce51833ec7f03c9dc218197999999999"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"]
  is: true
  says: "the manager may mint NYA"
  for: [what, notes]
- id: "token-not-paused"
  call: "0x38f9bf9dce51833ec7f03c9dc218197999999999"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused"
  for: [notes]
- id: "no-pause-fn"
  selector: "0x448bf2d777038419b31c85b36340959eb5346546"
  fn: "pause()"
  absent: true
  says: "the manager has no function that pauses it"
  for: [notes]
- id: "flow-limiter-key"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x7e165d94231a8b95ae4bda754ec509a224b2ee9430b14d1231dc3eb080b27175", "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"]
  is: true
  says: "the same key holds FLOW_LIMITER, which sets the flow limit"
  for: [notes]
- id: "admin-safe-role"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7fb1729bd99bade2dfccee72676fd1b7a122f187"]
  is: true
  says: "the Safe holds the default admin role, which grants the others"
  for: [notes]
- id: "key-not-admin"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"]
  is: false
  says: "the plain key no longer holds the default admin role"
  for: [notes]
- id: "trusted-self"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "trustedAddress(string)(string)"
  args: ["Ethereum"]
  is: "0xcbBA104B6CB4960a70E5dfc48E76C536A1f19609"
  says: "and the Ethereum entry names itself"
  for: [notes]
- id: "set-gateway-line"
  source: "0x448bf2d777038419b31c85b36340959eb5346546"
  file: "contracts/TokenManager.sol"
  lines: [131, 132]
  has: "gateway = IAxelarGateway(gateway_);"
  says: "setGateway takes any address, with no check on it"
  for: [what, justification, notes]
- id: "operator-key-sent"
  nonce: "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"
  min: 114
  says: "the operator key has sent 114 transactions"
  for: [notes]
- id: "admin-safe-owners"
  call: "0x7fb1729bd99bade2dfccee72676fd1b7a122f187"
  fn: "getOwners()(address[])"
  is: ["0x08855a1a9d18c2e1a03c17a41894ea82d1e861f9", "0xcc2448b46e2983513f4218f1ca524fd95e07a7cd", "0xeea51134105f58ec105bf09db9d5c7d73442ef24"]
  says: "the Safe has three owners"
  for: [notes]
- id: "no-flow-limit"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "flowLimit()(uint256)"
  is: 0
  says: "no flow limit is set"
  for: [what, notes]
- id: "not-paused"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "paused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "operator-key"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c", "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"]
  is: true
  says: "this key holds OPERATOR, which sets the gateway"
  for: [justification, action, notes]
- id: "operator-key-code"
  code: "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"
  is: "empty"
  says: "it is a plain key"
  for: [notes]
- id: "upgrader-key"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"]
  is: true
  says: "and UPGRADER_ROLE"
  for: [notes]
- id: "admin-safe"
  call: "0x7fb1729bd99bade2dfccee72676fd1b7a122f187"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the default admin is a Safe that needs 2 signatures"
  for: [notes]
- id: "switch"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  data: "0x90646b4a0000000000000000000000004f4495243837681061c4743b74b3eedf548d56a5"
  from: "0xb6bf7e8ed8bb62d47ff5f256bfd08955e43092d7"
  is: "0x"
  says: "the operator can set another gateway"
  for: [what, justification, action]
- id: "switch-other"
  call: "0xcbba104b6cb4960a70e5dfc48e76c536a1f19609"
  data: "0x90646b4a0000000000000000000000004f4495243837681061c4743b74b3eedf548d56a5"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x38f9bf9dce51833ec7f03c9dc218197999999999"
  fn: "totalSupply()(uint256)"
  is: 1974004270722169373200934822447
  says: "the supply here is 1,974,004,270,722 NYA"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ceb087a38c774ac8cca538fb58b29774799d1e5c/axelar-minters/run-1.txt"
  says: "the run on a fork: minted with test operator keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ceb087a38c774ac8cca538fb58b29774799d1e5c/axelar-minters/AxelarMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4e9-bd8b-758e-bc79-b3928651401d, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gateway-rule and mint (TokenManager.sol 166, 380) gate the mint on Axelar's ECDSA operators; op-set-current and op-sets give 19 keys; switch passes only from the plain operator key"
  claims: "a71aeb5358433c0a8b6ba6058854d8efbd90147f1ca134a4d3de7fa6b9febf3c"
related: []
---

## What happens

This token manager mints NYA when Axelar's gateway approves a transfer from its twin on another chain. The gateway takes ECDSA signatures from Axelar's operators. A quantum attacker mints NYA at will with 19 forged operator keys, or one forged key of its operator, which can switch the gateway first.

## Evidence

- [Its code](https://etherscan.io/address/0x448bf2d777038419b31c85b36340959eb5346546#code) mints what a transfer states, once the gateway has approved the call.
- [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#readContract) approves calls that [its auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) checks: operator signatures recovered with ECDSA.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/ceb087a38c774ac8cca538fb58b29774799d1e5c/axelar-minters/run-1.txt), test operator keys mint 1,974,004,270,722 NYA, the whole supply here again; one signature short, the batch is refused.

## Reviewer notes

### Mechanism

Guards on execute (line 160), in order: the sender is the twin trusted for its chain, set only at initialization (line 86): BNB Chain, Base, Polygon, Optimism, Arbitrum, Avalanche, Ethereum; not paused (no pause function exists); the gateway 0x4f449524 approved the call (line 166); flow limit 0, off; the manager holds NYA's MINTER_ROLE and NYA is not paused. Then it mints (line 380).

Verifiers: every route uses the one gateway, whose auth module 0x3d3c73e9 accepts any operator set of the last 16 epochs (line 40), each signature recovered with ECDSA (line 105): epochs 48 to 63. The current set has 31 operators, threshold 57,154, reached by its 19 heaviest; no older set needs fewer (48 to 54 need 20). The weakest set needs 19 forged keys, on any route.

Who can switch them: the plain key 0xb6bf7e8e (114 transactions) holds OPERATOR (setGateway), UPGRADER_ROLE and FLOW_LIMITER; forged, it sets a gateway that approves anything: one key, the fewest. The Safe 0x7fb1729b (2 of 3) holds the default admin role, which grants roles. The gateway is carded (axelargatewayproxymultisig-4f449524-operator-quorum); its governance is Axelar's.

Rating: the operator switches the gateway by one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x448bf2d777038419b31c85b36340959eb5346546
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x448bf2d777038419b31c85b36340959eb5346546 can upgrade: _authorizeUpgrade in TokenManager does not always revert
- Sourcify for 0xcbba104b6cb4960a70e5dfc48e76c536a1f19609: verified, name ERC1967Proxy
- Sourcify for 0x448bf2d777038419b31c85b36340959eb5346546: verified, name TokenManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager holds; what minted NYA would sell for was not measured.
- The run records three test keys under the current epoch (epochForHash, slot 2) for an attacker who derived the operators' keys, signs an approveContractCall batch, runs it, then calls execute. One signature short, the batch is refused.
- Roles read with hasRole at the block for the key and the Safe; other holders not enumerated.
- `whose` empty at $0. `project` empty: NYA's source names no team.
- Not run: the other trusted chains; they pass the same gateway check.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed MEDIUM by skylenet for #7471. Front corrected under the census's ruling of 01-02 on #7194 (8299406575): it now gives the fewest forged keys, 19 operator keys on any route or the operator's one key, which can switch the gateway first.
