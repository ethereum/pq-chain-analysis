---
id: contract-4d9d888e-signer-quorum
format: 2
title: "Two forged keys can empty this USDC bridge of its users' deposits"
status: confirmed
severity: MEDIUM
justification: "Two forged signatures pay out everything the bridge holds; its admin Safe can put in another check by an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-31
block: 26752100
contract:
  address: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4d9d888e934c35663756220bdb75fe51505fffdc#code
  proxy_of: "0xa2be6e792e117d3e98b8e717f112427d0384377c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x152424643f89499518c6c25157bb279e4c641711"
value:
  usd: 17661
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to a payout check that takes post-quantum signatures; new ECDSA signers don't help."
evidence_level: executed
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bc74-4995-72fa-b9a0-62f0934e9237, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run: three ECDSA signers need two signatures to pay out; only the admin Safe (2 of 3) can upgrade the code; the fork run pays the whole balance and refuses one signature changed."
  claims: "1506d1ed3f5b1b6b2c1b61bb597312679869e563ecb566a6c41ebb49c16bcbd4"
related: []
checks:
- id: signer-1
  storage: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  slot: "0x0fbaeb97593671de060fd824ab59b0ef2730aa831f1aba93b2856960d357422b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x1c3eac6f is one of the bridge's signers"
  for: [what, evidence-1, notes]
- id: signer-1-key
  code: "0x1c3eac6f7f8bde59c205c658f062a2faba4bf109"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: signer-2
  storage: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  slot: "0xeddb7290a27d1f0e4dd1a3a21a32e1f2cd92046294c5a82fe7c55b2b780aae47"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x62a24366 is one of the bridge's signers"
  for: [what, evidence-1, notes]
- id: signer-2-key
  code: "0x62a24366a7bf19830ebf49c4a4227a9776d75f79"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: signer-3
  storage: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  slot: "0xf9ee70eb314ee1936981b0be2a82cf1f61bbe471f446c1cb8844f920a3c90f5f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x7025695e is one of the bridge's signers"
  for: [what, evidence-1, notes]
- id: signer-3-key
  code: "0x7025695eadacb18d390829a5c0ce0194483dda6c"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: takes-all
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0x530e3436000000000000000000000000000000000000000000000000000000000000270f0000000000000000000000005555555555555555555555555555555555555555000000000000000000000000000000000000000000000000000000041ce4df340000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000419376dd2d90ecfc52bc23836806c899e4163ccede076197cf5beb4610beb7c15b5d72a6e8f0d888049f3b2e948912e67c96717d8d3501f468eac1b0035c2024c41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181b54f66e17c7daf6389ffb5e9b854993f8c2735be1c7afc9a6e4e9ea3931db7427eb7cf058cf39141e1e9ae74bc16e222f36073e3402238436ffe607c90b7961b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  override:
    "0x4d9d888e934c35663756220bdb75fe51505fffdc":
      stateDiff:
        "0x4d988c7efde49bc0d8eb3fb5217f1e87f34b9274062198c146b6a03d9f110e08": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa6126e6edb2bca92b49936694a60e8b160717cbb0cead3840cadb027a533fab9": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with two signatures by test keys in signers' places, any caller has the bridge pay out its whole USDC balance at once"
  for: [what, evidence-2, justification]
- id: one-key
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0x530e3436000000000000000000000000000000000000000000000000000000000000270f000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e8c30e00878ed5f0037f607f7e095a540e7609596be9114f27eee046831883ca7f21380acacdccaf8bc60ca4e11d723655dc041b8d06c396d0d0ca1dc13870391b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e8c30e00878ed5f0037f607f7e095a540e7609596be9114f27eee046831883ca7f21380acacdccaf8bc60ca4e11d723655dc041b8d06c396d0d0ca1dc13870391b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  override:
    "0x4d9d888e934c35663756220bdb75fe51505fffdc":
      stateDiff:
        "0x4d988c7efde49bc0d8eb3fb5217f1e87f34b9274062198c146b6a03d9f110e08": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa6126e6edb2bca92b49936694a60e8b160717cbb0cead3840cadb027a533fab9": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "one signer's signature given twice is refused, for 1 USDC as well"
  for: [what, evidence-2]
