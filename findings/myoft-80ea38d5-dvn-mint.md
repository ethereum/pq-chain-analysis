---
id: myoft-80ea38d5-dvn-mint
format: 2
title: "Forged bridge messages mint ONYX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80ea38d56e262457d73c0d8dfe027ae8925821e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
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
  source: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  fn: "symbol()(string)"
  is: "ONYX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  fn: "totalSupply()(uint256)"
  is: 797528854148000000000000
  says: "the supply here is 797,528 ONYX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000008a8d85ff9a691ed26c9e9d876dff51f8e61fcf78"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x80ea38d56e262457d73c0d8dfe027ae8925821e2", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000080ea38d56e262457d73c0d8dfe027ae8925821e200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x80ea38d56e262457d73c0d8dfe027ae8925821e2"]
  is: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000080ea38d56e262457d73c0d8dfe027ae8925821e2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000080ea38d56e262457d73c0d8dfe027ae8925821e2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-sent"
  nonce: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
  min: 51
  says: "transactions it has sent"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0x80ea38d56e262457d73c0d8dfe027ae8925821e2"
  fn: "owner()(address)"
  is: "0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/MintersBelow27.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/routes.txt"
  says: "every chain with a peer set, the verifiers each needs and their keys, and who can switch them"
  for: [what, evidence-2, justification, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/lz2routes.py"
  says: "the script that read them"
  for: [notes]
- id: "peers-held"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/peers.md"
  says: "what each peer on another EVM chain holds of its token"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 2 keys on Base, or the delegate's one plain key (nonce check); switch passes from it, refused elsewhere; Initia peer unread, stated gap"
  claims: "0b16e1c20607deaa08faca31e34cbdaf4d2e57bc3098bf10e6acc0e620bb18c1"
related: []
---

## What happens

This contract is the LayerZero bridge of ONYX: it mints ONYX when a message from Base or Initia says so. Two forged verifier keys on the route from Base are enough, or one forged key of the delegate, which can switch the verifiers first. Either way a quantum attacker mints ONYX at will.

## Evidence

- [Its code](https://etherscan.io/address/0x80ea38d56e262457d73c0d8dfe027ae8925821e2#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once one verifier signs it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 797,528 ONYX, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains: Base, whose one verifier needs two keys, and Initia (30326), whose two need three (routes). The run uses Base. Who can change it: 0x4dff76c3, the delegate and owner, a plain key that has sent 51 transactions, sets the verifiers (switch; refused from another account). That is one key, fewer than the weakest route's two.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,538 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4dff76c3eb3617b3ce5fcdcebeaaf432a5d5a187
- Sourcify for 0x80ea38d56e262457d73c0d8dfe027ae8925821e2: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30184 and 30326. The Base peer burns and mints and holds no ONYX (peers-held).
- Not read, a gap: the peer on Initia, which is not an EVM chain. Nothing was minted here at deployment, so ONYX's originals may be there; whether that end locks ONYX that a message from here releases is not known. Nothing else on the card depends on it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the delegate's one key (#7194).
