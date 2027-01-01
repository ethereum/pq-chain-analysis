---
id: xvsproxyoftdest-888e3176-dvn-mint
format: 2
title: "Forged bridge messages mint XVS on Ethereum within the bridge's daily limit"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x888e317606b4c590bbad88653863e8b345702633"
  name: "XVSProxyOFTDest"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x888e317606b4c590bbad88653863e8b345702633#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96"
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
- id: mint
  source: "0x888e317606b4c590bbad88653863e8b345702633"
  file: "contracts/Bridge/XVSProxyOFTDest.sol"
  line: 81
  has: 'IXVS(address(innerToken)).mint(toAddress_, amount_);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"
  fn: "symbol()(string)"
  is: "XVS"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"
  fn: "totalSupply()(uint256)"
  is: 112878368559460000000000
  says: "the supply here is 112,878 XVS"
  for: [evidence-3, notes]
- id: remote
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [102]
  is: "0xf8f46791e3db29a029ec6c9d946226f3c613e854888e317606b4c590bbad88653863e8b345702633"
  says: "a sender is trusted on BNB Chain, LayerZero v1 chain 102, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x888e317606b4c590bbad88653863e8b345702633"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x888e317606b4c590bbad88653863e8b345702633"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000888e317606b4c590bbad88653863e8b3457026330000000000000000000000000000000000000000000000000000000000000066"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: ecdsa-38027580
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-589dedbd
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-a4fe5a5b
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-a59ba433
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: owner
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "owner()(address)"
  is: "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96"
  is: "0x"
  says: "called by its owner, the bridge sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: token
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "token()(address)"
  is: "0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"
  says: "the token the bridge mints"
  for: [what]
- id: limit-one-line
  source: "0x888e317606b4c590bbad88653863e8b345702633"
  file: "contracts/Bridge/BaseXVSProxyOFT.sol"
  line: 470
  has: 'require(receivedAmountInUsd <= maxSingleReceiveTransactionLimit, "Single Transaction Limit Exceed");'
  says: "each message is held to a limit in USD"
  for: [what, notes]
- id: limit-day-line
  source: "0x888e317606b4c590bbad88653863e8b345702633"
  file: "contracts/Bridge/BaseXVSProxyOFT.sol"
  line: 481
  has: 'require(receivedInWindow <= maxDailyReceiveLimit, "Daily Transaction Limit Exceed");'
  says: "and each 24 hours to another"
  for: [what, notes]
- id: limit-one
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "chainIdToMaxSingleReceiveTransactionLimit(uint16)(uint256)"
  args: [102]
  is: 102000000000000000000000
  says: "$102,000 a message from BNB Chain"
  for: [what, notes]
- id: limit-day
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "chainIdToMaxDailyReceiveLimit(uint16)(uint256)"
  args: [102]
  is: 1020000000000000000000000
  says: "$1,020,000 a day from BNB Chain"
  for: [what, notes]
- id: price
  call: "0xd2ce3fb018805ef92b8c5976cb31f84b4e295f94"
  fn: "getPrice(address)(uint256)"
  args: ["0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"]
  is: 2257672200000000000
  says: "the oracle's price of XVS, $2.26"
  for: [notes]
- id: not-paused
  call: "0x888e317606b4c590bbad88653863e8b345702633"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: minter-cap
  call: "0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"
  fn: "minterToCap(address)(uint256)"
  args: ["0x888e317606b4c590bbad88653863e8b345702633"]
  is: 1250000000000000000000000
  says: "XVS lets the bridge mint 1,250,000 in all"
  for: [what, notes]
- id: minter-used
  call: "0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a"
  fn: "minterToMintedAmount(address)(uint256)"
  args: ["0x888e317606b4c590bbad88653863e8b345702633"]
  is: 112878368559460000000000
  says: "of which 112,878 are minted, so 1,137,121 are left"
  for: [what, notes]
- id: acm-timelock
  call: "0x230058da2d23eb8836ec5db7037ef7250c56e25e"
  fn: "hasPermission(address,address,string)(bool)"
  args: ["0xd969e79406c35e80750aaae061d402aab9325714", "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96", "setConfig(uint16,uint16,uint256,bytes)"]
  is: true
  says: "the access control manager lets the timelock call setConfig through the admin contract"
  for: [notes]
- id: acm-other
  call: "0x230058da2d23eb8836ec5db7037ef7250c56e25e"
  fn: "hasPermission(address,address,string)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96", "setConfig(uint16,uint16,uint256,bytes)"]
  is: false
  says: "and not another account"
  for: [notes]
- id: via-admin
  call: "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd969e79406c35e80750aaae061d402aab9325714"
  is: "0x"
  says: "called by the timelock, the admin contract passes setConfig on to the bridge"
  for: [justification, action, notes]
- id: via-admin-other
  call: "0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: timelock-delay
  call: "0xd969e79406c35e80750aaae061d402aab9325714"
  fn: "delay()(uint256)"
  is: 172800
  says: "the timelock waits two days"
  for: [notes]
- id: timelock-admin
  call: "0xd969e79406c35e80750aaae061d402aab9325714"
  fn: "admin()(address)"
  is: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  says: "only Venus's governance executor can queue and execute the timelock's calls"
  for: [justification, action, notes]
- id: executor-source
  call: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  fn: "srcChainId()(uint16)"
  is: 102
  says: "it takes proposals from BNB Chain, LayerZero v1 chain 102"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read: six verifier keys, both USD limits, the minter cap, and the path from Venus's governance executor through the timelock to setConfig (checks added); the run mints ten times in a day"
  claims: "486d4386eea1fcb9ac5ab21e09b8303050a52e927f093e365b6080863efbc851"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This contract is the XVS bridge on Ethereum: it mints XVS on a message from BNB Chain, up to $102,000 a message and $1,020,000 a day at its oracle's price. A message counts once four verifiers sign it with ECDSA keys. A quantum attacker with six keys mints that much daily, up to 1,137,121 XVS more.

## Evidence

- [Its code](https://etherscan.io/address/0x888e317606b4c590bbad88653863e8b345702633#code) mints the XVS a delivered message states, within the bridge's limits.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt), test keys in the verifiers' place mint 45,179 XVS a message, ten times in one day: 451,792 XVS, four times the 112,878 that existed.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the bridge checks the sender it trusts for that chain and mints at XVSProxyOFTDest.sol line 81. On the route run, BNB Chain, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA. The bridge prices each message with its oracle and refuses more than $102,000 in one message, or more than $1,020,000 from BNB Chain in 24 hours. XVS lets it mint 1,250,000 in all, of which 112,878 are minted.

Who can change it: 0x9c6c9563, the bridge's admin contract, owns it and passes a call on only for an account its access control manager 0x230058da allows. For setConfig that is the timelock 0xd969e794, which waits two days. It acts for Venus's governance executor 0xd70ffb56, which takes proposals voted on BNB Chain.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 21,645 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x9c6c95632a8fb3a74f2fb4b7ffc50b003c992b96
- Sourcify for 0x888e317606b4c590bbad88653863e8b345702633: verified, name XVSProxyOFTDest
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 451,792 XVS; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
