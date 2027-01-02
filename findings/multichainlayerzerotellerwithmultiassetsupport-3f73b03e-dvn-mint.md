---
id: multichainlayerzerotellerwithmultiassetsupport-3f73b03e-dvn-mint
format: 2
title: "Forged bridge messages mint Nest Mineral vault shares with nothing paid in"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa#code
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
action: "Require a post-quantum verifier once one exists, and move the right to change verifiers to a post-quantum account."
evidence_level: executed
checks:
- id: "mint"
  source: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  fn: "vault()(address)"
  is: "0x9d08946ca5856f882a56c29042fbedc5142663b9"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0x9d08946ca5856f882a56c29042fbedc5142663b9"
  fn: "name()(string)"
  is: "Nest Mineral Vault"
  says: "the vault's name on chain"
  for: [what]
- id: "route-open"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30370]
  is: [true, true, "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa", 100000, 0]
  says: "messages from Plume are let in"
  for: [what, notes]
- id: "not-paused"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [what, notes]
- id: "vault-lets-mint"
  call: "0xe07725238dd8cdbc0ae30b35cab822acb48b613f"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa", "0x9d08946ca5856f882a56c29042fbedc5142663b9", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "symbol"
  call: "0x9d08946ca5856f882a56c29042fbedc5142663b9"
  fn: "symbol()(string)"
  is: "nMNRL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x9d08946ca5856f882a56c29042fbedc5142663b9"
  fn: "totalSupply()(uint256)"
  is: 1000000
  says: "the supply here is 1 nMNRL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x0000000000000000000000003f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003f73b03ecb7f89501808e2f3ded8232b02c3cdaa00000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Plume counts with one required verifier, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"]
  is: "0xc28e1cdfb582953fef53f76c64426c2ac79c716e"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f73b03ecb7f89501808e2f3ded8232b02c3cdaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xc28e1cdfb582953fef53f76c64426c2ac79c716e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f73b03ecb7f89501808e2f3ded8232b02c3cdaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xc28e1cdfb582953fef53f76c64426c2ac79c716e"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, action, notes]
- id: "delegate-sent"
  nonce: "0xc28e1cdfb582953fef53f76c64426c2ac79c716e"
  min: 5299
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/714977d556228919174ccf640673e99ed84756a1/message-minters-below-15/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/714977d556228919174ccf640673e99ed84756a1/message-minters-below-15/MintersBelow12.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-one-key"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/run.txt"
  says: "the run on a fork: that key names itself as the only verifier and mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-one-key-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/PlumeTellers.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "bridge-open"
  call: "0xe07725238dd8cdbc0ae30b35cab822acb48b613f"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa", "0xa69559d1"]
  is: true
  says: "anyone may send shares to the other chain"
  for: [notes]
- id: "plume"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/plume.txt"
  says: "what the vault held on Plume"
  for: [notes]
- id: "delegate-replace"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  data: "0xca5eb5e1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "the owner, a Safe, can give that right to another account"
  for: [action, notes]
- id: "delegate-replace-other"
  call: "0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa"
  data: "0xca5eb5e1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "a stranger cannot"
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
  note: "tools/verify_card.py, another model, from --prepare: The route from Plume is open and the vault lets the teller mint; the mint line takes no payment. The plain key may set the verifiers (switch), and the recorded fork run mints with that key alone."
  claims: "c2d0de129aebf35d1e4a03cc63c0a0d232d3345801d52f51064c16c94bbc9f82"
related: []
---

## What happens

This LayerZero teller mints shares of the Nest Mineral vault (nMNRL), with nothing paid in, when a message from Plume says so. Three forged keys of its two verifiers are enough, or one forged key of the account that can switch the verifiers first. Either way a quantum attacker mints at will.

## Evidence

- [Its code](https://etherscan.io/address/0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa#code) has the vault mint shares for whatever a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume through once two verifiers have signed it; [one plain key](https://etherscan.io/address/0xc28e1cdfb582953fef53f76c64426c2ac79c716e) may replace them.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/run.txt), that key names itself as the only verifier and mints 1 nMNRL, the whole supply here again. Forging the two verifiers [does the same](https://github.com/ethereum/pq-chain-analysis/blob/714977d556228919174ccf640673e99ed84756a1/message-minters-below-15/run-1.txt).

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then refuses a paused teller and a chain that is switched off, and has the vault mint shares with vault.enter, which takes no asset (MultiChainLayerZeroTellerWithMultiAssetSupport.sol line 73). It is not paused, the route from Plume is on, and the vault lets it mint.

A sender is set for one chain, Plume. Who can change it: 0xc28e1cdf, a plain account that has sent 5,299 transactions, sets the verifiers. The owner, the Safe 0xa08a0dc4, can name another account for that.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,127 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Etherscan for 0x3f73b03ecb7f89501808e2f3ded8232b02c3cdaa: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team. No other chain is switched on.
- Where forged nMNRL can go: anyone may send it to Plume (bridge-open), where the vault holds the money, 3.67 pUSD and 2 USDC on 2 January 2027 (plume). Who pays out there was not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who ran the shorter way in: one plain key names itself as the verifier (#7435).
- 2027-01-02: the front names both ways in, by the census's rule (#7435).
