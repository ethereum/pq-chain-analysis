---
id: bridgeabletoken-d4dee6e0-dvn-mint
format: 2
title: "Forged bridge messages mint paUSD without backing"
status: confirmed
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
  project: parallel-protocol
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
- id: "compose-part"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 393
  has: "(, bool feeApplicable) = abi.decode(_message.composeMsg(), (bytes32, bool));"
  says: "a delivered message must carry a compose part the contract decodes as (bytes32, bool)"
  for: [what, notes]
- id: "owner-code"
  code: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  is: "contract"
  says: "the owner is a contract, a Safe"
  for: [notes]
- id: "owner-threshold"
  call: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the owner Safe needs 4 of its 6 owners"
  for: [justification, notes]
- id: "owner-owners"
  call: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  fn: "getOwners()(address[])"
  is: ["0x29b62c32f18a10b7caaf7935faa488c608b5affc", "0x9061e7260b0b17d5cd9e236ceadf503f427f8aaf", "0xd758e17c0d96a6c753995d86e891e07286858130", "0x79603115df2ba00659adc63192325cf104ca529c", "0xbabb038737a7ae0dca02075e79ed5b7704c29827", "0x244a875233a8898aa97753cd919857271079682c"]
  says: "the owners of the owner Safe"
  for: [notes]
- id: "limit-setter"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 327
  has: "function setDailyCreditLimit(uint256 _dailyCreditLimit) external onlyOwner {"
  says: "the owner sets the daily credit limit"
  for: [justification, notes]
- id: "global-setter"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "contracts/tokens/BridgeableToken.sol"
  line: 333
  has: "function setGlobalCreditLimit(uint256 _globalCreditLimit) external onlyOwner {"
  says: "the owner sets the global credit limit"
  for: [justification, notes]
- id: "delegate-setter"
  source: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 80
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another account to set the verifiers"
  for: [justification, action, notes]
- id: "owner-sets-limit"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "setDailyCreditLimit(uint256)()"
  args: [15000000000000000000000]
  from: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  is: "0x"
  says: "called by the owner Safe, the bridge takes a new daily limit"
  for: [justification, notes]
- id: "stranger-sets-limit"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "setDailyCreditLimit(uint256)()"
  args: [15000000000000000000000]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa7"
  says: "another account is refused"
  for: [notes]
- id: "owner-sets-delegate"
  call: "0xd4dee6e089969600d3359cdbcd34e3111bc838eb"
  fn: "setDelegate(address)()"
  args: ["0x9999999999999999999999999999999999999999"]
  from: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  is: "0x"
  says: "called by the owner Safe, the bridge names a new delegate"
  for: [justification, action, notes]
- id: "token-name"
  call: "0x571f54d23cdf2211c83e9a0cbd92aca36c48fa02"
  fn: "name()(string)"
  is: "paUSD Stablecoin"
  says: "the token this bridge mints is named paUSD Stablecoin on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/parallel-protocol.md"
  says: "Parallel's own documentation lists the paUSD token on Ethereum and names it Parallel V2's"
  for: [project, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d47c-3413-70c1-91f8-20b9ccdb18d5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: the Polygon route needs 3 verifiers (three ECDSA keys and a BN254 proof), limits are 15,000 a day and 100,000 net, and the delegate key and owner Safe can change them."
  claims: "411de594fa536f3891a05f2b47ea2e0d04e4b16ea903fe22f73fdf2b2f36883f"
related: []
---

## What happens

This contract is the LayerZero bridge of paUSD: it pays out paUSD on a message from Polygon, up to 15,000 a day, and its own token for the rest. Three verifiers confirm a message: two with ECDSA keys (three keys in all) and zkBridge's with a Groth16 proof. A quantum attacker can forge both kinds.

## Evidence

- [Its code](https://etherscan.io/address/0xd4dee6e089969600d3359cdbcd34e3111bc838eb#code) mints what a delivered message states: paUSD up to a daily and a global limit, and its own token for the rest.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers confirm it; one is zkBridge's, which checks a Groth16 proof.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/bb9bf367d638462459a11105c78ef5c2978571fd/message-minters-below-16/run-2.txt), forged verifiers pay out 15,000 paUSD, the daily limit, and 85,000 of its own token; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library's settings approve it. The adapter checks its sender for that chain and pays out paUSD, from the 120.54 it holds first (line 543) then minted (line 540), up to 15,000 a day (all free today) and 100,000 net in all; the rest is minted as lz-paUSD (line 493), which swaps for paUSD later within the same limits (line 181). A message must carry a compose part it decodes as (bytes32, bool) (compose-part).

A sender is set for one chain only, Polygon (30109), peer 0x4311321f (peer). The receive library (0xc02ab410, not the default) names two required verifiers and one of two optional (verifiers): required are LayerZero Labs' DVN 0x589dedbd (quorum 2) and zkBridge's 0x8ddf05f9, which takes Polygon blocks from updater 0xcc069839 (zkbridge-no-quorum, zkbridge-updater); optional are 0xa59ba433 (quorum 1) and 0xd56e4eab (quorum 2). The weakest way is 0x589dedbd's two keys, 0xa59ba433's one key and zkBridge's Groth16 proof: three ECDSA keys and one proof (quorums; polygon-proof; polygon-bn254). The updater imports a block on a proof (line 136) checked over BN254, which a quantum attacker can forge, as card zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt says of the BSC updater.

Who can change the verifiers: the endpoint delegate 0x3676b6ed, a plain key with 72 transactions (delegate, delegate-key, delegate-sent), sets them (switch; switch-other). The owner, the Safe 0x25fc7ffa, needs 4 of its 6 owners (owner-code, owner-threshold, owner-owners) and can name a new delegate (delegate-setter, owner-sets-delegate) and set both credit limits (limit-setter, global-setter, owner-sets-limit, stranger-sets-limit). A shorter way in: the delegate's one key is fewer than the verifiers' three keys and proof.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode: 17,782 bytes; EIP-1967/1822, beacon, ZeppelinOS slots empty; not a clone; no DELEGATECALL or upgrade selector
- owner() at block 26,740,000: 0x25fc7ffa8f9da3582a36633d04804f0004706f9b; Sourcify: verified, name BridgeableToken
- value: $0 (0.00 ETH + 0 priced tokens); it holds 120.54 paUSD, unpriced, so `whose` stays empty; `value.basis` `held`, as on #7305
- The token's source names no team; Parallel's own documentation lists it on Ethereum (project-page, token-name)
- Peers read for every LayerZero eid at the block: Polygon (30109) only
- The run carries the compose part, paid out with test keys, stood in for zkBridge from its address; one verifier short, refused
- Not run: a pause by the team

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed for #7440; route, verifiers, limits and setters read; team from Parallel's own page.
