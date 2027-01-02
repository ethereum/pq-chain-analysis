---
id: wusdoftadapter-80c0a17d-dvn-mint
format: 2
title: "Forged bridge messages mint WUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  name: "WusdOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80c0a17d45049016a02a16d2b77a9003320fb9e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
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
  source: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  file: "contracts/WusdOFTAdapter.sol"
  line: 253
  has: "innerToken.mint(address(this), _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  fn: "token()(address)"
  is: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  fn: "symbol()(string)"
  is: "WUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  fn: "totalSupply()(uint256)"
  is: 589715750674061405030000
  says: "the supply here is 589,715 WUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000ff5fd9d00fab52b197a8e20a01c151026b57559b"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x80c0a17d45049016a02a16d2b77a9003320fb9e0", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000080c0a17d45049016a02a16d2b77a9003320fb9e0000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with two required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x80c0a17d45049016a02a16d2b77a9003320fb9e0"]
  is: "0x731efdc933464ed81bf3ea961e9fdadc62e83bd1"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000080c0a17d45049016a02a16d2b77a9003320fb9e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x731efdc933464ed81bf3ea961e9fdadc62e83bd1"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000080c0a17d45049016a02a16d2b77a9003320fb9e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x731efdc933464ed81bf3ea961e9fdadc62e83bd1"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-sent"
  nonce: "0x731efdc933464ed81bf3ea961e9fdadc62e83bd1"
  min: 38
  says: "transactions it has sent"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the adapter has no owner; its contract-admin role stands in for one"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/999334251f660c0c213ef49e9355a026427f6141/minter-routes-7531/routes.txt"
  says: "every chain with a peer set, the verifiers each needs and their keys, and who can switch them"
  for: [what, evidence-2, justification, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/999334251f660c0c213ef49e9355a026427f6141/minter-routes-7531/lz2routes.py"
  says: "the script that read them"
  for: [notes]
- id: "peers-held"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/999334251f660c0c213ef49e9355a026427f6141/minter-routes-7531/peers.md"
  says: "what each peer on another EVM chain holds of its token"
  for: [notes]
- id: "owner-rule"
  source: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  file: "contracts/WusdOFTAdapter.sol"
  line: 498
  has: "function _checkOwner() internal view virtual override(Ownable, RoleBasedOwnable) onlyRole(CONTRACT_ADMIN_ROLE) {}"
  says: "owner-only settings ask for the contract-admin role"
  for: [notes]
- id: "admin-role-id"
  call: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  fn: "CONTRACT_ADMIN_ROLE()(bytes32)"
  is: "0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016"
  says: "the contract-admin role's id"
  for: [notes]
- id: "admin-role"
  call: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016", "0x731efdc933464ed81bf3ea961e9fdadc62e83bd1"]
  is: true
  says: "the delegate holds that role"
  for: [notes]
- id: "burn"
  source: "0x80c0a17d45049016a02a16d2b77a9003320fb9e0"
  file: "contracts/WusdOFTAdapter.sol"
  line: 233
  has: "innerToken.burn(amountSentLD);"
  says: "what it sends it burns, so it keeps no WUSD locked"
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at WusdOFTAdapter.sol:253; Polygon route 2 DVNs, quorums 2+2=4 keys (Viction, Berachain the same, routes); plain-key delegate (nonce 38, contract-admin role) setConfig passes, others revert"
  claims: "79cf79980f37809fadd0fc93f20b764b078bea372880fcb099bc4704623f8487"
related: []
---

## What happens

This contract is the LayerZero bridge of WUSD: it mints WUSD when a message from Polygon, Viction or Berachain says so. Four forged verifier keys on any route are enough, or one forged key of the delegate, which can switch the verifiers first. Either way a quantum attacker mints WUSD at will.

## Evidence

- [Its code](https://etherscan.io/address/0x80c0a17d45049016a02a16d2b77a9003320fb9e0#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x731efdc933464ed81bf3ea961e9fdadc62e83bd1) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once two verifiers sign it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 589,715 WUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at WusdOFTAdapter.sol line 253.

Peers are set for 3 chains, Polygon, Viction (30196) and Berachain (30362); each asks for the same two verifiers, four keys (routes). The run uses Polygon. Who can change it: 0x731efdc9, the delegate, a plain key that has sent 38 transactions, sets the verifiers (switch; refused from another account). That is one key, fewer than a route's four. The adapter has no owner: its owner-only settings, the senders and the delegate among them, ask for its contract-admin role (owner-rule), which that key holds (admin-role).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 23,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x80c0a17d45049016a02a16d2b77a9003320fb9e0: verified, name WusdOFTAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30109, 30196 and 30362. Each peer is a WUSD adapter like this one that holds no WUSD (peers-held); this one burns what it sends (WusdOFTAdapter.sol line 233).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the delegate's one key, which can switch the verifiers first (#7194).
