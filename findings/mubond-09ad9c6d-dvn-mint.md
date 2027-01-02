---
id: mubond-09ad9c6d-dvn-mint
format: 2
title: "Forged bridge messages mint muBOND without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  name: "MuBOND"
  project: mu-digital
  label:
  code: verified
  code_url: https://etherscan.io/address/0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599#code
  proxy_of: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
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
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  fn: "symbol()(string)"
  is: "muBOND"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  fn: "totalSupply()(uint256)"
  is: 844953954181000000000000
  says: "the supply here is 844,953 muBOND"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  fn: "peers(uint32)(bytes32)"
  args: [30390]
  is: "0x000000000000000000000000f17ee237cb267f7f8311a88e37f823952ea7c1ec"
  says: "a sender is set for Monad, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599", 30390]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Monad counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000009ad9c6dcadcc3ab0b3e107e8e7da69c2eea859900000000000000000000000000000000000000000000000000000000000076b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  says: "a message from Monad counts with three required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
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
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38654142"
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"]
  is: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000009ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  from: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000009ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-key"
  code: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
  min: 62
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner"
  call: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  fn: "owner()(address)"
  is: "0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "upgrade-inherits"
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "contracts/tokens/MuBOND.sol"
  line: 19
  has: "contract MuBOND is OFTBaseUpgradeable {"
  says: "MuBOND inherits OFTBaseUpgradeable"
  for: [notes]
- id: "upgrade-base"
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "contracts/commons/OFTBaseUpgradeable.sol"
  line: 8
  has: "contract OFTBaseUpgradeable is ContractBaseUpgradeable, OFTUpgradeable {"
  says: "OFTBaseUpgradeable inherits ContractBaseUpgradeable"
  for: [notes]
- id: "upgrade-guard"
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "contracts/commons/ContractBaseUpgradeable.sol"
  line: 55
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyUpgradableAdmin {}"
  says: "the upgrade is gated by the AccessManager role, not always reverted"
  for: [notes]
- id: "upgrade-role"
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "contracts/commons/ContractBaseUpgradeable.sol"
  line: 61
  has: "IAccessManager(accessManager).DEFAULT_ADMIN_ROLE(), _msgSender()"
  says: "only an account with the AccessManager's DEFAULT_ADMIN_ROLE may upgrade"
  for: [notes]
- id: "access-manager"
  call: "0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599"
  fn: "accessManager()(address)"
  is: "0xe683fcd4411dde6fc2be16c2512f9109c907b520"
  says: "the proxy names the AccessManager that guards upgrades"
  for: [notes]
- id: "admin-role"
  call: "0xe683fcd4411dde6fc2be16c2512f9109c907b520"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8b5f269f68d42490dee19fc4ab275cdd80940068"]
  is: true
  says: "0x8b5f269f holds DEFAULT_ADMIN_ROLE in the AccessManager"
  for: [notes]
- id: "admin-key"
  code: "0x8b5f269f68d42490dee19fc4ab275cdd80940068"
  is: "empty"
  says: "that admin is a plain key"
  for: [notes]
- id: "admin-sent"
  nonce: "0x8b5f269f68d42490dee19fc4ab275cdd80940068"
  min: 107
  says: "transactions the admin key has sent"
  for: [notes]
- id: "project"
  source: "0xfc4e6d88c2fe012d9611de4accb6463067e92dbd"
  file: "contracts/commons/ContractBaseUpgradeable.sol"
  line: 14
  has: "@author Mu Digital"
  says: "the verified source names Mu Digital as its author"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: the Monad route needs six keys and the owner's one key switches the verifiers; the source shows the upgrade path gated by the AccessManager role."
  claims: "7d5384b980f070a7d83cdb5476acd38c44694092894b0960d728bb953beeba13"
related: []
---

## What happens

This contract is the LayerZero bridge of muBOND: it mints muBOND on a message from Monad. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers one key of its owner, which can switch the verifiers first, or six verifier keys, mints muBOND at will.

## Evidence

- [Its code](https://etherscan.io/address/0xfc4e6d88c2fe012d9611de4accb6463067e92dbd#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Monad through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 844,953 muBOND, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

A sender is set for one chain, Monad; the route counts three required verifiers with quorums 1, 2 and 1, and one of two optional verifiers with quorum 2, six keys. Who can change it: 0x09c6de62, a plain account that has sent 62 transactions, sets the verifiers; one key of it is fewer than the six the route needs.

Upgradeable: MuBOND inherits OFTBaseUpgradeable, whose base ContractBaseUpgradeable overrides _authorizeUpgrade with onlyUpgradableAdmin; the guard checks the AccessManager's DEFAULT_ADMIN_ROLE. The proxy's accessManager() is 0xe683fcd4, an ERC-1967 proxy, and the role is held by the plain key 0x8b5f269f (nonce 107).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 855 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xfc4e6d88c2fe012d9611de4accb6463067e92dbd
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0x09c6de62e1a49abc35c4fa1f451dbfae8e70a620
- Sourcify for 0x09ad9c6dcadcc3ab0b3e107e8e7da69c2eea8599: verified, name ERC1967Proxy
- Sourcify for 0xfc4e6d88c2fe012d9611de4accb6463067e92dbd: verified, name MuBOND
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0x09c6de62 owns this contract and is its delegate, so it can name other verifiers at once (switch); its nonce is 62, so its key is on chain. That is fewer than the six keys the route needs.
- The implementation is upgradeable: its _authorizeUpgrade is gated by the AccessManager's DEFAULT_ADMIN_ROLE, held by the plain key 0x8b5f269f (nonce 107).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: upgradeability read from the source: MuBOND inherits OFTBaseUpgradeable, whose base ContractBaseUpgradeable overrides _authorizeUpgrade with onlyUpgradableAdmin; the AccessManager's DEFAULT_ADMIN_ROLE is held by 0x8b5f269f.
- 2027-01-02: confirmed by a second reader; upgradeability read from source, and the front names the one owner key that can switch the verifiers first (#7535).
