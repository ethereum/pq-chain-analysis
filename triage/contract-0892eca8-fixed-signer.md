---
id: contract-0892eca8-fixed-signer
format: 2
title: "Large wallet locks if 13 of its 15 fixed signers take real code"
status: candidate
severity: INFORMATIONAL
justification: "Payments need three of 15 signers that no function replaces; it locks only when fewer than three plain keys remain."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 78275145
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep at least three signer accounts free of real code, or move the funds to a new wallet first."
evidence_level: bytecode
checks:
- id: "signers"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "getSigners()(address[])"
  is: ["0x72af848998ac5688aaa4634299e0a91bb687c41d", "0x95e10934c535f01071887dfcb2c497a5d1916bb6", "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc", "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b", "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02", "0xbd6b5be318f6f574d9726c23633ce9bb5d794487", "0xe3a58cebbc884d66ebee676797e2ed1303861f9d", "0x5851b599a1b96f964b694471a691dcd445a3e88b", "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4", "0x4901f7cec3b80ea67bff3907f78278ba6985973a", "0x4ac7dc69b0d8c3028d3228706947baca061b66e6", "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c", "0xd5f2602f20cc56b4e301b8ca03649875993587dc", "0xeb36dbefae166a9334865fe63769f84f2d01a6dd", "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"]
  says: "the wallet lists 15 signers"
  for:
  - what
  - evidence-1
  - justification
- id: "threshold"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "THRESHOLD()(uint256)"
  is: 3
  says: "three signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "pay-tx"
  tx: "0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8"
  to: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  ok: true
  says: "a payment of LINK with three signatures succeeded"
  for:
  - evidence-2
  - what
- id: "anyone"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b000000000000000000000000d871c03dd4e1ce40b51280ce58c6450b2e060d2e000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000002e640a58db03670b7e400000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000001a297e0f17d739b81842a6fd97309dd000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041be009bf070826f0e7e87182049d39df73eb9648889e2afe130e337afac6444235d1883cc9914aeb51ee0c8f0099159fda9d5ec56f2a6c74a779fbce9b19019dd1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8224466b09a18624143029953d8cca332544c8c6449994549bbf802305dc951264b3f613cf2be5494c8d3b8a7384c8048ce8df9bff20088a4920d2a35d5be261b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d72193e6a3bdad9bbea27842f4195f297547f19a618657958a1c23f7eea6258331ad85014feee8ae1bfd6c9c73108c6c06d998521eef3b5493b9afdd22e423261c00000000000000000000000000000000000000000000000000000000000000"
  at: 26678483
  from: "0x00000000000000000000000000000000000000aa"
  is: "0x"
  says: "one block earlier the same payment passes from any account: the sender is not checked"
  for:
  - notes
- id: "altered"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b000000000000000000000000d871c03dd4e1ce40b51280ce58c6450b2e060d2e000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000002e640a58db03670b7e400000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000001a297e0f17d739b81842a6fd97309dd000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041be009bf070826f0e7e87182049d39df73eb9648889e2afe130e337afac6444235d1883cc9914aeb51ee0c8f0099159fda9d5ec56f2a6c74a779fbce9b19019dd1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8224466b09a18624143029953d8cca332544c8c6449994549bbf802305dc951264b3f613cf2be5494c8d3b8a7384c8048ce8df9bff20088a4920d2a35d5be261b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c72193e6a3bdad9bbea27842f4195f297547f19a618657958a1c23f7eea6258331ad85014feee8ae1bfd6c9c73108c6c06d998521eef3b5493b9afdd22e423261c00000000000000000000000000000000000000000000000000000000000000"
  at: 26678483
  from: "0xe43554fe0605e3ba8243b2d0f0e63104e3cd1a98"
  reverts: true
  says: "with one digit of one signature changed, the same payment is refused"
  for:
  - evidence-2
  - what
- id: "recover"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "6020604051602081039080840390855afa"
  says: "signatures are recovered with the ecrecover precompile and all remaining gas"
  for:
  - what
  - justification
- id: "no-1271"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "no-owner"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "owner()"
  absent: true
  says: "the wallet has no owner function"
  for:
  - what
  - notes
- id: "no-upgrade"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the wallet has no upgrade function"
  for:
  - what
  - notes
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "45023473106558836507276"
  says: "the wallet holds 45,023 ETH"
  for:
  - evidence-3
  - what
