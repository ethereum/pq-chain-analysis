---
id: bridgeabletoken-d4dee6e0-dvn-mint
format: 2
title: "Forged bridge messages mint paUSD without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifiers pay out 15,000 paUSD a day; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  name: "BridgeableToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4dee6e089969600d3359cdbcd34e3111bc838eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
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
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 540
  has: "IERC20MintableAndBurnable(address(principalToken)).mint(_to, amountMinted);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "getPrincipalToken()(address)"
  is: "0x571f54d23cdf2211c83e9a0cbd92aca36c48fa02"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x571f54d23cdf2211c83e9a0cbd92aca36c48fa02"
  fn: "symbol()(string)"
  is: "paUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x571f54d23cdf2211c83e9a0cbd92aca36c48fa02"
  fn: "totalSupply()(uint256)"
  is: 5779655365276720850210
  says: "the supply here is 5,779 paUSD"
  for: [notes]
- id: "limit-rule"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 559
  has: "if (dailyUsage + principalTokenAmountToCredit > dailyCreditLimit) {"
  says: "paUSD paid out on messages is capped by a daily credit limit and a global one"
  for: [what, evidence-1, notes]
- id: "rest-minted"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 493
  has: "_mint(_to, oftReceived);"
  says: "what the limits leave is minted as the bridge's own token"
  for: [what, evidence-1, notes]
- id: "pays-held-first"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 543
  has: "principalToken.safeTransfer(_to, amountSent);"
  says: "it pays from the paUSD it holds before it mints"
  for: [notes]
- id: "swap-later"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 181
  has: "function swapLzTokenToPrincipalToken(address _to, uint256 _amount) external nonReentrant whenNotPaused {"
  says: "the bridge's own token is swapped for paUSD later, within the limits"
  for: [notes]
- id: "daily-limit"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "getDailyCreditLimit()(uint256)"
  is: 15000000000000000000000
  says: "at most 15,000 paUSD a day"
  for: [what, notes]
- id: "creditable-now"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "getMaxCreditableAmount()(uint256)"
  is: 15000000000000000000000
  says: "all 15,000 can be paid out today"
  for: [evidence-3, notes]
- id: "global-limit"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "getGlobalCreditLimit()(uint256)"
  is: 100000000000000000000000
  says: "and at most 100,000 paUSD net in total"
  for: [notes]
- id: "held"
  call: "0x571f54d23cdf2211c83e9a0cbd92aca36c48fa02"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd4dee6e089969600d3359cdbcd34e3111bc838eb"]
  is: 120541701000000000000
  says: "the bridge holds 120.54 paUSD"
  for: [notes]
- id: "not-paused"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "peer"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000004311321f144e2cf24df87deefe79e9c4e232273b"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd4dee6e089969600d3359cdbcd34e3111bc838eb", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d4dee6e089969600d3359cdbcd34e3111bc838eb000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Polygon counts with two required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "zkbridge-no-quorum"
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "quorum()(uint64)"
  reverts: true
  says: "the other required verifier keeps no signer quorum of ECDSA keys"
  for: [what, evidence-2, notes]
- id: "zkbridge-updater"
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "blockUpdaters(uint32)(address)"
  args: [30109]
  is: "0xcc069839654d10ebe29229a9f44bbb0a8056b28d"
  says: "zkBridge's verifier takes Polygon blocks from this updater"
  for: [what, evidence-2, notes]
- id: "polygon-proof"
  source: "0x75d32e80c32012da98019cb76954fc37fda29576"
  file: "contracts/block/polygon/PolygonBlockUpdater.sol"
  line: 136
  has: "require(circuitVerifier.verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid proof\");"
  says: "the updater, whose code this is, imports a block once a Groth16 proof (a, b, c) verifies"
  for: [what, evidence-2, notes]
- id: "polygon-verifier"
  call: "0xcc069839654d10ebe29229a9f44bbb0a8056b28d"
  fn: "blockVerifier(uint8)(address)"
  args: [1]
  is: "0x33cc71549afd56c22c9ed1cede1e7e105f0891ff"
  says: "the updater's proof verifier"
  for: [notes]
- id: "polygon-bn254"
  bytecode: "0x33cc71549afd56c22c9ed1cede1e7e105f0891ff"
  has: "30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47"
  says: "that verifier's code embeds BN254's base field modulus"
  for: [what, evidence-2, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd4dee6e089969600d3359cdbcd34e3111bc838eb"]
  is: "0x3676b6ed4ae0c9ce3e0034510719fdf5fd585d55"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d4dee6e089969600d3359cdbcd34e3111bc838eb000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x3676b6ed4ae0c9ce3e0034510719fdf5fd585d55"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d4dee6e089969600d3359cdbcd34e3111bc838eb000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x3676b6ed4ae0c9ce3e0034510719fdf5fd585d55"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x3676b6ed4ae0c9ce3e0034510719fdf5fd585d55"
  min: 72
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "owner()(address)"
  is: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bb9bf367d638462459a11105c78ef5c2978571fd/message-minters-below-16/run-2.txt"
  says: "the run on a fork: paid out with test keys and zkBridge stood in for, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bb9bf367d638462459a11105c78ef5c2978571fd/message-minters-below-16/MintersBelow14.t.sol"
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

This contract is the LayerZero bridge of paUSD: it pays out paUSD when a message from Polygon says so, up to 15,000 a day, and its own token for the rest. The message counts once three verifiers confirm it: two with ECDSA keys, one with a Groth16 proof. A quantum attacker can forge both kinds.

## Evidence

- [Its code](https://etherscan.io/address/0xd4dee6e089969600d3359cdbcd34e3111bc838eb#code) mints what a delivered message states: paUSD up to a daily and a global limit, and its own token for the rest.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers confirm it; one is zkBridge's, which checks a Groth16 proof.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/bb9bf367d638462459a11105c78ef5c2978571fd/message-minters-below-16/run-2.txt), forged verifiers pay out 15,000 paUSD, the daily limit, and 85,000 of its own token; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and pays out paUSD, from the 120.54 it holds first (line 543) and then minted (BridgeableToken.sol line 540), as much as the daily limit (15,000, all of it free today) and the global net limit (100,000) allow. It mints the rest as its own token lz-paUSD (line 493), which swaps for paUSD later within the same limits (line 181). The message must carry a compose part the contract decodes as (bytes32, bool).

The route needs LayerZero Labs' DVN (ECDSA signers, quorum 2) and zkBridge's DVN 0x8ddf05f9, plus one of two optional ECDSA verifiers. zkBridge's verifier takes a Polygon packet once its updater 0xcc069839 (PolygonBlockUpdater) holds the block, and the updater imports a block on a Groth16 proof (line 136) checked by verifiers over BN254 (0x33cc7154 and 0x61780900). A quantum attacker can forge such a proof, as the card zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt says of the BSC updater. The run stood in for zkBridge's verifier by calling from its address.

A sender is set for one chain, Polygon. Who can change it: 0x3676b6ed, a plain account that has sent 72 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 17,782 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x25fc7ffa8f9da3582a36633d04804f0004706f9b
- Sourcify for 0xd4dee6e089969600d3359cdbcd34e3111bc838eb: verified, name BridgeableToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
