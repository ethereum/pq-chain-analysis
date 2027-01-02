---
id: multichainlayerzerotellerwithmultiassetsupport-e498f5c6-dvn-mint
format: 2
title: "Forged bridge messages mint Nest Institutional Elixir vault shares for nothing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
  source: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "vault()(address)"
  is: "0xd3bfd6e6187444170a1674c494e55171587b5641"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0xd3bfd6e6187444170a1674c494e55171587b5641"
  fn: "name()(string)"
  is: "Nest Institutional Elixir Vault"
  says: "the vault's name on chain"
  for: [what]
- id: "route-open"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30370]
  is: [true, true, "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21", 300000, 100000]
  says: "messages from Plume are let in"
  for: [what, notes]
- id: "not-paused"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [what, notes]
- id: "vault-lets-mint"
  call: "0x9fe18eeb1cff95a8f9e423aac2d3b5a2d6f872e3"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21", "0xd3bfd6e6187444170a1674c494e55171587b5641", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "symbol"
  call: "0xd3bfd6e6187444170a1674c494e55171587b5641"
  fn: "symbol()(string)"
  is: "inELIXIR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd3bfd6e6187444170a1674c494e55171587b5641"
  fn: "totalSupply()(uint256)"
  is: 5966712
  says: "the supply here is 5.967 inELIXIR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce2100000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with three required verifiers, no optional one"
  for: [evidence-2, notes]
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce21000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce21000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  for: [what, notes]
- id: "owner"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/714977d556228919174ccf640673e99ed84756a1/message-minters-below-15/run-1.txt"
  says: "the run on a fork for Plume: minted with test keys, and refused with one verifier missing"
  for: [notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/714977d556228919174ccf640673e99ed84756a1/message-minters-below-15/MintersBelow12.t.sol"
  says: "the test that made it"
  for: [notes]
- id: "route-first-chain"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [true, true, "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21", 100000, 0]
  says: "messages from Plume's first chain are let in too"
  for: [what, notes]
- id: "peer-first-chain"
  call: "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  fn: "peers(uint32)(bytes32)"
  args: [30318]
  is: "0x000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce21"
  says: "a sender is set for Plume's first chain"
  for: [what, notes]
- id: "verifiers-first-chain"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e498f5c63f9405ee7c7b90063cdb45de4fe9ce21000000000000000000000000000000000000000000000000000000000000766e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from the first chain counts with one required verifier, 0x589dedbd, and no optional one"
  for: [what, evidence-2, justification, notes]
- id: "run-first-chain"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/run.txt"
  says: "the run on a fork for the first chain: minted with two test keys, refused without them"
  for: [what, evidence-3, justification, notes]
- id: "run-first-chain-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/PlumeTellers.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "bridge-open"
  call: "0x9fe18eeb1cff95a8f9e423aac2d3b5a2d6f872e3"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21", "0xa69559d1"]
  is: true
  says: "anyone may send shares to the other chain"
  for: [notes]
- id: "plume"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/plume.txt"
  says: "what the vault held on Plume"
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
  note: "tools/verify_card.py, another model, from --prepare: Both routes are on, and the verifier reads show one required verifier with a quorum of two on the route from Plume's first chain, three on the other. The recorded fork run mints through the first with two test keys and is refused without them."
  claims: "6d1030da99cf62ef1645fc7dc93baaf029345d4d8273562c23671fa5704940eb"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Plume's first chain route needs two keys (one verifier, quorum 2); the 3-of-6 Safe delegate switches verifiers; the fork run mints 5.967 inELIXIR with two test keys and refuses without them."
  claims: "b0b78b3b666a824b875dccb746036ac3f7458c300c77b6cfd47f998db445c671"
related: []
---

## What happens

This LayerZero teller mints shares of the Nest Institutional Elixir vault (inELIXIR), with nothing paid in, when a message from another chain says so. Two forged verifier keys on the route from Plume's first chain are enough, or three of the Safe that can switch the verifiers first.

## Evidence

- [Its code](https://etherscan.io/address/0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21#code) has the vault mint shares for whatever a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume's first chain through once one verifier has signed it; a message from Plume needs three.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/daf41d0dbc28f24d9749a13c79797188ffce9eff/nest-tellers-7435/run.txt), two test keys in that one verifier's place mint 5.967 inELIXIR, the whole supply here again; without them the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then refuses a paused teller and a chain that is switched off, and has the vault mint shares with vault.enter, which takes no asset (MultiChainLayerZeroTellerWithMultiAssetSupport.sol line 73). It is not paused, the route from Plume is on, and the vault lets it mint.

Messages from two chains are let in. From Plume three verifiers must sign, four keys in all. From Plume's first chain one verifier is enough, two keys. Each route has a run. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify for 0xe498f5c63f9405ee7c7b90063cdb45de4fe9ce21: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Another way in: three keys of the same Safe can name other verifiers at once (switch), and are ECDSA too.
- Where forged inELIXIR can go: anyone may send it to Plume (bridge-open), where the vault holds the money, 8.68 pUSD on 2 January 2027 (plume). Who pays out there was not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who found the route from Plume's first chain open with one verifier: two keys are enough, not four (#7435).
- 2027-01-02: the front names both ways in, by the census's rule (#7435).
