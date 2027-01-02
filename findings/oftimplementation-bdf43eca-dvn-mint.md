---
id: oftimplementation-bdf43eca-dvn-mint
format: 2
title: "Forged bridge messages mint SEI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  name: "OFTImplementation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbdf43ecadc5cef51b7d1772f722e40596bc1788b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x54f565c70322708540b48e427c43973e25419d70"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close all three of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  file: "OFTImplementation.sol"
  line: 3376
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  fn: "token()(address)"
  is: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  fn: "symbol()(string)"
  is: "SEI"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  fn: "totalSupply()(uint256)"
  is: 32530594259690000000000000
  says: "the supply here is 32,530,594 SEI"
  for: [evidence-3, notes]
- id: peer
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  fn: "peers(uint32)(bytes32)"
  args: [30280]
  is: "0x000000000000000000000000bdf43ecadc5cef51b7d1772f722e40596bc1788b"
  says: "a sender is set for Sei, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbdf43ecadc5cef51b7d1772f722e40596bc1788b", 30280]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Sei counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bdf43ecadc5cef51b7d1772f722e40596bc1788b0000000000000000000000000000000000000000000000000000000000007648"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sei counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"]
  is: "0x54f565c70322708540b48e427c43973e25419d70"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bdf43ecadc5cef51b7d1772f722e40596bc1788b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x54f565c70322708540b48e427c43973e25419d70"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bdf43ecadc5cef51b7d1772f722e40596bc1788b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x54f565c70322708540b48e427c43973e25419d70"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs this many signatures"
  for: [what, notes]
- id: delegate-owners
  call: "0x54f565c70322708540b48e427c43973e25419d70"
  fn: "getOwners()(address[])"
  is: ["0xb97f3c70130ece333c6bae1da146b578c830bef1", "0xd69274e7d33844117dd548170ce57b9daa9e5966", "0x7ac4e5103f9b87cb10be1a02a3e08de8436f3949"]
  says: "the Safe's owners"
  for: [what, notes]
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
  says: "the contract on Sei locks 41.8 million SEI and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  fn: "owner()(address)"
  is: "0x54f565c70322708540b48e427c43973e25419d70"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076480000000000000000000000000000000000000000000000000000000000000000"
  from: "0x54f565c70322708540b48e427c43973e25419d70"
  is: "0x"
  says: "called by that account, it clears the route to Sei"
  for: [action, notes]
- id: route-close-other
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076480000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  file: "OFTImplementation.sol"
  line: 2020
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: delegate-owner-1
  code: "0xb97f3c70130ece333c6bae1da146b578c830bef1"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0xd69274e7d33844117dd548170ce57b9daa9e5966"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: route-close-30168
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x54f565c70322708540b48e427c43973e25419d70"
  is: "0x"
  says: "called by that account, it clears the route to Solana too"
  for: [action, notes]
- id: route-close-30367
  call: "0xbdf43ecadc5cef51b7d1772f722e40596bc1788b"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x54f565c70322708540b48e427c43973e25419d70"
  is: "0x"
  says: "called by that account, it clears the route to HyperEVM too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to Sei"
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
  note: "tools/verify_card.py, another model, from --prepare: SEI mints at line 3376; our rerun minted the 32.5M supply again on four test keys and refused one verifier short; the delegate Safe is 2 of 3 plain keys, no module or guard."
  claims: "f3a6a13878a20046c18e61294e72cf05485b53cd96daafaf87a11b92f7dca068"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All three routes (Solana, Sei, HyperEVM) need 4 keys; run mints with them, one short refused; delegate = owner Safe 2-of-3 (plain keys), switch works, stranger refused; closing all matches close-all."
  claims: "96119f7b68f1805f16bbeca52243e7c8402abc99182ba8a2a47fb67027cf6e45"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

SEI is a LayerZero token: it mints SEI when a message from Sei says so. It counts once three verifiers sign it with ECDSA keys. With four keys, or two of the Safe that can first switch the verifiers, a quantum attacker mints SEI at will, sends it home to Sei, and takes the 41.8 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xbdf43ecadc5cef51b7d1772f722e40596bc1788b#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sei through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 32,530,594 SEI. Before, the supply was 32,530,594.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTImplementation.sol line 3376. On the route run, Sei, that takes three required verifiers, no optional one: 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x54f565c7, a Safe that needs 2 of its 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,524 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x54f565c70322708540b48e427c43973e25419d70
- Sourcify for 0xbdf43ecadc5cef51b7d1772f722e40596bc1788b: verified, name OFTImplementation
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 32,530,594 SEI; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged SEI can go: the contract on Sei locks 41.8 million SEI and pays them out when SEI is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $1.2 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $4 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged SEI can also reach Sei through Solana or HyperEVM (ways-home), so all three have to be cleared. 0x54f565c7 can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest SEI included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: names the SEI locked on Sei that forged SEI takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
- 2027-01-02: the action closes every route (skylenet, #7452).
