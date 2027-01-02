---
id: zerooft-c4d70105-dvn-mint
format: 2
title: "Forged bridge messages mint TEST without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  name: "ZeroOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc4d70105af3904a90649323ef34c8b58fc19634f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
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
  source: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  fn: "symbol()(string)"
  is: "TEST"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  fn: "totalSupply()(uint256)"
  is: 152183000000000000000
  says: "the supply here is 152 TEST"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  fn: "peers(uint32)(bytes32)"
  args: [30165]
  is: "0x0000000000000000000000007a77b4003dc499c82d4a7a7e8ff340ca8308f9eb"
  says: "a sender is set for Zksync, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc4d70105af3904a90649323ef34c8b58fc19634f", 30165]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Zksync counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c4d70105af3904a90649323ef34c8b58fc19634f00000000000000000000000000000000000000000000000000000000000075d5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Zksync counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc4d70105af3904a90649323ef34c8b58fc19634f"]
  is: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c4d70105af3904a90649323ef34c8b58fc19634f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c4d70105af3904a90649323ef34c8b58fc19634f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
  min: 70
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xc4d70105af3904a90649323ef34c8b58fc19634f"
  fn: "owner()(address)"
  is: "0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/MintersBelow33.t.sol"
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

This contract is the LayerZero bridge of TEST: it mints TEST when a message from Zksync says so. The message counts once one verifier has signed it with two ECDSA keys. A quantum attacker who recovers two keys mints TEST at will.

## Evidence

- [Its code](https://etherscan.io/address/0xc4d70105af3904a90649323ef34c8b58fc19634f#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Zksync through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt), test keys in the verifiers' place mint 152 TEST, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

Peers are set for 5 chains; the run uses Zksync. Who can change it: 0x76e49d33, a plain account that has sent 70 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,383 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x76e49d3313014732c5e9a0e4fb3472f8c2e82cd6
- Sourcify for 0xc4d70105af3904a90649323ef34c8b58fc19634f: verified, name ZeroOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
