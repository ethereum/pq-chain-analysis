---
id: multichainlayerzerotellerwithmultiassetsupport-16424edf-dvn-mint
format: 2
title: "Forged bridge messages mint shares of a Plume vault with nothing paid in"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x16424edf021697e34b800e1d98857536b0f2287b"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project: plume
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16424edf021697e34b800e1d98857536b0f2287b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x16424edf021697e34b800e1d98857536b0f2287b"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  fn: "vault()(address)"
  is: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  says: "the vault whose shares it mints"
  for: [what]
- id: "project"
  call: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  fn: "name()(string)"
  is: "Plume USD"
  says: "the vault whose shares it mints is named Plume USD on chain"
  for: [project, what]
- id: "allow-rule"
  source: "0x16424edf021697e34b800e1d98857536b0f2287b"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 67
  has: "if (!selectorToChains[_origin.srcEid].allowMessagesFrom) {"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "route-open"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [true, true, "0x16424edf021697e34b800e1d98857536b0f2287b", 100000, 0]
  says: "messages from Plume's first chain are let in"
  for: [what, notes]
- id: "pause-rule"
  source: "0x16424edf021697e34b800e1d98857536b0f2287b"
  file: "src/base/Roles/CrossChain/CrossChainTellerBase.sol"
  line: 128
  has: "if (isPaused) revert TellerWithMultiAssetSupport__Paused();"
  says: "a paused teller refuses every message"
  for: [notes]
- id: "not-paused"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [what, notes]
- id: "symbol"
  call: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  fn: "symbol()(string)"
  is: "pUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  fn: "totalSupply()(uint256)"
  is: 15195573933
  says: "the supply here is 15,195 pUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  fn: "peers(uint32)(bytes32)"
  args: [30318]
  is: "0x00000000000000000000000016424edf021697e34b800e1d98857536b0f2287b"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x16424edf021697e34b800e1d98857536b0f2287b", 30318]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000016424edf021697e34b800e1d98857536b0f2287b000000000000000000000000000000000000000000000000000000000000766e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume's first chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x16424edf021697e34b800e1d98857536b0f2287b"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000016424edf021697e34b800e1d98857536b0f2287b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000766e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000016424edf021697e34b800e1d98857536b0f2287b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000766e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero teller of the Plume USD vault. It mints vault shares (pUSD), with nothing paid in, when a message from Plume's first chain says so. The message counts once one verifier has signed it with two ECDSA keys. A quantum attacker who recovers both mints shares at will.

## Evidence

- [Its code](https://etherscan.io/address/0x16424edf021697e34b800e1d98857536b0f2287b#code) has the vault mint shares for whatever amount a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume's first chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 15,195 pUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then refuses a paused teller (CrossChainTellerBase.sol line 128) and a chain that is switched off (line 67 of MultiChainLayerZeroTellerWithMultiAssetSupport.sol), and has the vault mint shares with vault.enter, which takes no asset (line 73). Neither guard is closed at the block.

Peers are set for two chains, Plume's first (eid 30318) and its current one (30370); the run uses the first, whose route needs one verifier. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify for 0x16424edf021697e34b800e1d98857536b0f2287b: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
