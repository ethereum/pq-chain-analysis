---
id: aznd-52c66b5e-dvn-mint
format: 2
title: "Forged bridge messages mint AZND without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  name: "AZND"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0#code
  proxy_of: "0x2e49c14a73210356de9f23a46a98de777b8a0db6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8b5f269f68d42490dee19fc4ab275cdd80940068"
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
  source: "0x2e49c14a73210356de9f23a46a98de777b8a0db6"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  fn: "symbol()(string)"
  is: "AZND"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  fn: "totalSupply()(uint256)"
  is: 15911609410255000000000000
  says: "the supply here is 15,911,609 AZND"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  fn: "peers(uint32)(bytes32)"
  args: [30390]
  is: "0x0000000000000000000000007b2cba10e42e33c0a91b3216f0529eacc88392a2"
  says: "a sender is set for Monad, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0", 30390]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Monad counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000052c66b5e7f8fde20843de900c5c8b4b0f23708a000000000000000000000000000000000000000000000000000000000000076b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  says: "a message from Monad counts with three required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"]
  is: "0xeae74c8397b033105152a7622cd9a0950e97310f"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000052c66b5e7f8fde20843de900c5c8b4b0f23708a0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  from: "0xeae74c8397b033105152a7622cd9a0950e97310f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000052c66b5e7f8fde20843de900c5c8b4b0f23708a0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xeae74c8397b033105152a7622cd9a0950e97310f"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xeae74c8397b033105152a7622cd9a0950e97310f"
  min: 692
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  fn: "owner()(address)"
  is: "0x8b5f269f68d42490dee19fc4ab275cdd80940068"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/MintersBelow22.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: that key names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/README.md"
  says: "the contract on Monad pays out all it locks on a genuine message from here"
  for: [what, notes]
- id: "upgrade"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  data: "0x4f1ef2860000000000000000000000002e49c14a73210356de9f23a46a98de777b8a0db600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b5f269f68d42490dee19fc4ab275cdd80940068"
  is: "0x"
  says: "the owner, a plain key, can replace the code"
  for: [notes]
- id: "upgrade-other"
  call: "0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0"
  data: "0x4f1ef2860000000000000000000000002e49c14a73210356de9f23a46a98de777b8a0db600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One route (Monad): three required verifiers and one of two optional, six keys at the fewest; the plain-key delegate switches them, run on a fork. The owner key can upgrade. Monad's side pays all 15.9M it locks."
  claims: "32d7286edf4f8fddb2283cc771f6be2e050f44be78734510f20d8df34b354a63"
related: []
---

## What happens

This LayerZero bridge mints AZND when a message from Monad says so. Six forged verifier keys are enough, or one forged key of the account that can switch the verifiers first. Sent home to Monad, forged AZND releases the 15.9 million AZND locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x2e49c14a73210356de9f23a46a98de777b8a0db6#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xeae74c8397b033105152a7622cd9a0950e97310f) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Monad through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), that key names another verifier, which mints 10,000 AZND. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Routes and the fewest keys each needs: Monad: four verifiers, six keys. Who can change it: 0xeae74c83, a plain account that has sent 692 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 855 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x2e49c14a73210356de9f23a46a98de777b8a0db6
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0x8b5f269f68d42490dee19fc4ab275cdd80940068
- the verified source of 0x2e49c14a73210356de9f23a46a98de777b8a0db6 can upgrade: _authorizeUpgrade in ContractBaseUpgradeable does not always revert
- Sourcify for 0x52c66b5e7f8fde20843de900c5c8b4b0f23708a0: verified, name ERC1967Proxy
- Sourcify for 0x2e49c14a73210356de9f23a46a98de777b8a0db6: verified, name AZND
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Monad (run) and the switch (run-switch). Not run: a pause by the team.
- Where forged AZND can go: its home contract on Monad locks 15,911,609 AZND and pays them to whoever sends AZND home. That message is genuine, so no further key is needed (home). Sending the whole supply passed.
- A third way in: the owner 0x8b5f269f, a plain key, can replace the code (upgrade), because the access manager 0xe683fcd4 lists it as administrator. Others with that role were not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
