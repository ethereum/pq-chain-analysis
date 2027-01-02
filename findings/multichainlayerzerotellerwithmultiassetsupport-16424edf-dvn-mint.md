---
id: multichainlayerzerotellerwithmultiassetsupport-16424edf-dvn-mint
format: 2
title: "Forged bridge messages mint shares of a Plume vault with nothing paid in"
status: confirmed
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
- id: "mint-any"
  call: "0x16424edf021697e34b800e1d98857536b0f2287b"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000766e00000000000000000000000016424edf021697e34b800e1d98857536b0f2287b00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c737900100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000c9f2c9cd04674edea4000000000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message may state any amount: one of 10^24 pUSD is accepted"
  for: [what, justification, notes]
- id: "redeem-vault"
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  fn: "share()(address)"
  is: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  says: "the contract that redeems pUSD"
  for: [what, notes]
- id: "redeem-asset"
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  fn: "asset()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "it pays USDC"
  for: [what, notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"]
  is: 214674291904
  says: "the vault held 214,674 USDC"
  for: [what, notes]
- id: "redeem-run"
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  data: "0x77a8431700000000000000000000000000000000000000000000000000000031fb95bcc00000000000000000000000009999999999999999999999999999999999999999000000000000000000000000b65b65cff0ca1f3cc12fe58a13110e43dfa999f1"
  from: "0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1"
  override:
    "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f":
      stateDiff:
        "0xc4af651da6389b7497d4fcad38f89bc21df73c81a8a756274f825ebd35b1877e": "0x00000000000000000000000000000000000000000000000000000031fb95bcc0"
        "0x31b3979e6001071b8efd4783158fa9d5a6d467c120066833a1a88dfa5e0ae9ec": "0x00000000000000000000000000000000000000000000000000000031fb95bcc0"
  is: "0x00000000000000000000000000000000000000000000000000000031fb95bcc00000000000000000000000000000000000000000000000000000000000000000"
  says: "called by Plume's compliance contract, it pays a stranger all 214,674 USDC for as many pUSD"
  for: [what, notes]
- id: "redeem-over"
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  data: "0x77a8431700000000000000000000000000000000000000000000000000000031fb95bcc10000000000000000000000009999999999999999999999999999999999999999000000000000000000000000b65b65cff0ca1f3cc12fe58a13110e43dfa999f1"
  from: "0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1"
  override:
    "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f":
      stateDiff:
        "0xc4af651da6389b7497d4fcad38f89bc21df73c81a8a756274f825ebd35b1877e": "0x00000000000000000000000000000000000000000000000000000031fb95bcc1"
        "0x31b3979e6001071b8efd4783158fa9d5a6d467c120066833a1a88dfa5e0ae9ec": "0x00000000000000000000000000000000000000000000000000000031fb95bcc1"
  reverts: true
  says: "one unit more is refused: the vault has no more USDC"
  for: [notes]
- id: "redeem-stranger"
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  data: "0x77a8431700000000000000000000000000000000000000000000000000000031fb95bcc000000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f":
      stateDiff:
        "0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x00000000000000000000000000000000000000000000000000000031fb95bcc0"
        "0xe5b53ca3c2edd00b5fdab07e82a9c1181de6f07083af2bead26240690a251480": "0x00000000000000000000000000000000000000000000000000000031fb95bcc0"
  reverts: true
  says: "called by a stranger directly, it refuses"
  for: [notes]
- id: "compliance-rule"
  source: "0x4b8f7740acb3979b3f178fcb677d8ff5df082875"
  file: "contracts/compliance/ComplianceProxy.sol"
  line: 311
  has: "_checkCompliance(msg.sender, abi.encodeWithSignature(\"instantRedeem()\"), _complianceData);"
  says: "the compliance contract redeems for a caller whose proof its check accepts"
  for: [what, notes]
- id: "compliance-code"
  storage: "0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004b8f7740acb3979b3f178fcb677d8ff5df082875"
  says: "the code the compliance contract runs"
  for: [notes]
- id: "compliance-open"
  call: "0x93786916e1ee5913a45662a5986559f5785a5ba4"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1", "0x29098e74"]
  is: true
  says: "any account may ask the compliance contract to redeem at once, with a proof"
  for: [what, notes]
- id: "delegate-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0f97c1a694d1c476e2b061293037118b04113f88/minter-homes-3/README.md"
  says: "who redeems pUSD, here and on Plume, and what was not tested"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds at the block: one verifier of two keys, any amount minted, and the redemption pays the vault's 214,674 USDC only through the compliance contract"
  claims: "b7e306a90a0931972f01310eaf742f900cb845f7dff3ccb1739ef98aee959b1c"
related: []
---

## What happens

This contract mints shares of the Plume USD vault (pUSD), with nothing paid in, when a message from Plume's first chain says so. One verifier signs it with two ECDSA keys. A quantum attacker who recovers both mints at will. Holders who pass Plume's compliance check get USDC for pUSD here.

## Evidence

- [Its code](https://etherscan.io/address/0x16424edf021697e34b800e1d98857536b0f2287b#code) has the vault mint shares for whatever amount a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume's first chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 15,195 pUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then refuses a paused teller (CrossChainTellerBase.sol line 128) and a chain that is switched off (line 67 of MultiChainLayerZeroTellerWithMultiAssetSupport.sol), and has the vault mint shares with vault.enter, which takes no asset (line 73). Neither guard is closed at the block.

Peers are set for two chains, Plume's first (eid 30318) and its current one (30370); the run uses the first, whose route needs one verifier. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

- Where forged pUSD can go: the contract 0xf6aada00 burns pUSD and has the vault pay USDC one for one (redeem-run). The vault held 214,674 USDC (redeem-pot). It serves only Plume's compliance contract (redeem-stranger), which takes any account whose proof its check accepts (compliance-rule). Who gets such a proof was not tested. On Plume the vault held 99,066 USDC on 2 January 2027 (home).
- A shorter way in: none found. The Safe that can name other verifiers needs three ECDSA keys, the verifier two.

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
- 2027-01-02: who redeems pUSD, the vault's USDC, the Safe's owners and the any-amount run added; confirmed for #7399.