- id: no-signers
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0x530e3436000000000000000000000000000000000000000000000000000000000000270f0000000000000000000000005555555555555555555555555555555555555555000000000000000000000000000000000000000000000000000000041ce4df340000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000419376dd2d90ecfc52bc23836806c899e4163ccede076197cf5beb4610beb7c15b5d72a6e8f0d888049f3b2e948912e67c96717d8d3501f468eac1b0035c2024c41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181b54f66e17c7daf6389ffb5e9b854993f8c2735be1c7afc9a6e4e9ea3931db7427eb7cf058cf39141e1e9ae74bc16e222f36073e3402238436ffe607c90b7961b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  reverts: true
  says: "the same two signatures are refused when those keys are no signers"
  for: [notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4d9d888e934c35663756220bdb75fe51505fffdc"]
  is: 17664630580
  says: "the bridge holds 17,665 USDC"
  for: [evidence-2, notes]
- id: limit
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0xb7a3c581"
  is: "0x000000000000000000000000000000000000000000000000000000174876e800"
  says: "it can pay out up to 100,000 USDC an hour"
  for: [notes]
- id: cap
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0xfa498ffa"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "it may hold up to 1,000,000 USDC"
  for: [notes]
- id: fixed-1
  bytecode: "0xa2be6e792e117d3e98b8e717f112427d0384377c"
  has: "7f0000000000000000000000001c3eac6f7f8bde59c205c658f062a2faba4bf109"
  says: "the code names this signer itself; it adds the signers only when the bridge is set up"
  for: [justification, action, notes]
- id: fixed-2
  bytecode: "0xa2be6e792e117d3e98b8e717f112427d0384377c"
  has: "7f00000000000000000000000062a24366a7bf19830ebf49c4a4227a9776d75f79"
  says: "the code names this signer itself; it adds the signers only when the bridge is set up"
  for: [justification, action, notes]
- id: fixed-3
  bytecode: "0xa2be6e792e117d3e98b8e717f112427d0384377c"
  has: "7f0000000000000000000000007025695eadacb18d390829a5c0ce0194483dda6c"
  says: "the code names this signer itself; it adds the signers only when the bridge is set up"
  for: [justification, action, notes]
- id: admin
  storage: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000152424643f89499518c6c25157bb279e4c641711"
  says: "a Safe is the proxy's admin"
  for: [justification, evidence-3]
- id: admin-upgrades
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0x3659cfe6000000000000000000000000a2be6e792e117d3e98b8e717f112427d0384377c"
  from: "0x152424643f89499518c6c25157bb279e4c641711"
  is: "0x"
  says: "that Safe can replace the bridge's code"
  for: [justification, action, evidence-3]
- id: other-upgrades
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  data: "0x3659cfe6000000000000000000000000a2be6e792e117d3e98b8e717f112427d0384377c"
  from: "0x7777777777777777777777777777777777777777"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: admin-needs
  call: "0x152424643f89499518c6c25157bb279e4c641711"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the Safe needs two of its owners"
  for: [evidence-3]
- id: admin-owners
  call: "0x152424643f89499518c6c25157bb279e4c641711"
  fn: "getOwners()(address[])"
  is: ["0x5a2798a79f92565d823db0799ee47a969d8b8ef0", "0x8595c87a239a53cd5f7031bc9488b813780197f5", "0xb30baa8dfaafe73c7887fc692eded1c6fb6364fa"]
  says: "its three owners"
  for: [evidence-3]
- id: deposits
  logs: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  topic: "0x2c0f148b435140de488c1b34647f1511c646f7077e87007bacf22ef9977a16d8"
  from: 26739131
  count: 264
  says: "264 deposits so far, by 180 accounts"
  for: [what, whose]
- id: real-payout
  tx: "0x8e9475123edd1a5817e34aa2fa8aba532f8c59afd61f572cc30078a5f851e134"
  to: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  ok: true
  says: "a user collected a payout with the signers' signatures"
  for: [what, notes]
- id: init-refused
  call: "0x4d9d888e934c35663756220bdb75fe51505fffdc"
  fn: "initializeBridge()"
  from: "0x995adff6c955e1d4222d311f63de26452e18e308"
  reverts: true
  says: "the only writer of the signer list cannot run again, even from its deployer"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/17d96ec82e4365bca590e7ae5f54e4af011f3af3/signer-quorum-4d9d888e/run.txt"
  says: "the run on a fork: two test keys in signers' places pay out the whole USDC balance, and the same call with one signature changed is refused"
  for: [what, evidence-2, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/17d96ec82e4365bca590e7ae5f54e4af011f3af3/signer-quorum-4d9d888e/SignerQuorumBridge.t.sol"
  says: "the test that made it"
  for: [evidence-2, notes]
---

## What happens

This bridge holds the USDC that users deposit to use on another chain. It pays out on the signatures of two of its three signers, all ECDSA keys. A quantum attacker who recovers two of those keys sends himself a payout of everything the bridge holds.

## Evidence

- [The bridge](https://etherscan.io/address/0xa2be6e792e117d3e98b8e717f112427d0384377c#code) names three signers in its code. None has any code of its own, so each is a plain ECDSA key.
- In a simulated call, two test keys in signers' places have [the bridge](https://etherscan.io/address/0x4d9d888e934c35663756220bdb75fe51505fffdc) pay out all its 17,665 USDC to a stranger. One key's signature alone is refused.
- Its [admin](https://etherscan.io/address/0x152424643f89499518c6c25157bb279e4c641711), a Safe that needs two of three owners, can replace the bridge's code.

## Reviewer notes

### Mechanism

Read from bytecode. deposit(token, amount) sends the USDC to the other chain. release (0x530e3436) takes an id, a receiver, an amount and two signatures over digest(id, receiver, amount), an EIP-712 digest over this chain, contract and halt count. It recovers both with ecrecover, requires two different listed signers in ascending order, marks the id used and pays; anyone may call it. Guards: the id is non-zero and unused; the receiver is neither zero nor the bridge; the amount is above zero, at most 100,000 USDC and at most the balance; not halted; an hourly token bucket of 100,000 USDC covers the amount; each signature is 65 bytes with low s. A signer can halt the bridge; the count it increments is in the domain, so older signatures stop counting. Only the halter can resume, clearing the flag and leaving the count.

The three signers stand in the code; initializeBridge() stores them once and cannot run again. No function writes the signer list, so a new check takes an upgrade by the proxy's admin Safe, two of its three owners. Rating: one team can fix it with an upgrade. MEDIUM.

### Checks

- eth_getCode at block 26,752,100: 2,147 bytes; EIP-1967 implementation 0xa2be6e792e117d3e98b8e717f112427d0384377c; admin 0x152424643f89499518c6c25157bb279e4c641711.
- Signers at the block: the three addresses in the mapping at slot 2 read 1, and none has code; the code names the same three in initializeBridge. Two test keys pass; one key's signature twice is refused.
- Who can change them: initializeBridge, the only writer of the signer list, reverts when called again; no other function writes the list; the proxy admin (the Safe, 2 of 3 owners) can call upgradeTo, and others cannot.
- Sourcify, Etherscan, Routescan and Blockscout: no verified source for proxy or implementation; name and team stay empty.
- value at block 26,752,100: 0.00 ETH + 1 priced token = $17,661.
- Limits: at most 100,000 USDC an hour leaves (a token bucket), and at most 1,000,000 USDC may lie in it. Both are above what it holds, so they don't slow the attacker.
- Whose money: users'. 180 accounts made 264 deposits (68,773.20 USDC) by the block; 118 releases paid 51,108.57 USDC to 95 accounts; the 17,664.63 USDC held is what remains of those deposits. No operator money paid in.
- The fork run: with two test keys in signers' places, release pays the whole 17,664.63 USDC to a stranger; one byte of one signature changed is refused, as are one key twice, out-of-order signers, a non-signer, a reused id, a halt, more than the balance and 100,000 USDC + 1.
- The bridge opened on 2026-12-29 (block 26,739,131). Two older test copies, 0x1b79939b and 0xe876beda, stood behind another proxy, 0x8e470fcd, which holds nothing.
- Not established: who runs it. Nothing on chain names a team.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100; found by the scan of code created since block 26,731,354 (#209).
- 2027-01-01: confirmed at MEDIUM for #7110.
