---
id: resolver-7411f667-fill-signer
format: 2
title: "One forged key sells this market maker's stock for nothing"
status: confirmed
severity: LOW
justification: "A forged fill takes the stock through CoW; the manager can revoke the signer or pause with one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe"
  name: "Resolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 30158
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Revoke the fill signer's role and move the stock to a contract that checks post-quantum signatures."
evidence_level: executed
checks:
- id: caller
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  lines:
  - 83
  - 84
  has: if (msg.sender != COW_SETTLEMENT) {
  says: fillCow accepts calls only from the settlement contract
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  line: 103
  has: address signer = ECDSA.recoverCalldata(hashCowFill(fill), signature);
  says: fillCow recovers the fill's signer with ECDSA
  for:
  - evidence-1
  - what
- id: role-check
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  line: 104
  has: _checkRole(COW_SIGNER_ROLE, signer);
  says: the recovered signer must hold COW_SIGNER_ROLE
  for:
  - evidence-1
  - justification
- id: signer-role
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d163'
  - '0x6034a515bea3505e56cb8c0d062fb119df58762c'
  is: 'true'
  says: 0x6034a515...762c holds COW_SIGNER_ROLE at the block
  for:
  - what
- id: signer-eoa
  code: '0x6034a515bea3505e56cb8c0d062fb119df58762c'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: settlement
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: COW_SETTLEMENT()(address)
  is: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  says: the settlement contract this Resolver accepts is 0x9008d19f...ab41
  for:
  - evidence-1
- id: withdraw
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/Common.sol
  lines:
  - 159
  - 167
  has: token.safeTransfer(msg.sender, amount);
  says: the financier withdraws the inventory with no signature
  for:
  - whose
  - evidence-3
  - action
- id: financier-admin
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/Common.sol
  line: 60
  has: _setRoleAdmin(FINANCIER_ROLE, MANAGER_ROLE);
  says: the operator's manager role controls who withdraws the inventory
  for:
  - whose
- id: financier
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x90ae81e350820d4cceeb313af90be8da2e3c8d05e7cdbd321e6dbc055898ea00'
  - '0x4e84774e08c979b00fe0f39edca0b1d732d03310'
  is: 'true'
  says: the manager 0x4e84774e...3310 also holds FINANCIER_ROLE
  for:
  - whose
  - evidence-3
- id: revoke
  call: "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe"
  data: "0xd547741f7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d1630000000000000000000000006034a515bea3505e56cb8c0d062fb119df58762c"
  from: "0x4e84774e08c979b00fe0f39edca0b1d732d03310"
  is: "0x"
  says: "the manager can revoke the signer's role"
  for: [evidence-3, justification, action]
- id: pause
  call: "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe"
  data: "0x8456cb59"
  from: "0x4e84774e08c979b00fe0f39edca0b1d732d03310"
  is: "0x"
  says: "the manager can pause fills"
  for: [evidence-3, justification]
- id: owner-exit
  call: "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe"
  data: "0xf3fef3a3000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000004db92df2d"
  from: "0x4e84774e08c979b00fe0f39edca0b1d732d03310"
  is: "0x"
  says: "the manager withdraws the USDC without a signature"
  for: [evidence-3, action]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe"]
  is: 20863704877
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  data: "0x00000000"
  override:
    "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe":
      stateDiff:
        "0x07f67aed8064d61be807c8391467489dae3ee4c0d1b36e1047e1186a61e49ab4": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x9008d19f58aabd9ed0d60971565aa8510560ab41":
      code: "0x36600557005b62000044620000e35f395f5f620000445f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200003b573d5f5f3e3d5ffd5b62000184620001275f395f5f620001845f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af162000071573d5f5f3e3d5ffd5b62000044620002ab5f395f5f620000445f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a7573d5f5f3e3d5ffd5b62000024620002ef5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000de573d5f5f3e3d5ffd5b60205ff3095ea7b30000000000000000000000007411f667ceb2c7049f38c2b4dd78a9ec3f757cbe0000000000000000000000000000000000000000000000000000000000000001d0f7dd8900000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000008000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000004db92df2d000000000000000000000000000000000000000000000000000000006b33136b0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004168fd7521dc952cafdbc536da60e2c04b6787129629007bd40577f02e5000bab66bf1533410995e6fec12038bd76d3eaaa96d3be3dc2fd6341e2099300aa61c691c00000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000004db92df2d70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  is: "0x00000000000000000000000000000000000000000000000000000004db92df2d"
  says: "with a test key as fill signer, a forged fill sells the contract's whole USDC for 0.000001 USDT"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  data: "0x00000000"
  override:
    "0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe":
      stateDiff:
        "0x07f67aed8064d61be807c8391467489dae3ee4c0d1b36e1047e1186a61e49ab4": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x9008d19f58aabd9ed0d60971565aa8510560ab41":
      code: "0x36600557005b62000044620000e35f395f5f620000445f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200003b573d5f5f3e3d5ffd5b62000184620001275f395f5f620001845f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af162000071573d5f5f3e3d5ffd5b62000044620002ab5f395f5f620000445f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a7573d5f5f3e3d5ffd5b62000024620002ef5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000de573d5f5f3e3d5ffd5b60205ff3095ea7b30000000000000000000000007411f667ceb2c7049f38c2b4dd78a9ec3f757cbe0000000000000000000000000000000000000000000000000000000000000001d0f7dd8900000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000008000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000004db92df2d000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ee08520538ae12127befe7f948ecd7d8987e8236417bf6dda8e7a855c52328eb084807acc3dba63e268c439ab7249cc1d2d783b2c703352e2c304718690345771b00000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000004db92df2d70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  data: "0x00000000"
  override:
    "0x9008d19f58aabd9ed0d60971565aa8510560ab41":
      code: "0x36600557005b62000044620000e35f395f5f620000445f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200003b573d5f5f3e3d5ffd5b62000184620001275f395f5f620001845f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af162000071573d5f5f3e3d5ffd5b62000044620002ab5f395f5f620000445f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a7573d5f5f3e3d5ffd5b62000024620002ef5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000de573d5f5f3e3d5ffd5b60205ff3095ea7b30000000000000000000000007411f667ceb2c7049f38c2b4dd78a9ec3f757cbe0000000000000000000000000000000000000000000000000000000000000001d0f7dd8900000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000008000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000004db92df2d000000000000000000000000000000000000000000000000000000006b33136b0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004168fd7521dc952cafdbc536da60e2c04b6787129629007bd40577f02e5000bab66bf1533410995e6fec12038bd76d3eaaa96d3be3dc2fd6341e2099300aa61c691c00000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000004db92df2d70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0x4e84774e08c979b00fe0f39edca0b1d732d03310"
  data: "0x00000000"
  override:
    "0x4e84774e08c979b00fe0f39edca0b1d732d03310":
      code: "0x62000044620000dd5f395f5f620000445f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af162000035573d5f5f3e3d5ffd5b62000004620001215f395f5f620000045f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af16200006b573d5f5f3e3d5ffd5b62000044620001255f395f5f620000445f5f737411f667ceb2c7049f38c2b4dd78a9ec3f757cbe5af1620000a1573d5f5f3e3d5ffd5b62000024620001695f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000d8573d5f5f3e3d5ffd5b60205ff3d547741f7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d1630000000000000000000000006034a515bea3505e56cb8c0d062fb119df58762c8456cb59f3fef3a3000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000004db92df2d70a082310000000000000000000000004e84774e08c979b00fe0f39edca0b1d732d03310"
  is: "0x00000000000000000000000000000000000000000000000000000004db92df2d"
  says: "after the manager revokes the signer and pauses, it still withdraws all the USDC"
  for: [justification, action, notes]
- id: manager-live
  nonce: "0x4e84774e08c979b00fe0f39edca0b1d732d03310"
  min: 78
  says: "the manager is a live account, 78 transactions sent"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: fillCow (CowResolver.sol 83-104) needs the settlement caller and COW_SIGNER_ROLE; the manager (no code) revokes, pauses and withdraws (off-then-out)"
  claims: "1948ea5773dbb3402cbb61066f905cc592f4d2e8bbda35045e97675212fdd4f9"
related: [resolver-7411f667-rotate-signer-before-migrating]
---

## What happens

This contract sells its operator's stock through CoW Protocol at the price one key signs with ECDSA. A quantum attacker who recovers that key signs a fill that gives everything for next to nothing.

## Evidence

- [fillCow](https://etherscan.io/address/0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe#code) takes both amounts from the signed fill. Only CoW's settlement contract may call it, which CoW's solvers do.
- In a simulation, a test key as fill signer sells all 20,863 USDC of [the contract](https://etherscan.io/address/0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe) for a millionth of a USDT; another key is refused.
- The [manager](https://etherscan.io/address/0x4e84774e08c979b00fe0f39edca0b1d732d03310) can revoke the signer's role or pause fills, and withdraw the stock.

## Reviewer notes

### Mechanism

fillCow (CowResolver.sol 82) recovers the signer of the fill (103), requires COW_SIGNER_ROLE (104), pulls the sell amount and pays the buy amount to the settlement contract. A listed CoW solver has to include the call, so the attacker also needs a solver, or one solver's own key, which can be forged like the signer's. The run calls from the settlement contract.

The manager revokes the role or pauses, and withdraw (159) needs no signature: one operator's setting, LOW.

### Checks

- eth_getCode at block 26,732,540: 11,109 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe: verified, name Resolver
- value at block 26,732,540: 0.00 ETH + 3 priced tokens = $30,158

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
