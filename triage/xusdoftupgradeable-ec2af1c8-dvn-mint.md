---
id: xusdoftupgradeable-ec2af1c8-dvn-mint
format: 2
title: "Forged bridge messages mint USDm without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  name: "xUSDOFTUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec2af1c8b110a61fd9c3fa6a554a031ca9943926#code
  proxy_of: "0x61e6eb7f9e36d27db1da7df55b898122b9145de2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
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
  source: "0x61e6eb7f9e36d27db1da7df55b898122b9145de2"
  file: "lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  fn: "symbol()(string)"
  is: "USDm"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  fn: "totalSupply()(uint256)"
  is: 1438933987138600000000
  says: "the supply here is 1,438 USDm"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  fn: "peers(uint32)(bytes32)"
  args: [30398]
  is: "0x000000000000000000000000fafddbb3fc7688494971a79cc65dca3ef82079e7"
  says: "a sender is set for MegaETH, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xec2af1c8b110a61fd9c3fa6a554a031ca9943926", 30398]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from MegaETH counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ec2af1c8b110a61fd9c3fa6a554a031ca994392600000000000000000000000000000000000000000000000000000000000076be"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from MegaETH counts with two required verifiers, and two of 3 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-8bd47cbd"
  call: "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"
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
- id: "quorum-394fe818"
  call: "0x394fe81886baf6e2d5bee37ffa24b07133c320c6"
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
  args: ["0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"]
  is: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ec2af1c8b110a61fd9c3fa6a554a031ca9943926000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076be0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ec2af1c8b110a61fd9c3fa6a554a031ca9943926000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076be0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-delay"
  call: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "it is a timelock: a change it makes waits at least a day"
  for: [notes]
- id: "owner"
  call: "0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"
  fn: "owner()(address)"
  is: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of USDm: it mints USDm when a message from MegaETH says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys mints USDm at will.

## Evidence

- [Its code](https://etherscan.io/address/0x61e6eb7f9e36d27db1da7df55b898122b9145de2#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from MegaETH through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1,438 USDm, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

A sender is set for one chain; the run uses MegaETH. Who can change it: 0xbcfc599b, a timelock whose changes wait at least a day, sets the verifiers. Its own `_credit` only sends a blacklisted receiver's amount to a rescue address, then mints through the library's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 141 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x61e6eb7f9e36d27db1da7df55b898122b9145de2
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0xbcfc599bcf30063b5d371a95af7b17c07b95c178
- the verified source of 0x61e6eb7f9e36d27db1da7df55b898122b9145de2 can upgrade: _authorizeUpgrade in xUSDOFTUpgradeable does not always revert
- Sourcify for 0xec2af1c8b110a61fd9c3fa6a554a031ca9943926: verified, name ParkERC1967Proxy
- Etherscan for 0x61e6eb7f9e36d27db1da7df55b898122b9145de2: verified, name xUSDOFTUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
