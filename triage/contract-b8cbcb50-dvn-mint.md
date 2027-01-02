---
id: contract-b8cbcb50-dvn-mint
format: 2
title: "Forged bridge messages mint Staked SuperUSD vault shares with nothing paid in"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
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
  source: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  file: "src/base/Roles/CrossChain/CrossChainTellerWithGenericBridge.sol"
  line: 168
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "in the verified code it runs, a delivered message has the vault mint shares, with nothing paid in"
  for: [what, evidence-1]
- id: "same-code"
  bytecode: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  has: "0381865afa158015611783573d5f803e3d5ffd5b505050506040513d601f19601f820116820180604052508101906117a791906142f9565b86907f0000000000"
  says: "64 bytes of the verified sister's code are in this one; the whole comparison is in the notes"
  for: [evidence-1, notes]
- id: "allow-rule"
  source: "0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8"
  file: "src/base/Roles/CrossChain/Bridges/LayerZero/LayerZeroTeller.sol"
  line: 196
  has: "if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "route-open"
  call: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30340]
  is: [true, true, 1000000]
  says: "messages from Soneium are let in"
  for: [what, notes]
- id: "vault-lets-mint"
  call: "0xaa718b03071601b02bee0ab672fb9f5997b250e7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e", "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "token"
  call: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  fn: "vault()(address)"
  is: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  fn: "name()(string)"
  is: "Staked SuperUSD"
  says: "the vault's name on chain"
  for: [what]
- id: "symbol"
  call: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  fn: "symbol()(string)"
  is: "sSuperUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x139450c2dcef827c9a2a0bb1cb5506260940c9fd"
  fn: "totalSupply()(uint256)"
  is: 7410021735
  says: "the supply here is 7,410 sSuperUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  fn: "peers(uint32)(bytes32)"
  args: [30340]
  is: "0x000000000000000000000000b8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  says: "a sender is set for Soneium, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e", 30340]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Soneium counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b8cbcb5082e38f78f32439818bfd8bb7770cad2e0000000000000000000000000000000000000000000000000000000000007684"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Soneium counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"]
  is: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b8cbcb5082e38f78f32439818bfd8bb7770cad2e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076840000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b8cbcb5082e38f78f32439818bfd8bb7770cad2e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076840000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
  min: 1089
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e"
  fn: "owner()(address)"
  is: "0x8ab8aeef444aee718a275a8325795fe90cf162c4"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/65be5f5cba849a819b12a243902dd924024372dc/message-minters-below-11/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/65be5f5cba849a819b12a243902dd924024372dc/message-minters-below-11/MintersBelow9.t.sol"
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

This contract is the LayerZero teller of the Staked SuperUSD vault: it mints vault shares (sSuperUSD), with nothing paid in, when a message from Soneium says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints shares at will.

## Evidence

- [Its code](https://etherscan.io/address/0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e#code), the same as [a verified sister's](https://etherscan.io/address/0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8#code), has the vault mint shares for whatever a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Soneium through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/65be5f5cba849a819b12a243902dd924024372dc/message-minters-below-11/run-1.txt), test keys in the verifiers' place mint 7,410 sSuperUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then checks the sender it has on file and that the source chain is switched on (LayerZeroTeller.sol line 196), and has the vault mint shares with vault.enter, which takes no asset (CrossChainTellerWithGenericBridge.sol line 168). It has no pause on this path. The route from Soneium is on, and the vault lets this teller mint.

Its code is not verified. It was compared byte by byte with the verified LayerZeroTeller 0x1d43214f: both have 18,054 bytes, and they differ only in one address the constructor wrote (in three places) and the metadata hash. So that source is cited.

Peers are set for 2 chains; the run uses Soneium. Who can change it: 0x8ab8aeef, a key with an EIP-7702 delegation that has sent 1,089 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8ab8aeef444aee718a275a8325795fe90cf162c4
- Sourcify and Etherscan for 0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e: not verified
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
