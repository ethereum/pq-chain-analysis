---
id: contract-5c744626-risc0-groth16-oracle
format: 2
title: A main-chain state oracle accepts quantum-forgeable RISC Zero Groth16 proofs
status: confirmed
severity: CRITICAL
justification: "Forged proofs settle withdrawals that Bitcoin never paid; nobody can change the verifier or the payment contract."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c7446264557b7e7eb279a772d75b3be1c75a7a9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5c7446264557b7e7eb279a772d75b3be1c75a7a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take no deposits here; deploy the oracle and its payment contracts again with a hash-based proof verifier."
evidence_level: bytecode
checks:
- id: verifier
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'verifier()(address)'
  is: '0xDD14913119cfbC20207b7Dbb06aE21159e986101'
  says: 'the oracle''s proof verifier is 0xdd149131'
  for:
  - what
  - evidence-1
- id: r0
  selector: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  fn: verify(bytes,bytes32,bytes32)
  says: 'the verifier has RISC Zero''s verify(seal, imageId, journalDigest) entry point'
  for:
  - what
  - evidence-1
- id: g16
  selector: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  fn: verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[5])
  says: 'the verifier has a Groth16 verifyProof over five public signals, as RISC Zero''s Groth16 verifier does'
  for:
  - what
  - evidence-1
- id: pairing
  bytecode: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  has: 600861030092fa
  says: 'the verifier makes a 768-byte staticcall to the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: image
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'programImageId()(bytes32)'
  is: '0xa4c00c90dcc2600acd756df56ae4915e2180d0ebacc20c157382ec184fe0adea'
  says: 'the oracle accepts proofs of one RISC Zero program image'
  for:
  - notes
- id: updates
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'stateVersion()(uint256)'
  is: '119'
  says: 'the oracle''s state has been updated 119 times'
  for:
  - evidence-2
- id: height
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'getMainchainHeight()(uint256)'
  is: '979074'
  says: 'the oracle reports a main-chain height of 979,074'
  for:
  - evidence-2
  - what
- id: lastupdate
  tx: '0x98a0f9d0d488451fb4b147a00d6ada86f645d033627bc2f39b80679f998063bc'
  to: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  ok: true
  says: 'a state update (selector 0xba053fe6) to the oracle succeeded'
  for:
  - evidence-2
- id: adapter
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'adapter()(address)'
  is: '0x851E364287f1CD6aB08A593DA1D5086721Ce4791'
  says: 'the oracle''s adapter, which answers checkTxInclusion and getBlockStatus, is 0x851e3642'
  for:
  - evidence-3
- id: adapterreads
  bytecode: '0x851e364287f1cd6ab08a593da1d5086721ce4791'
  has: 5c7446264557b7e7eb279a772d75b3be1c75a7a9
  says: 'the adapter''s code embeds the oracle''s address'
  for:
  - evidence-3
  - what
- id: policyreads
  bytecode: '0xdfe2a172caa389e5b45c7f38690c5e742f45676a'
  has: 5c7446264557b7e7eb279a772d75b3be1c75a7a9
  says: 'the policy contract 0xdfe2a172 embeds the oracle''s address'
  for:
  - notes
- id: inclusion
  selector: '0x851e364287f1cd6ab08a593da1d5086721ce4791'
  fn: checkTxInclusion(bytes32,bytes32,bytes32[],uint256)
  says: 'the adapter answers whether a main-chain transaction is included'
  for:
  - evidence-3
  - what
- id: verifier-fixed
  bytecode: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  has: 7f000000000000000000000000dd14913119cfbc20207b7dbb06ae21159e986101
  says: 'the verifier''s address is a constant in the oracle''s code'
  for:
  - notes
- id: verifier-codehash
  bytecode: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  has: 3f7fd4f2a6a00fa814c0b76eccc24ad0ec340ab5a1d38bebfdc0d3ff264de0bb8ddd
  says: 'each update checks the verifier''s code hash against a constant'
  for:
  - notes
