---
id: apeusd-a2235d05-dvn-mint
format: 2
title: "Forged bridge messages mint ApeUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  name: "ApeUSD"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2235d059f80e176d931ef76b6c51953eb3fbef4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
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
  source: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "symbol()(string)"
  is: "ApeUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "totalSupply()(uint256)"
  is: 9171058089321657610
  says: "the supply here is 9.171 ApeUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef4"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa2235d059f80e176d931ef76b6c51953eb3fbef4", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef4000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa2235d059f80e176d931ef76b6c51953eb3fbef4"]
  is: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "delegate-threshold"
  call: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 7 owners"
  for: [what, notes]
- id: "safe-owners"
  call: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  fn: "getOwners()(address[])"
  is: ["0x9e565777b9fd8659d700806794939f329bae02cc", "0xd125c9222160c308edc5cf642573ca8a14d9d33c", "0xd898e921cc7c566f075235d2308a3468d8613c45", "0x74ed145adb104cf0c742b7d7df60240cd6239005", "0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4", "0x6c447467fed500eea91309c0b0c302aa9763412d", "0xbd898bec87eb10898676e593c2dddd680b00f9f5"]
  says: "the Safe's seven owners"
  for: [what, notes]
- id: "owner-sent-9e56"
  nonce: "0x9e565777b9fd8659d700806794939f329bae02cc"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-d125"
  nonce: "0xd125c9222160c308edc5cf642573ca8a14d9d33c"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-74ed"
  nonce: "0x74ed145adb104cf0c742b7d7df60240cd6239005"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-e2d8"
  nonce: "0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-bd89"
  nonce: "0xbd898bec87eb10898676e593c2dddd680b00f9f5"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "owner()(address)"
  is: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "self-token"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "token()(address)"
  is: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what, notes]
- id: "peer-30312"
  call: "0xa2235d059f80e176d931ef76b6c51953eb3fbef4"
  fn: "peers(uint32)(bytes32)"
  args: [30312]
  is: "0x000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef4"
  says: "a sender is set for Ape Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30312"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa2235d059f80e176d931ef76b6c51953eb3fbef4", 30312]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Ape Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-30312"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a2235d059f80e176d931ef76b6c51953eb3fbef40000000000000000000000000000000000000000000000000000000000007668"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Ape Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: Both routes need five verifier keys; the 4-of-7 Safe's setConfig passes from the Safe and is refused from another, and five owners have sent transactions."
  claims: "9826a4c93c95cef58846a8e6914bfdb561ece12c76fe3e833e6401de7b5398a0"
related: []
---

## What happens

ApeUSD is a LayerZero token: it mints ApeUSD when a message from Arbitrum or Ape Chain says so. The weakest route needs five forged verifier keys; fewer, four keys of the Safe that sets them, can switch the verifiers first and mint at will.

## Evidence

- [Its code](https://etherscan.io/address/0xa2235d059f80e176d931ef76b6c51953eb3fbef4#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum or Ape Chain through once three verifiers' quorums sign it: five keys.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 10.607 ApeUSD, more than the 9.171 supply here; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains: Arbitrum and Ape Chain. Both routes take the same three required verifiers, 0x38027580 (2 signers), 0x589dedbd (2) and 0xa4fe5a5b (1): five keys. The weakest path is the owner, the Safe 0x4e56652b with 4 of 7 owners: four keys switch the verifiers first, and the endpoint's setConfig call passes from the Safe and is refused from another account.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,664 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4
- Sourcify for 0xa2235d059f80e176d931ef76b6c51953eb3fbef4: verified, name ApeUSD
- Both routes read at block 26,740,000: Arbitrum and Ape Chain, each three required verifiers (2, 2 and 1 keys), five keys; the table lists every route and the delegate's keys.
- Weakest path: the Safe needs 4 of its 7 owners; five of them have sent transactions (nonces 7, 6, 33, 23 and 21).
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted 10.607 ApeUSD, more than the 9.171 supply the token reports; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front and checks corrected for the census's front rule (#7194): five verifier keys on either route, or four keys of the Safe that can switch the verifiers first; the run minted 10.607 ApeUSD, not the 9.171 supply.
