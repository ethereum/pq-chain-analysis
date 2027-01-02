---
id: contract-7488b23f-dvn-mint
format: 2
title: "Forged bridge messages mint nAXI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7488b23f4c26b44eef2e0766896be47443e86d79"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7488b23f4c26b44eef2e0766896be47443e86d79#code
  proxy_of: "0x8849b9e38748b4c58c3f088e3c126b6363c126f6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc00c10108ef04b94974a655ab93bdc949eda76e1"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x8849b9e38748b4c58c3f088e3c126b6363c126f6"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7488b23f4c26b44eef2e0766896be47443e86d79"
  fn: "symbol()(string)"
  is: "nAXI"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7488b23f4c26b44eef2e0766896be47443e86d79"
  fn: "totalSupply()(uint256)"
  is: 2078329
  says: "the supply here is 2.078 nAXI"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7488b23f4c26b44eef2e0766896be47443e86d79"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x0000000000000000000000007488b23f4c26b44eef2e0766896be47443e86d79"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7488b23f4c26b44eef2e0766896be47443e86d79", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007488b23f4c26b44eef2e0766896be47443e86d7900000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with three required verifiers, no optional one"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7488b23f4c26b44eef2e0766896be47443e86d79"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007488b23f4c26b44eef2e0766896be47443e86d79000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007488b23f4c26b44eef2e0766896be47443e86d79000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x7488b23f4c26b44eef2e0766896be47443e86d79"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the six owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt"
  says: "the run on a fork: a call from that Safe names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/Five7467.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "redeem-open"
  call: "0xcafb95a75376ab336426a599109f4e7564e76f31"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xe154b281bd9ef3bd94df2364799d0b22b1d4ebd0", "0x77a84317"]
  is: true
  says: "anyone may redeem nAXI at once at the vault 0xe154b281"
  for: [what, whose, notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7488b23f4c26b44eef2e0766896be47443e86d79"]
  is: 2202684
  says: "2.20 USDC are there to pay holders who redeem"
  for: [what, whose, notes]
- id: "redeem-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/naxi-redeem.txt"
  says: "a redemption of 1.98 nAXI pays 2.17 USDC from this contract; more than it holds is refused"
  for: [what, whose, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One route (Plume): three verifiers, five keys; the Safe (3 of 6 plain keys) switches them, run on a fork. Anyone may redeem nAXI for the 2.20 USDC held here, so whose is users. Code is a Similar Match only."
  claims: "a6eac62ebe75f352ef9039218336d1deab043fd9fd16ba6b84155a6f97ace72d"
related: []
---

## What happens

This LayerZero bridge mints nAXI when a message from Plume says so. Five forged verifier keys are enough, or three of the Safe that can switch the verifiers first. Forged nAXI can be redeemed here for the 2.20 USDC set aside for holders.

## Evidence

- [Its code](https://etherscan.io/address/0x8849b9e38748b4c58c3f088e3c126b6363c126f6#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0xa08a0dc480bd60d1d56c8eec6c722125eafea982) that needs three owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume through once three have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt), a call from that Safe names another verifier, which mints 10,000 nAXI. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Routes and the fewest keys each needs: Plume: three verifiers, five keys. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x8849b9e38748b4c58c3f088e3c126b6363c126f6
- EIP-1967 admin slot at block 26,740,000: 0xc00c10108ef04b94974a655ab93bdc949eda76e1
- Sourcify and Etherscan (a Similar Match only) for 0x7488b23f4c26b44eef2e0766896be47443e86d79: not verified; Etherscan shows only a Similar Match of 0x0342ee795e7864319fb8d48651b47febf1163c34, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x8849b9e38748b4c58c3f088e3c126b6363c126f6: not verified; Etherscan shows only a Similar Match of 0xd482c9232d9df58d4331033ef9f601cd1346a557, a lead
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Plume (run) and the switch (run-switch: the call is sent as the safe, its signatures are not forged there). Not run: a pause by the team.
- Where forged nAXI can go: anyone may redeem it for USDC at once at the vault 0xe154b281 (redeem-open), as far as this contract has USDC: 2.20 at the block (redeem-pot). On Plume the same contract runs.
- Whose money: the 2.20 USDC are what redeeming holders are paid from (redeem-run), so they are the holders'.
- A third way in: the owner, a timelock that waits two days, also owns the proxy admin and can replace the code. Who can use the timelock was not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7428).
