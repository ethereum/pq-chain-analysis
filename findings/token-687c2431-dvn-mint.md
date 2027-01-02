---
id: token-687c2431-dvn-mint
format: 2
title: "Forged bridge messages mint DUCAT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  name: "Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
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
  source: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  file: "Token.sol"
  line: 8232
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  fn: "symbol()(string)"
  is: "DUCAT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  fn: "totalSupply()(uint256)"
  is: 989400000000000000000000000000
  says: "the supply here is 989,400,000,000 DUCAT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000687c24313c5f7b04fc4cca2764ac0f3e1d792e2a0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"]
  is: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000687c24313c5f7b04fc4cca2764ac0f3e1d792e2a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000687c24313c5f7b04fc4cca2764ac0f3e1d792e2a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  fn: "owner()(address)"
  is: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/MintersBelow25.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/README.md"
  says: "the other end of every open route mints and burns; none locks DUCAT"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/home.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "dao-impl"
  storage: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000052af16664155608b845be18aa29620ebf6ea2d3a"
  says: "the delegate is a proxy of an Aragon DAO"
  for: [what, evidence-2, notes]
- id: "dao-execute"
  call: "0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88"
  fn: "hasPermission(address,address,bytes32,bytes)(bool)"
  args: ["0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88", "0xc53f06743abc6ca65fe28afdee5e604f905f0631", "0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d", "0x"]
  is: true
  says: "its token-voting plugin may make the DAO act"
  for: [what, evidence-2, notes]
- id: "plugin-token"
  call: "0xc53f06743abc6ca65fe28afdee5e604f905f0631"
  fn: "getVotingToken()(address)"
  is: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  says: "the plugin counts votes in this token"
  for: [what, evidence-2, notes]
- id: "plugin-support"
  call: "0xc53f06743abc6ca65fe28afdee5e604f905f0631"
  fn: "supportThreshold()(uint32)"
  is: 800000
  says: "a proposal passes with 80% of the votes cast"
  for: [notes]
- id: "plugin-duration"
  call: "0xc53f06743abc6ca65fe28afdee5e604f905f0631"
  fn: "minDuration()(uint64)"
  is: 172800
  says: "a vote lasts at least two days"
  for: [notes]
- id: "holder-votes"
  call: "0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a"
  fn: "getVotes(address)(uint256)"
  args: ["0x2b41a8a63a6c998759b460ec0dd4e60345585f6f"]
  is: 19409176010000000000000000000
  says: "votes this holder has delegated to itself: 19,409,176,010 DUCAT"
  for: [what, evidence-2, notes]
- id: "holder-key"
  code: "0x2b41a8a63a6c998759b460ec0dd4e60345585f6f"
  is: "empty"
  says: "the holder is a plain key"
  for: [what, evidence-2, notes]
- id: "holder-sent"
  nonce: "0x2b41a8a63a6c998759b460ec0dd4e60345585f6f"
  min: 73
  says: "transactions it has sent, so its key has signed"
  for: [what, evidence-2, notes]
- id: "delegates"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/delegates.txt"
  says: "every change of delegated votes up to the block: this holder has them all but dust"
  for: [what, notes]
- id: "run-vote"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/run-vote.txt"
  says: "on a fork: the holder votes in a new verifier, the DAO sets it two days later, and it alone passes a message that mints"
  for: [what, evidence-2, justification, action, notes]
- id: "run-vote-test"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/Weak7526.t.sol"
  says: "the test that made it"
  for: [notes]
- id: "plugin-turnout"
  call: "0xc53f06743abc6ca65fe28afdee5e604f905f0631"
  fn: "minParticipation()(uint32)"
  is: 0
  says: "a proposal needs no minimum turnout"
  for: [notes]
- id: "plugin-proposer"
  call: "0xc53f06743abc6ca65fe28afdee5e604f905f0631"
  fn: "minProposerVotingPower()(uint256)"
  is: 250000000000000000000000000
  says: "proposing takes 250 million DUCAT of voting power"
  for: [notes]
- id: "dead-verifier"
  source: "0x747c741496a507e4b404b50463e691a8d692f6ac"
  file: "contracts/uln/dvn/DeadDVN.sol"
  lines: [7, 13]
  has: "revert(ERROR_NOT_ALLOWED);"
  says: "the verifier the Tron route requires is LayerZero's DeadDVN, which refuses every job"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Six keys on BNB and Polygon (2+2+1+1); DAO switch passes, other reverts; plugin has EXECUTE_PERMISSION, minParticipation 0; Vote7526: holder 0x2b41a8a6 alone proposes, executes after 2 days, mints"
  claims: "d8426e0ff07ca46513860d1fd5644a013a92351192f5adae95bc18a79c77ec71"
related: []
---

## What happens

This LayerZero bridge mints DUCAT when a message from BNB Chain or Polygon says so. Six forged verifier keys on each route are enough, or one forged key of the holder whose votes alone let the token's DAO switch the verifiers, two days later. Either way a quantum attacker mints DUCAT at will.

## Evidence

- [Its code](https://etherscan.io/address/0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a#code) mints whatever amount a delivered message states.
- [One holder's plain key](https://etherscan.io/address/0x2b41a8a63a6c998759b460ec0dd4e60345585f6f) can pass a vote of [the token's DAO](https://etherscan.io/address/0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88), which may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 989,400,000,000 DUCAT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at Token.sol line 8232.

Routes and the fewest keys each needs (routes): BNB Chain and Polygon: six keys. Blocked: Tron, whose required verifier is LayerZero's DeadDVN 0x747c7414, which refuses every job (dead-verifier). Who can change it: 0x37e810fe, an Aragon DAO behind a proxy (dao-impl), sets the verifiers (switch; refused from another account). It acts when its token-voting plugin 0xc53f0674 lets it (dao-execute), which counts delegated votes in DUCAT itself (plugin-token): 80% of the votes cast, no minimum turnout, at least two days, and 250 million DUCAT to propose (plugin-support, plugin-turnout, plugin-duration, plugin-proposer). One holder, 0x2b41a8a6, a plain key that has sent 73 transactions, has all the delegated votes but dust (holder-votes, holder-key, holder-sent, delegates), so its vote alone passes a switch (run-vote).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 19,643 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x37e810fed09cd86e9bbe8a38dd9ee0bc57282d88
- Sourcify for 0x687c24313c5f7b04fc4cca2764ac0f3e1d792e2a: verified, name Token
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 6, through BNB Chain and Polygon; the switch: one key, the holder's, with a two-day wait.
- Runs: BNB Chain (run), and the holder's vote (run-vote). Not run: a pause by the team.
- The other end of every open route is the token itself or a contract that mints and burns; none locks DUCAT (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
