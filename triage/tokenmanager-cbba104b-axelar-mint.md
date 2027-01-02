---
id: tokenmanager-cbba104b-axelar-mint
format: 2
title: "Forged Axelar approvals mint NYA without backing"
status: candidate
severity: MEDIUM
justification: "Forged operator keys mint NYA at will; a setting switches the gateway, but none resists a quantum computer."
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
  for: [justification, action]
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
reviews: []
related: []
---

## What happens

This token manager mints NYA when a call from its twin on BNB Chain or another chain arrives through Axelar. Axelar's gateway approves the call once operators whose weight meets the threshold sign it with ECDSA keys. A quantum attacker who derives enough of those keys mints NYA at will.

## Evidence

- [Its code](https://etherscan.io/address/0x448bf2d777038419b31c85b36340959eb5346546#code) mints what a transfer states, once the gateway has approved the call.
- [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#readContract) approves calls that [its auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) checks: operator signatures recovered with ECDSA.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/ceb087a38c774ac8cca538fb58b29774799d1e5c/axelar-minters/run-1.txt), test operator keys mint 1,974,004,270,722 NYA, the whole supply here again; one signature short, the batch is refused.

## Reviewer notes

### Mechanism

Axelar's gateway 0x4f449524 runs a command batch once its auth module 0x3d3c73e9 accepts the proof: the signers must be an operator set of the last 16 epochs (AxelarAuthWeighted.sol line 40), each recovered with ECDSA (line 105), with weight up to the threshold. An approveContractCall command lets the token manager's execute pass validateContractCall (TokenManager.sol line 166); it checks the trusted sender for the chain, decodes the transfer and mints (line 380). No flow limit is set, and the manager is not paused. The gateway itself is carded (axelargatewayproxymultisig-4f449524-operator-quorum).

Who can change it: the plain key 0xb6bf7e8e (114 transactions) holds OPERATOR, which sets the gateway, and UPGRADER_ROLE; the default admin is a Safe 0x7fb1729b (2 signatures).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x448bf2d777038419b31c85b36340959eb5346546
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x448bf2d777038419b31c85b36340959eb5346546 can upgrade: _authorizeUpgrade in TokenManager does not always revert
- Sourcify for 0xcbba104b6cb4960a70e5dfc48e76c536a1f19609: verified, name ERC1967Proxy
- Sourcify for 0x448bf2d777038419b31c85b36340959eb5346546: verified, name TokenManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run records a set of three test keys under the current epoch in the auth module's epochForHash mapping (slot 2), standing in for an attacker who derived the operators' keys, signs an approveContractCall batch, runs it on the gateway, then calls execute. One signature short, the gateway refuses the batch.
- Not run: the other trusted chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