- id: "link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "985683162799778000000001"
  says: "the wallet holds 985,683 LINK"
  for:
  - evidence-3
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: "s1-code"
  code: "0x72af848998ac5688aaa4634299e0a91bb687c41d"
  is: "empty"
  says: "signer 1 has no code at the block"
  for:
  - notes
- id: "s2-code"
  code: "0x95e10934c535f01071887dfcb2c497a5d1916bb6"
  is: "empty"
  says: "signer 2 has no code at the block"
  for:
  - notes
- id: "s3-code"
  code: "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc"
  is: "empty"
  says: "signer 3 has no code at the block"
  for:
  - notes
- id: "s4-code"
  code: "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b"
  is: "empty"
  says: "signer 4 has no code at the block"
  for:
  - notes
- id: "s5-code"
  code: "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02"
  is: "empty"
  says: "signer 5 has no code at the block"
  for:
  - notes
- id: "s6-code"
  code: "0xbd6b5be318f6f574d9726c23633ce9bb5d794487"
  is: "empty"
  says: "signer 6 has no code at the block"
  for:
  - notes
- id: "s7-code"
  code: "0xe3a58cebbc884d66ebee676797e2ed1303861f9d"
  is: "empty"
  says: "signer 7 has no code at the block"
  for:
  - notes
- id: "s8-code"
  code: "0x5851b599a1b96f964b694471a691dcd445a3e88b"
  is: "empty"
  says: "signer 8 has no code at the block"
  for:
  - notes
- id: "s9-code"
  code: "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4"
  is: "empty"
  says: "signer 9 has no code at the block"
  for:
  - notes
- id: "s10-code"
  code: "0x4901f7cec3b80ea67bff3907f78278ba6985973a"
  is: "empty"
  says: "signer 10 has no code at the block"
  for:
  - notes
- id: "s11-code"
  code: "0x4ac7dc69b0d8c3028d3228706947baca061b66e6"
  is: "empty"
  says: "signer 11 has no code at the block"
  for:
  - notes
- id: "s12-code"
  code: "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c"
  is: "empty"
  says: "signer 12 has no code at the block"
  for:
  - notes
- id: "s13-code"
  code: "0xd5f2602f20cc56b4e301b8ca03649875993587dc"
  is: "empty"
  says: "signer 13 has no code at the block"
  for:
  - notes
- id: "s14-code"
  code: "0xeb36dbefae166a9334865fe63769f84f2d01a6dd"
  is: "empty"
  says: "signer 14 has no code at the block"
  for:
  - notes
- id: "s15-code"
  code: "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"
  is: "empty"
  says: "signer 15 has no code at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This wallet pays out on signatures by three of its 15 signers, all set at deployment. A signer whose account takes real code stops counting, and no function replaces one. Once 13 have moved, nothing can leave unless their wallets vouch in the same transaction. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code) lists 15 signers and a threshold of three.
- [A payment](https://etherscan.io/tx/0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8) carried three signatures; with one digit of one changed, the call is refused.
- The [wallet](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815) holds 45,023 ETH and 985,683 LINK.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode, a decompilation and calls. The payment 0x92e2d31b takes a recipient, a token, an amount, its decimals, a nonce, a symbol and a list of signatures. It recovers each with ecrecover, wants different listed signers and stops below THRESHOLD. Any account can send it; one account has sent all 14. The code has eight functions: the payment, three views of signers and authorities, a check whether a nonce is used, blockNonce for a listed authority, and 0x3bb4d99e and 0x248876ef, which add and remove such an authority with signatures. None writes the signer list. Under the amended text the signers belong to whoever runs the wallet, so their wallets can vouch in their own payment: no `unfixed`.

### Checks

- eth_getCode at block 26,690,000: 15,967 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x0892eca88e3967fe1148b982df1376a8c6367815: not verified
- value at block 26,690,000: 45,023.47 ETH + 2 priced tokens = $78,275,145
- Ruled out: a signer setter, an owner or an upgrade: none of the eight functions is one, and the code has no DELEGATECALL.
- Ruled out: that one or two migrations lock it: 12 signers can move and three plain keys still pay.
- Ruled out: copies: Xatu's contract table has no other address with this code.

### Questions

- Whose money is it: the operator's own, or its customers'? The code names no owner and no label was used.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
