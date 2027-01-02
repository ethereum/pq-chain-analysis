---
id: winterstelth-ea9a89b0-dvn-mint
format: 2
title: "Forged bridge messages mint WS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  name: "WinterStelth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156#code
  proxy_of: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x02a64a57eb78523fa26aa1552906e02338de0a35"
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
  source: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "symbol()(string)"
  is: "WS"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "totalSupply()(uint256)"
  is: 1782874550
  says: "the figure totalSupply() reports is 1,782 WS; the vault overrides it"
  for: [evidence-3, notes]
- id: "actual-supply"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "actualTotalSupply()(uint256)"
  is: 70315127
  says: "the tokens that exist on Ethereum add up to 70 WS"
  for: [evidence-3, notes]
- id: "supply-override"
  source: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  file: "WinterStelth.sol"
  lines: [90, 92]
  has: "return $.SHARE.balanceOf(address(this));"
  says: "totalSupply() returns another token's balance, not the tokens minted here"
  for: [notes]
- id: "peer"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
  args: ["0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"]
  is: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  min: 54
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "owner()(address)"
  is: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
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
- id: "mint-any"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000759a000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd15600000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a message for the most units it can state is accepted"
  for: [what, justification, notes]
- id: "redeem-rule"
  source: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  file: "WinterStelth.sol"
  line: 167
  has: "require(MARKET.balanceOf(address(this)) >= expectedOutput, \"INSUFFICIENT BALANCE\");"
  says: "a request is taken only as far as the vault has money in its lending market"
  for: [notes]
- id: "redeem-pot"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "realBacking()(uint256)"
  is: 0
  says: "the vault had no USDC, in the market or itself"
  for: [notes]
- id: "redeem-refused"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  data: "0xaa2f892d000000000000000000000000000000000000000000000000000000e8d4a51000"
  from: "0x00000000000000000000000000000000c7379001"
  override:
    "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156":
      stateDiff:
        "0xebcf28a121d26c43513ace26bcb213ffffc1030c0a6f906c955a4a0f27ebf19c": "0x000000000000000000000000000000000000000000000000000000e8d4a51000"
  reverts_with: "INSUFFICIENT BALANCE"
  says: "a stranger with 1,000,000 WS asks for USDC and is refused"
  for: [notes]
- id: "admin-owner"
  call: "0x02a64a57eb78523fa26aa1552906e02338de0a35"
  fn: "owner()(address)"
  is: "0x3e85eb8a90f909e84e01cc5b8a603a54effde8fd"
  says: "a Safe owns the proxy admin, so it can replace the code"
  for: [notes]
- id: "admin-need"
  call: "0x3e85eb8a90f909e84e01cc5b8a603a54effde8fd"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that Safe needs one of its two owners"
  for: [notes]
- id: "admin-owners"
  call: "0x3e85eb8a90f909e84e01cc5b8a603a54effde8fd"
  fn: "getOwners()(address[])"
  is: ["0xbe0ca442d6b7d81e0faa7dbfd09331019f893f89", "0xb3bfb32977cfd6200ab9537e3703e501d8381c9b"]
  says: "the owners of that Safe"
  for: [notes]
- id: "admin-owner-1"
  code: "0xbe0ca442d6b7d81e0faa7dbfd09331019f893f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "admin-owner-2"
  code: "0xb3bfb32977cfd6200ab9537e3703e501d8381c9b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/56fa572f2295c0c4a1e99df8fedb11abf72c905a/minter-homes-7402/README.md"
  says: "the redemption attempts, and what the other ends hold"
  for: [notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds: two verifiers of three keys; any amount minted; the vault has no USDC, so redeeming is refused today; one plain key can switch the verifiers"
  claims: "7c1c661ae8e2141205013c47c6c196a0ef83215558744b05692c5e5fd0e6f759"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0xd73e8447 as the one switch key; switch passes from it and reverts from another; two verifiers give three keys; the one-key run mints."
  claims: "5b78ebef65aab70232dcb766a8e9559e882fa332fbb918de5857d86dd1a3d925"
related: []
---

## What happens

This contract is the LayerZero bridge of WS: it mints WS when a message from Avalanche says so. The message counts once two verifiers have signed it with ECDSA keys. With three keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints WS at will.

## Evidence

- [Its code](https://etherscan.io/address/0x18cf2876ef6d0d8658fba0fe059febc0717be254#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1,782 WS, the figure totalSupply() reports, where 70 existed. One verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 5 chains; the run uses Avalanche. Who can change it: 0xd73e8447, a plain account that has sent 54 transactions, sets the verifiers.

- Where forged WS can go: nowhere today. Anyone may ask this contract for USDC, as far as the vault has money in its lending market (redeem-rule). It had none at the block (redeem-pot), and a request is refused (redeem-refused). If money is deposited again, forged WS can claim it. On the other chains the token burns and mints too, and none is locked (home).
- A shorter way in: one ECDSA key is enough. 0xd73e8447 can name other verifiers at once (switch), and either owner of the Safe 0x3e85eb8a can replace this contract's code (admin-owner, admin-need). The verifiers need three.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x18cf2876ef6d0d8658fba0fe059febc0717be254
- EIP-1967 admin slot at block 26,740,000: 0x02a64a57eb78523fa26aa1552906e02338de0a35
- Etherscan for 0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156: verified, name TransparentUpgradeableProxy
- Sourcify for 0x18cf2876ef6d0d8658fba0fe059febc0717be254: verified, name WinterStelth
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted as many as totalSupply() reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- The run's "supply grew" line reads the overridden totalSupply(), so it shows 0; the stranger's balance rose by 1,782 WS, which actualTotalSupply() counts.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xd73e8447 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: how WS is redeemed, why that is refused today, the shorter ways in and the any-amount run added; confirmed for #7402.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
