---
id: peaqoft-1eef2089-dvn-mint
format: 2
title: "Forged bridge messages mint PEAQ without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1eef208926667594e5136e89d0e9dd6907959197"
  name: "PeaqOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1eef208926667594e5136e89d0e9dd6907959197#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close all four of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x1eef208926667594e5136e89d0e9dd6907959197"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  fn: "token()(address)"
  is: "0x1eef208926667594e5136e89d0e9dd6907959197"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  fn: "symbol()(string)"
  is: "PEAQ"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  fn: "totalSupply()(uint256)"
  is: 43664101714689000000000000
  says: "the supply here is 43,664,101 PEAQ"
  for: [evidence-3, notes]
- id: peer
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  fn: "peers(uint32)(bytes32)"
  args: [30302]
  is: "0x000000000000000000000000e4103e80c967f58591a1d7ca443ed7e392fed862"
  says: "a sender is set for peaq, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1eef208926667594e5136e89d0e9dd6907959197", 30302]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from peaq counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001eef208926667594e5136e89d0e9dd6907959197000000000000000000000000000000000000000000000000000000000000765e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from peaq counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1eef208926667594e5136e89d0e9dd6907959197"]
  is: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001eef208926667594e5136e89d0e9dd6907959197000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001eef208926667594e5136e89d0e9dd6907959197000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  fn: "getOwners()(address[])"
  is: ["0x1b46258e8f71fa4b1442e10c9c1457d3db68733a", "0xe4faabca56d7be593ce4f482728568b86b4b217c", "0xf93a332179d5d14b684a120324afea4b4c3a9cc0", "0x233f2398436d5a7568795f9ca1406bd83a754221", "0xa8ed76ac94820d7b151d73e4a121cbc1da6efd5d"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on peaq locks 192.7 million PEAQ and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  fn: "owner()(address)"
  is: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000765e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  is: "0x"
  says: "called by that account, it clears the route to peaq"
  for: [action, notes]
- id: route-close-other
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000765e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x1eef208926667594e5136e89d0e9dd6907959197"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: route-close-30102
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain too"
  for: [action, notes]
- id: route-close-30184
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  is: "0x"
  says: "called by that account, it clears the route to Base too"
  for: [action, notes]
- id: route-close-30168
  call: "0x1eef208926667594e5136e89d0e9dd6907959197"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x96d542e956d1b367ab1a82579f882cc56aededf7"
  is: "0x"
  says: "called by that account, it clears the route to Solana too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to peaq"
  for: [action, notes]
- id: close-all
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/close-all.txt"
  says: "the run on a fork: with every route cleared by the owner, every send and every delivery is refused"
  for: [action, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PEAQ mints at OFT.sol:85; our rerun minted the 43.7M supply again on three test keys and refused one verifier short; the delegate Safe needs three of its five owners."
  claims: "9e07aac97e31a89390856f001069be8beb2d59049d522b2c05b84f0bc4667878"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Routes need 3 (peaq), 4, 4, 6 keys, so three is the minimum and the 3 of 5 owner Safe matches it; all four routes clear from the owner (close-all passes); 192.7M PEAQ locked."
  claims: "a1c2c029a63e848e58785e40b0c18777b0f4de5b75374cf7d6cf3b58d3ad4586"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

PEAQ is a LayerZero token: it mints PEAQ when a message from peaq says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints PEAQ at will, sends it home to peaq, and takes the 192.7 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x1eef208926667594e5136e89d0e9dd6907959197#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from peaq through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 43,664,101 PEAQ. Before, the supply was 43,664,101.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, peaq, that takes two required verifiers, no optional one: 0x589dedbd, 0xa59ba433. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x96d542e9, a Safe that needs 3 of its 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,491 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,738,500: 0x96d542e956d1b367ab1a82579f882cc56aededf7
- Sourcify for 0x1eef208926667594e5136e89d0e9dd6907959197: verified, name PeaqOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 43,664,101 PEAQ; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged PEAQ can go: the contract on peaq locks 192.7 million PEAQ and pays them out when PEAQ is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $3.3 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $0.26 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged PEAQ can also reach peaq through BNB Chain, Base or Solana (ways-home), so all four have to be cleared. 0x96d542e9 can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest PEAQ included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: names the PEAQ locked on peaq that forged PEAQ takes, and the route its team can close (#7391).
- 2027-01-02: the action closes every route (skylenet, #7452).
