---
id: oadapter-ffc10029-dvn-mint
format: 2
title: "Forged bridge messages mint CHIP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  name: "OAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffc1002994b1e9a744036d0abdaefe8356b7cf4e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close both of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  file: "src/omnichain/OAdapter.sol"
  line: 80
  has: '_token.mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: token
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  fn: "token()(address)"
  is: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  says: "the token this adapter mints"
  for: [what]
- id: symbol
  call: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  fn: "symbol()(string)"
  is: "CHIP"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  fn: "totalSupply()(uint256)"
  is: 8742072881764000000000000
  says: "the supply here is 8,742,072 CHIP"
  for: [evidence-3, notes]
- id: peer
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000ffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xffc1002994b1e9a744036d0abdaefe8356b7cf4e", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ffc1002994b1e9a744036d0abdaefe8356b7cf4e000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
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
  args: ["0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"]
  is: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ffc1002994b1e9a744036d0abdaefe8356b7cf4e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ffc1002994b1e9a744036d0abdaefe8356b7cf4e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs this many signatures"
  for: [what, notes]
- id: delegate-owners
  call: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  fn: "getOwners()(address[])"
  is: ["0xe982b3f68981efea221f5b4f843757ded2c0a69c", "0x986868c921075f31514015e6ecdbb4a6526579b2", "0xd1affe275f09cd11bfdf38f3c9b85c016f47b75e"]
  says: "the Safe's owners"
  for: [what, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: not-paused
  call: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  fn: "paused()(bool)"
  is: false
  says: "CHIP is not paused, so its mint runs"
  for: [what, notes]
- id: mint-guards
  source: "0xc233a56556d09ddead0a6c74b19b8403caaae010"
  file: "src/omnichain/OToken.sol"
  line: 117
  has: ') external whenNotPaused onlyOAdapter nonReentrant {'
  says: "CHIP mints only when not paused and only for its adapter"
  for: [what, notes]
- id: adapter-only
  source: "0xc233a56556d09ddead0a6c74b19b8403caaae010"
  file: "src/omnichain/OToken.sol"
  line: 103
  has: 'require(msg.sender == _oAdapter, "Not authorized");'
  says: "the adapter is an immutable set at deployment"
  for: [notes]
- id: adapter-in-code
  bytecode: "0xc233a56556d09ddead0a6c74b19b8403caaae010"
  has: "ffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  says: "CHIP's implementation holds this adapter's address in its code"
  for: [what, notes]
- id: adapter-mints
  call: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"
  from: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  is: "0x"
  says: "CHIP mints when this adapter asks"
  for: [what, notes]
- id: other-refused
  call: "0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Not authorized"
  says: "and refuses another account"
  for: [notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on Arbitrum locks 117.4 million CHIP and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  fn: "owner()(address)"
  is: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  is: "0x"
  says: "called by that account, it clears the route to Arbitrum"
  for: [action, notes]
- id: route-close-other
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  file: "lib/LayerZero-v2/packages/layerzero-v2/evm/oapp/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: send-limit
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  fn: "rateLimits(uint32)(uint256,uint256,uint256,uint256)"
  args: [30110]
  is: [19659327587000000000000, 1797371483, 50000000000000000000000000, 3600]
  says: "at most 50 million CHIP an hour leave for Arbitrum"
  for: [what, notes]
- id: delegate-owner-1
  code: "0xe982b3f68981efea221f5b4f843757ded2c0a69c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x986868c921075f31514015e6ecdbb4a6526579b2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0xd1affe275f09cd11bfdf38f3c9b85c016f47b75e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: route-close-30184
  call: "0xffc1002994b1e9a744036d0abdaefe8356b7cf4e"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  is: "0x"
  says: "called by that account, it clears the route to Base too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to Arbitrum"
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gap closed: not-paused (false), mint-guards and adapter-only (OToken.sol 117, 103), adapter-in-code and adapter-mints (adapter's mint runs; other-refused) read CHIP's guards; MEDIUM and usd 0 hold."
  claims: "c656c8940a3938dacc1edc5967c846238022b418421bbe21b8dda096d853ca70"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both routes (Arbitrum, Base) need 4 keys (2+1+1); run mints with them, one short refused; delegate = owner Safe 3-of-3 (plain keys), switch works, stranger refused; closing both matches close-all."
  claims: "fe2aab4a74cc0ec0c064b0a8eb0a2c3bf32724f691db813779f002ca9efc8c57"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero bridge mints CHIP on messages from Arbitrum. One counts once three verifiers sign it with ECDSA keys. With four keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints CHIP, sends it home to Arbitrum, and takes the 117.4 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xffc1002994b1e9a744036d0abdaefe8356b7cf4e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 8,742,072 CHIP. Before, the supply was 8,742,072.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at OAdapter.sol line 80. On the route run, Arbitrum, that takes three required verifiers, no optional one: 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x5f0bc72f, a Safe that needs 3 of its 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 10,200 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x5f0bc72fb5952b2f3f2e11404398ed507b25841f
- Sourcify for 0xffc1002994b1e9a744036d0abdaefe8356b7cf4e: verified, name OAdapter
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 8,742,072 CHIP; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- CHIP's `mint` runs only while the token is not paused and only for its adapter, an immutable in implementation 0xc233a565 that names this adapter; CHIP is not paused at the block.
- Where forged CHIP can go: the contract on Arbitrum locks 117.4 million CHIP and pays them out when CHIP is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- Limit: at most 50 million CHIP an hour can leave for Arbitrum (send-limit). Taking all of it needs three rounds.
- What it is worth: about $2.4 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $1.2 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged CHIP can also reach Arbitrum through Base (ways-home), so both have to be cleared. 0x5f0bc72f can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest CHIP included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: pause guard and the census reader's points of #6707 checked and added (#6695).
- 2027-01-02: names the CHIP locked on Arbitrum that forged CHIP takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
- 2027-01-02: the action closes every route (skylenet, #7452).
