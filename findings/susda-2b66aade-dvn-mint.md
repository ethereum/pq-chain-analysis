---
id: susda-2b66aade-dvn-mint
format: 2
title: "Forged bridge messages mint sUSDa without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  name: "sUSDa"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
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
  source: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  fn: "symbol()(string)"
  is: "sUSDa"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  fn: "totalSupply()(uint256)"
  is: 515782097389946297577714
  says: "the supply here is 515,782 sUSDa"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x0000000000000000000000002840f9d9f96321435ab0f977e7fdbf32ea8b304f"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002b66aade1e9c062ff411bd47c44e0ad696d43bd9000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
  fn: "quorum()(uint64)"
  is: 2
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
  args: ["0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"]
  is: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002b66aade1e9c062ff411bd47c44e0ad696d43bd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002b66aade1e9c062ff411bd47c44e0ad696d43bd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-threshold"
  call: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 6 owners"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  fn: "owner()(address)"
  is: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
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
- id: "peer-weak"
  call: "0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9"
  fn: "peers(uint32)(bytes32)"
  args: [30290]
  is: "0x0000000000000000000000005d5c8aec46661f029a5136a4411c73647a5714a7"
  says: "a sender is set for Taiko"
  for: [what, evidence-2, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9", 30290]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Taiko counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002b66aade1e9c062ff411bd47c44e0ad696d43bd90000000000000000000000000000000000000000000000000000000000007652"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Taiko counts with two required verifiers, 0x589dedbd and 0xa59ba433, no optional one"
  for: [what, evidence-2, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; weakest routes 3 keys (Taiko and four others); the Safe that switches, refused elsewhere, needs more; Corn and Botanix peers unread, stated gap"
  claims: "a3bef30d7aad5d2a21894178848745e3b902230f0d6da151e504fb2a56090e5e"
related: []
---

## What happens

This contract is the LayerZero bridge of sUSDa: it mints sUSDa when a message from one of 19 chains says so. Three forged verifier keys on the route from Taiko, Zircuit, Morph, Movement or Berachain are enough. A quantum attacker who recovers them mints sUSDa at will.

## Evidence

- [Its code](https://etherscan.io/address/0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Taiko through once two verifiers have signed it; from Avalanche it asks for three.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 515,782 sUSDa, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 19 chains. The weakest five, Taiko (30290), Zircuit (30303), Morph (30322), Movement (30325) and Berachain (30362), ask for two verifiers, three keys (routes; peer-weak, verifiers-weak). The run uses Avalanche, which asks for five. Who can change it: 0xdfb1b1c0, a Safe that needs 5 of 6 owners, sets the verifiers (switch; refused from another account): more keys than the weakest route's three.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 15,057 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9
- Sourcify for 0x2b66aade1e9c062ff411bd47c44e0ad696d43bd9: verified, name sUSDa
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 19 chains. Every EVM peer that answered burns and mints and holds no sUSDa (peers-held; Zircuit in home.txt of the same record).
- Not read, a gap: the peers on Corn (30331) and Botanix (30376), for which no public RPC or explorer answered, so whether either locks sUSDa is not known; and the peer on Movement, which is not an EVM chain. Nothing else on the card depends on them.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the weakest routes' three keys (#7194).