- id: anyone-updates
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  data: '0xba053fe60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000052000000000000000000000000000000000000000000000000000000000000004c05341544f53484946495f5452414e534954494f4e5f5632000000000000000000626974636f696e2d6d61696e6e6574000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c7446264557b7e7eb279a772d75b3be1c75a7a957b745493ad30db2575477ea8d3af5ff0ecde06c5174c8d8926f560dfc2d1f2679d49106405bc84cc2ee150a43b9dcac822f1e68e2230100000000000000000000000000000000000000000000000000000000000000000000000000000ee38093c283691033d7816cf9654dd4a348513acddc544cde6509344957e12f98e37e633247a39f43a1235ffeb98c143cb20a6a478737402d422a5e3b3cd1c1028e196922571a8d50cabf1c561cd69e9ddfeab5c7992ed1b562b6a67a97e533a9e9a6f91a53c3edf19fd2d538154705fbf8d69bb9c3d7cbdd5e19c5e6d2d8abae5e716c4133cb35a0bc31bcb16db03b03eca3a7c44c9124b50100000000000000000000000000000000000000000000000000000000000000000000000000000ef04200000000000000000000000000000000000000015e70f615b1800d1c37ed10ae000000000000000000000000000000000000000000000000000000006b1555ecaf7661add167feebb0ccd35ed483330956ab8f7f227a0000000000000000000000000000000000000000000000000000000000000000000000000000000ef08200000000000000000000000000000000000000015e91f3805949f178e9facf2e000000000000000000000000000000000000000000000000000000006b15e6702d135d504831db8fe5a90b557f0d102d5673db074e62cb1cb2e8740f8845cdf9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000405341544f53484946495f4845414445525f54494d455f563100000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b15e670000000000000000000000000000000000000000000000000000000006b15e6700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f5c2a675cc629a91a49685b7fbf82d056d0932c03396a916a864f6e955b66638db462ab00fd2c373e3c063a6210be484aa8110a38cce6b6ec67d99527c516610000000000000000000000000000000000000000000000000000000000000cc38a8d19b55bdc80db49cc87d8311117f2a3c2421c82d8d6fdc99c063252334846c86b3e7e9066422017a82620075c7781bdacaec5b3dfa8b19cdce9d87d2c6fbe0000000000000000000000000000000000000000000000000000000000000d030000000000000000000000000000000000000000000000000000000000000104e71e662010c30e47671d28b3ac8dbf57f2e2b6200ee8c7468fc5c5d0ec3d6f3aac8a427f1b65fbb9769e9c2cbbc32ac2e8060deee9da813eff533dffbd44a205637df3b21bd64c1cbc117508baa136201d11ff53be48d4f761342eb01d52b03909445d462708cb89766d8d8e7abb440af9d5c638915929ac87b3b96e800b927841fbe69d11b8d37ae72989ff019c21f1fafdb68ea51c0a95caad2d3078453773dd4536731776b8f58a7927489f00306501761bbb153e81589fb873b962cf598deef464e4106892b38c5a6728fb4409c697597e52f212ea06f8374d183d2f1c336899fe0004c58deb9b772a8ddf318eac9ea64692f11b9953fb4a6e6974efa755f1cf710f00000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 26575721
  is: '0x'
  says: 'the last update, sent from any other address one block earlier, is accepted: anyone with a valid proof can update'
  for:
  - notes
- id: updater-nonce
  nonce: '0xf66458bb45059b0e817d9ece6504acf322aa94f4'
  min: 120
  says: 'the account that sends the updates is active'
  for:
  - notes
- id: payments-adapter
  bytecode: '0xd86505597015b858bbc760ba10ba1cfdcd0721d7'
  has: 7f000000000000000000000000851e364287f1cd6ab08a593da1d5086721ce4791
  says: 'the payment contract 0xd8650559 fixes the oracle''s adapter as a constant in its code'
  for:
  - what
  - evidence-3
  - justification
- id: payments-asks-inclusion
  bytecode: '0xd86505597015b858bbc760ba10ba1cfdcd0721d7'
  has: 63b0b728a1
  says: 'the payment contract calls the adapter''s checkTxInclusion (selector 0xb0b728a1)'
  for:
  - what
  - evidence-3
- id: payments-asks-status
  bytecode: '0xd86505597015b858bbc760ba10ba1cfdcd0721d7'
  has: 638f657259
  says: 'the payment contract calls the adapter''s getBlockStatus (selector 0x8f657259)'
  for:
  - notes
- id: payments-settles
  bytecode: '0xd86505597015b858bbc760ba10ba1cfdcd0721d7'
  has: 638b670ef3
  says: 'the payment contract calls settleWithdrawal(uint256) (selector 0x8b670ef3) after the inclusion check'
  for:
  - what
  - evidence-3
  - justification
- id: custody-set
  tx: '0xa4c7f66b9215735d8e5351bd51ab2d4ef655e3596a243f5bcc013dec5b982377'
  to: '0xd86505597015b858bbc760ba10ba1cfdcd0721d7'
  ok: true
  says: 'the deployer set the custody policy 0xad083319 on the payment contract (selector 0x682ef07a)'
  for:
  - notes
- id: custody-settle-fn
  selector: '0xad0833199dd7592da8ad066ba66a706353b453e7'
  fn: settleWithdrawal(uint256)
  says: 'the custody policy 0xad083319 has settleWithdrawal(uint256)'
  for:
  - what
  - evidence-3
- id: custody-mints-btcy
  bytecode: '0xad0833199dd7592da8ad066ba66a706353b453e7'
  has: f94e45d79384df125c8b33118188be9a754364c4
  says: 'the custody policy embeds the BTCyield token 0xf94e45d7'
  for:
  - notes
- id: custody-mint-call
  bytecode: '0xad0833199dd7592da8ad066ba66a706353b453e7'
  has: 6340c10f19
  says: 'the custody policy calls mint(address,uint256)'
  for:
  - notes
- id: custody-bitcoin
  bytecode: '0xad0833199dd7592da8ad066ba66a706353b453e7'
  has: 426974636f696e2072657365727665206f6e6c79
  says: 'the custody policy carries the error text "Bitcoin reserve only"'
  for:
  - what
