---
id: aspidalimiteroftadapterupgradeable-012eade4-dvn-mint
format: 2
title: "Forged bridge messages mint aETH without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  name: "AspidaLimiterOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x012eade4c69d81e7064fc5766c5b86dd954c96ea#code
  proxy_of: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xff39f76ebde476343a60fb19501d8fef982c87a6"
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
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 79
  has: "IAspidaERC20(address(innerToken)).mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "limit-rule"
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 74
  has: "whenNotPaused checkLimit(_amountLD)"
  says: "a mint must be within the limit, and the adapter not paused"
  for: [what, notes]
- id: "limit"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "limit()(uint256)"
  is: 500000000000000000000
  says: "the limit is 500 aETH"
  for: [what, notes]
- id: "used"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "usedAmount()(uint256)"
  is: 348990000000000000
  says: "0.349 aETH of it is used, so 499.65 aETH can still be minted"
  for: [what, notes]
- id: "not-paused"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "paused()(bool)"
  is: false
  says: "the adapter is not paused"
  for: [notes]
- id: "limit-setter"
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 33
  has: "function _setLimit(uint256 _limit) external onlyOwner {"
  says: "the owner can change the limit"
  for: [notes]
- id: "token"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "token()(address)"
  is: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  fn: "symbol()(string)"
  is: "aETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  fn: "totalSupply()(uint256)"
  is: 1155633410075183285
  says: "the supply here is 1 aETH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000005f898dc62d699ecbed578e4a9bef46009ea8424b"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x012eade4c69d81e7064fc5766c5b86dd954c96ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0x012eade4c69d81e7064fc5766c5b86dd954c96ea"]
  is: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "owner()(address)"
  is: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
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

This contract is the LayerZero bridge of aETH: it mints aETH when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints up to 499.65 aETH, what is left of a 500 aETH limit that the owner can raise.

## Evidence

- [Its code](https://etherscan.io/address/0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1 aETH, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at AspidaLimiterOFTAdapter.sol line 79, once the adapter is not paused and the mint fits in the limit (line 74). The limit is 500 aETH, 0.349 aETH of it used; the owner sets it (line 33).

Peers are set for 5 chains; the run uses BNB Chain. Who can change it: 0xec852538, a Safe that needs 3 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6
- EIP-1967 admin slot at block 26,740,000: 0xff39f76ebde476343a60fb19501d8fef982c87a6
- Sourcify for 0x012eade4c69d81e7064fc5766c5b86dd954c96ea: verified, name TransparentUpgradeableProxy
- Sourcify for 0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6: verified, name AspidaLimiterOFTAdapterUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
