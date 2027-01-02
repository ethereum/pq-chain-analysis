---
id: lorenzomintburnoftadapter-bce99883-dvn-mint
format: 2
title: "Forged bridge messages mint stBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  name: "LorenzoMintBurnOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbce9988376c6b9c0c035bdbc9060568031d51130#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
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
  source: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  file: "contracts/MintAndBurnAdapter.sol"
  line: 94
  has: "minterBurner.mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  fn: "token()(address)"
  is: "0xf6718b2701d4a6498ef77d7c152b2137ab28b8a3"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xf6718b2701d4a6498ef77d7c152b2137ab28b8a3"
  fn: "symbol()(string)"
  is: "stBTC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf6718b2701d4a6498ef77d7c152b2137ab28b8a3"
  fn: "totalSupply()(uint256)"
  is: 86550804769713119234
  says: "the supply here is 86.55 stBTC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d51130"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbce9988376c6b9c0c035bdbc9060568031d51130", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d511300000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-58249a2e"
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xbce9988376c6b9c0c035bdbc9060568031d51130"]
  is: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d51130000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d51130000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-key"
  code: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
  min: 60
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner"
  call: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  fn: "owner()(address)"
  is: "0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "peer-30153"
  call: "0xbce9988376c6b9c0c035bdbc9060568031d51130"
  fn: "peers(uint32)(bytes32)"
  args: [30153]
  is: "0x000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d51130"
  says: "a sender is set for Core DAO, so its messages are accepted"
  for: [what, notes]
- id: "library-30153"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbce9988376c6b9c0c035bdbc9060568031d51130", 30153]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Core DAO counts"
  for: [evidence-2, notes]
- id: "verifiers-30153"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bce9988376c6b9c0c035bdbc9060568031d5113000000000000000000000000000000000000000000000000000000000000075c9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Core DAO counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every route read at block 26,740,000: its peer, verifier set, quorum keys and the delegate's keys"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/MintersBelow26.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-ed74-7567-b273-5eba497448bb, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nine routes need two keys (one verifier, quorum 2); the delegate is a plain key that has sent 60 transactions, its setConfig passes and is refused from another."
  claims: "15da1801b92667d26dfbb0c60e8660f78a4c569b70019b1a00849363b8987cc0"
related: []
---

## What happens

This adapter mints stBTC when a message from another chain says so. One forged key of the delegate can switch the verifiers first; otherwise two forged verifier keys on nine routes, such as Core DAO, mint stBTC at will.

## Evidence

- [Its code](https://etherscan.io/address/0xbce9988376c6b9c0c035bdbc9060568031d51130#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Core DAO through once one verifier's two signers sign it, the weakest of its 13 routes.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 86.55 stBTC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintAndBurnAdapter.sol line 94.

Peers are set for 13 chains. Nine routes (Core DAO, Mode, Plume, Hemi, Corn, Sonic, Rootstock, Swell and Plume Phoenix) take only 0x589dedbd, which needs 2 of its 3 signers: two keys. One route (Movement) takes 0x589dedbd (2) and 0xa59ba433 (1): three keys. Three routes (BNB Chain, Taiko and Bera) need four keys: BNB Chain and Bera require 0x06559ee3, 0x373a6e5c, 0x58249a2e and 0xa4fe5a5b (one signer each); Taiko requires 0x38027580 (2) and 0x589dedbd (2). Who can change it: 0xc082e2fb, a plain account that has sent 60 transactions, is the delegate: one forged key switches the verifiers first.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,256 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xc082e2fbf1cbbacae423f5bcba06ceb52d3db0bb
- Sourcify for 0xbce9988376c6b9c0c035bdbc9060568031d51130: verified, name LorenzoMintBurnOFTAdapter
- Every route read at block 26,740,000: 13 routes; nine need two keys (0x589dedbd, quorum 2), one needs three (Movement), three need four (BNB Chain, Taiko, Bera). The run uses BNB Chain.
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front and checks corrected for the census's front rule (#7194) and the route table (#7526): nine routes need two keys, not four; one key of the delegate switches the verifiers first.