- id: btcy-name
  call: '0xf94e45d79384df125c8b33118188be9a754364c4'
  fn: 'name()(string)'
  is: 'BTCyield'
  says: 'the token is named BTCyield'
  for:
  - what
  - action
- id: btcy-minter
  bytecode: '0xf94e45d79384df125c8b33118188be9a754364c4'
  has: ad0833199dd7592da8ad066ba66a706353b453e7
  says: 'the token embeds the custody policy''s address'
  for:
  - notes
- id: btcy-supply
  call: '0xf94e45d79384df125c8b33118188be9a754364c4'
  fn: 'totalSupply()(uint256)'
  is: 0
  says: 'no BTCyield exists yet at the block'
  for:
  - what
  - justification
  - whose
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier, g16 and pairing show the BN254 check; verifier-fixed, verifier-codehash and anyone-updates settle who updates and that it cannot change"
  claims: "551471dd14be8ed0b67d4e6dbd4a67b530a5546a2064729f2875696dd69aa0cf"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payments-adapter, payments-asks-inclusion and payments-settles show 0xd8650559 settling withdrawals on the oracle's answer; btcy-supply shows no users yet"
  claims: "a731bbee4df16f22b9370e3742f3f7ec95fc8d1b01f12b9b68abad7939eeabba"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 34 checks pass; the oracle's verifier is a fixed RISC Zero Groth16 BN254 verifier, and the payment contract fixes the adapter that reads that state."
  claims: "b558d187bf1fece1bebe74c369e7da3484f0e597c5cd691d12ae5f00082c995e"
related: []
---

## What happens

This oracle records a chain's head when a RISC Zero proof, wrapped in Groth16 over BN254, verifies. A payment contract checks Bitcoin payments against it to settle BTCyield withdrawals. With the setup's secret, which a quantum computer could recover, a forged proof could settle unpaid withdrawals.

## Evidence

- [The oracle's verifier](https://etherscan.io/address/0xdd14913119cfbc20207b7dbb06ae21159e986101) has RISC Zero's verify and a Groth16 check ending in the BN254 pairing precompile.
- [The oracle](https://etherscan.io/address/0x5c7446264557b7e7eb279a772d75b3be1c75a7a9) is live: its state has been updated 119 times and reports a main-chain height of 979,074.
- [The payment contract](https://etherscan.io/address/0xd86505597015b858bbc760ba10ba1cfdcd0721d7) asks the oracle's fixed adapter if a payment is included, then settles a withdrawal.

## Reviewer notes

### Mechanism

The oracle (unverified) is updated with selector 0xba053fe6 by anyone with a valid proof; each update calls `verify(seal, imageId, journalDigest)` on 0xdd149131, an unverified RISC Zero Groth16 verifier the oracle deployed, which runs a BN254 pairing. The journal names `bitcoin-mainnet` and gives its head and height. The adapter 0x851e3642 answers checkTxInclusion and getBlockStatus from that state. The payment contract 0xd8650559 fixes the adapter as a constant; its proof function 0x9d15e4d3 asks getBlockStatus and checkTxInclusion, marks the payment proven, calls the backing registry 0xd9c6ad47 (0x193a2623, callable only by 0xd8650559), and for each covered request calls the request's token (0x26b49d92) and the request's owner, the custody policy 0xad083319, with settleWithdrawal(id); then it emits 0xdcc3ef2a. The custody policy (strings "Bitcoin reserve only", "issuance config") mints BTCyield (BTCY, 0xf94e45d7, created with the policy as its constructor argument). 0xd9c6ad47 also queries the adapter and records Bitcoin outputs as reserve backing. With the trapdoor, a forged update records a chain in which an invented payment is included, which settles a pending withdrawal no Bitcoin paid.

### Checks

- Value: the oracle holds nothing; BTCY has no supply at the block; 0xd8650559 and 0xd9c6ad47 have had only their deployer's configuration calls, so no payment was ever proven (Etherscan, XATU).
- Who may update: anyone with a valid proof. All updates so far came from 0xf66458bb.
- Can the verifier be replaced: no. Its address is a constant, each update checks its code hash, the oracle has no setter or owner. The payment contract fixes the adapter; its custody policy and callback registry are set once ("custody policy fixed", "callback registry fixed").
- Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. No user holds BTCY yet, but the oracle is live and the payment contract still settles on its answer.
- Read from the disassembly (unverified): the call order in 0x9d15e4d3 and the request fields (owner, withdrawal id, token). What settleWithdrawal does inside the custody policy past closing the withdrawal is not established.
- Project: not established. Strings SATOSHIFI_* and "satfi-m1-conf" are leads, not a team's name.

### History

- 2026-12-10: checked by casparschwa (#1217): the readers 0xd8650559 and 0xd9c6ad47 settle BTCY withdrawals and record reserve backing on the adapter's answer; rated MEDIUM. Confirmed.
- 2026-12-10: checked by casparschwa (#1048): anyone with a valid proof may update, and the verifier cannot be replaced; what its readers release stayed open. Stayed a candidate.
- 2026-12-09: created at block 26,479,481 (task #465: deployed after the study's snapshot). Filed as a candidate.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
