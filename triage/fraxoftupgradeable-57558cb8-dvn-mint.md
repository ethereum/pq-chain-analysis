---
id: fraxoftupgradeable-57558cb8-dvn-mint
format: 2
title: "Forged bridge messages mint mFRAX without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"
  name: "FraxOFTUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57558cb8d6005de0bae8a2789d5efaae52dba5a8#code
  proxy_of: "0x7130176a1f87e29d2c4543f3bd3edc245ea6b70d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8d8290d49e88d16d81c6adf6c8774ed88762274a"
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
  source: "0x7130176a1f87e29d2c4543f3bd3edc245ea6b70d"
  file: "node_modules/@fraxfinance/layerzero-v2-upgradeable/oapp/contracts/oft/OFTUpgradeable.sol"
  line: 105
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"
  fn: "symbol()(string)"
  is: "mFRAX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"
  fn: "totalSupply()(uint256)"
  is: 43439470000000000000
  says: "the supply here is 43.44 mFRAX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000057558cb8d6005de0bae8a2789d5efaae52dba5a8"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x57558cb8d6005de0bae8a2789d5efaae52dba5a8", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000057558cb8d6005de0bae8a2789d5efaae52dba5a80000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38654142"
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"]
  is: "0x45dce8e4f2dc005a5f28206a46cb034697eeda8e"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000057558cb8d6005de0bae8a2789d5efaae52dba5a8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45dce8e4f2dc005a5f28206a46cb034697eeda8e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000057558cb8d6005de0bae8a2789d5efaae52dba5a8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x45dce8e4f2dc005a5f28206a46cb034697eeda8e"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x45dce8e4f2dc005a5f28206a46cb034697eeda8e"
  min: 241
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x57558cb8d6005de0bae8a2789d5efaae52dba5a8"
  fn: "owner()(address)"
  is: "0x45dce8e4f2dc005a5f28206a46cb034697eeda8e"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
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

This contract is the LayerZero bridge of mFRAX: it mints mFRAX when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints mFRAX at will.

## Evidence

- [Its code](https://etherscan.io/address/0x7130176a1f87e29d2c4543f3bd3edc245ea6b70d#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 43.44 mFRAX, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 105.

Peers are set for 30 chains; the run uses BNB Chain. Who can change it: 0x45dce8e4, a plain account that has sent 241 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 1,945 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x7130176a1f87e29d2c4543f3bd3edc245ea6b70d
- EIP-1967 admin slot at block 26,740,000: 0x8d8290d49e88d16d81c6adf6c8774ed88762274a
- Sourcify for 0x57558cb8d6005de0bae8a2789d5efaae52dba5a8: verified, name TransparentUpgradeableProxy
- Etherscan for 0x7130176a1f87e29d2c4543f3bd3edc245ea6b70d: verified, name FraxOFTUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
