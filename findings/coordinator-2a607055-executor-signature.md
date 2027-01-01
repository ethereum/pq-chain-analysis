---
id: coordinator-2a607055-executor-signature
format: 2
title: "Two forged signatures take the collateral of any user"
status: confirmed
severity: MEDIUM
justification: "Forged executor and admin keys take the collateral; the owner's operator and admin can name a new coordinator."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x2a6070558151d47410ce9e72f8a3483946e5cf35"
  name: "Coordinator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code
  proxy_of:
  copies: 6
  family: '0x1900413fa827ed922e301abdab9eab2a7f104f1a0015da340a238c9a54fe4e3b'
  upgradeable: "no"
  admin: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
value:
  usd: 20761762
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a coordinator that checks post-quantum signatures and have the factory's owner name it; change the admin check too."
evidence_level: executed
checks:
- id: recover
  source: "0x2a6070558151d47410ce9e72f8a3483946e5cf35"
  file: Coordinator.sol
  line: 1567
  has: "address recoveredAddress = digest.recover(_signature);"
  says: "the executor or publisher signature is recovered with ECDSA"
  for: [what, evidence-1, justification]
- id: admins
  source: "0xc581a68b95fb298f04f02b865d28769a4ef1716a"
  file: Collateral.sol
  line: 599
  has: "bool ok = SignatureChecker.isValidSignatureNow("
  says: "the collateral contract checks its admins' signatures, ECDSA first"
  for: [what, evidence-1]
- id: names
  source: "0xc581a68b95fb298f04f02b865d28769a4ef1716a"
  file: Collateral.sol
  line: 545
  has: "return IFactory(factory).coordinator();"
  says: "a collateral contract obeys the coordinator its factory names"
  for: [what, action, notes]
- id: coordinator
  call: "0x31ebf70312f488d0bdac374b340f0d01dbf153b5"
  fn: coordinator()(address)
  is: "0x2a6070558151d47410ce9e72f8a3483946e5cf35"
  says: "the factory names this coordinator"
  for: [what, action]
- id: executor
  call: "0x2a6070558151d47410ce9e72f8a3483946e5cf35"
  fn: executors(uint256)(address)
  args: [0]
  is: "0xb92949bdf09f4193599ae7700211751ab5f74acd"
  says: "the executor key"
  for: [notes]
- id: executor-plain
  code: "0xb92949bdf09f4193599ae7700211751ab5f74acd"
  is: empty
  says: "the executor is a plain account"
  for: [notes]
- id: admin-plain
  code: "0x46cba1e9b1e5db32da28428f2fb85587bcb785e7"
  is: empty
  says: "the largest collateral contract's admin is a plain account"
  for: [notes, evidence-3]
- id: admin
  call: "0xef92b8af3c92dc87d1526efb195c514608de15b5"
  fn: admins(uint256)(address)
  args: [0]
  is: "0x46cba1e9b1e5db32da28428f2fb85587bcb785e7"
  says: "the largest collateral contract's admin"
  for: [evidence-3, notes, whose]
- id: admin-threshold
  call: "0xef92b8af3c92dc87d1526efb195c514608de15b5"
  fn: adminThreshold()(uint8)
  is: 1
  says: "one admin signature is enough there"
  for: [what, evidence-3]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xef92b8af3c92dc87d1526efb195c514608de15b5"]
  is: 5518603095227
  says: "USDC the largest collateral contract holds, 6 decimals"
  for: [evidence-2, whose]
- id: taken
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x620002c4620000715f395f5f620002c45f5f732a6070558151d47410ce9e72f8a3483946e5cf355af162000035573d5f5f3e3d5ffd5b62000024620003355f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff34b268241000000000000000000000000ef92b8af3c92dc87d1526efb195c514608de15b5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000504e6608cbb0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000006b3456db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004157a77faa78ec7776dc1bf4f8f1ea9b3920e953721a513d2c694361503b7f5c490debc436239c1dc03dd3f78c1ef3fcae3a3b8baa90ed9d29cdefc3fcd6c6a3bc1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412fbc82bcd745c01d43bc2957448192a0ea72a55376080dfb64a2f0384d6501841106b36692c193147ec83abc2c05e6f7c35aef0049d2c2fc32602db451a3425f1c0000000000000000000000000000000000000000000000000000000000000070a082310000000000000000000000002222222222222222222222222222222222222222"
    "0x2a6070558151d47410ce9e72f8a3483946e5cf35":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7"
    "0xef92b8af3c92dc87d1526efb195c514608de15b5":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000000376aac07ad725e01357b1725b5cec61ae10473c"
  is: "0x00000000000000000000000000000000000000000000000000000504e94bfe50"
  says: "with test keys in both places, two signatures move the contract's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: executor-alone
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x620002c4620000715f395f5f620002c45f5f732a6070558151d47410ce9e72f8a3483946e5cf355af162000035573d5f5f3e3d5ffd5b62000024620003355f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff34b268241000000000000000000000000ef92b8af3c92dc87d1526efb195c514608de15b5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000504e6608cbb0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000006b3456db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004157a77faa78ec7776dc1bf4f8f1ea9b3920e953721a513d2c694361503b7f5c490debc436239c1dc03dd3f78c1ef3fcae3a3b8baa90ed9d29cdefc3fcd6c6a3bc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004157dd13acdd103f562600d159d8e135360bdaee0ce3168c07d2f337203f9b17f72b17008df634258bdc15e827a387442f8aac6175298b5ef1c3b5cd4d95302ff31b0000000000000000000000000000000000000000000000000000000000000070a082310000000000000000000000002222222222222222222222222222222222222222"
    "0x2a6070558151d47410ce9e72f8a3483946e5cf35":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7"
    "0xef92b8af3c92dc87d1526efb195c514608de15b5":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000000376aac07ad725e01357b1725b5cec61ae10473c"
  reverts: true
  says: "without the admin's signature the withdrawal is refused"
  for: [evidence-2]
- id: admin-alone
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x620002c4620000715f395f5f620002c45f5f732a6070558151d47410ce9e72f8a3483946e5cf355af162000035573d5f5f3e3d5ffd5b62000024620003355f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff34b268241000000000000000000000000ef92b8af3c92dc87d1526efb195c514608de15b5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000504e6608cbb0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000006b3456db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000412ce80b303fa21dc06e4de3d39472efd7e89b2c98dcef3d9cc5f1a94497829bdc4655ae6c1c181a6af3acbaa77ef86e6a367d8f5130a8f55cecf24b5fefc09dbf1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412fbc82bcd745c01d43bc2957448192a0ea72a55376080dfb64a2f0384d6501841106b36692c193147ec83abc2c05e6f7c35aef0049d2c2fc32602db451a3425f1c0000000000000000000000000000000000000000000000000000000000000070a082310000000000000000000000002222222222222222222222222222222222222222"
    "0x2a6070558151d47410ce9e72f8a3483946e5cf35":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7"
    "0xef92b8af3c92dc87d1526efb195c514608de15b5":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000000376aac07ad725e01357b1725b5cec61ae10473c"
  reverts: true
  says: "without the executor's signature the withdrawal is refused"
  for: [evidence-2]
- id: owner
  call: "0x2a6070558151d47410ce9e72f8a3483946e5cf35"
  fn: owner()(address)
  is: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
  says: "a credit-line contract owns the coordinator"
  for: [notes, action]
- id: owner-factory
  call: "0x31ebf70312f488d0bdac374b340f0d01dbf153b5"
  fn: owner()(address)
  is: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
  says: "the same contract owns the factory"
  for: [justification, action, notes]
- id: operator
  call: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
  fn: operator()(address)
  is: "0x6454cf0127a153295435160768c85225cd19bf15"
  says: "the account that can call through it"
  for: [justification, action, notes]
- id: allow
  call: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
  data: "0xd403e9ecf9f94e34000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  from: "0xeb0566b1ef38b95da2ed631ebb8114f3ac7b9a8a"
  is: "0x"
  says: "the credit line's admin can allow the call that names a new coordinator"
  for: [justification, action, notes]
- id: allow-other
  call: "0x6d1e1634e1fcc463d682123868a0567a27f2b7b6"
  data: "0xd403e9ecf9f94e34000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "others cannot allow it"
  for: [notes]
- id: safe-threshold
  call: "0x6454cf0127a153295435160768c85225cd19bf15"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the operator is a Safe that needs four of its owners"
  for: [notes, action]
- id: safe-owners
  call: "0x6454cf0127a153295435160768c85225cd19bf15"
  fn: "getOwners()(address[])"
  is: ["0x8c8b3cdbf904c3a3e4d8696fa83a0b56fc82e770", "0xa632d9dd6b48e835f17b9b900e5887e54a649669", "0x29d792846a0f2769007aedb05d4fe0184cae7719", "0x506b5b1ecc169c39c02bdcc63eafcd8ba50bc846", "0x225750e0939db00c8f0147a01c5dcfa373074f7f", "0x4c676497c840f953e33ac74617a440a0d84d1bc4", "0x21ebc2f23a91fd7eb8406cdce2fd653de280b5fc"]
  says: "the owners of the operator Safe"
  for: [notes, action]
- id: safe-used
  call: "0x6454cf0127a153295435160768c85225cd19bf15"
  fn: "nonce()(uint256)"
  is: 10
  says: "that Safe has sent 10 transactions"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: two parties (credit-line admin allows, operator names a new coordinator) plus a new deployment; executor and one admin signature both needed; whose=users backed by admin and held."
  claims: "84d854b7a1a6ad653c3519bea8a4b017c4b672d818951494f9c06f6fb0561b8e"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is two parties: the credit line's admin allows updateCoordinator, then its operator Safe (4 of 7, 10 txs) names a new coordinator; `allow` runs and others are refused. MEDIUM fits."
  claims: "cdcf53434b06b91e8fef543b7de951c165016a4a6aaaf3020865e1560853e612"
related: [coordinator-2a607055-rotate-signer-before-migrating, coordinator-2a607055-sender-gas-limits]
---

## What happens

This coordinator moves money out of users' collateral contracts when its executor signs and enough of the contract's admins sign too. All are ECDSA keys. A quantum attacker who recovers the executor's key and a contract's one admin key withdraws everything there to itself.

## Evidence

- [withdrawAsset](https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code) recovers the executor's signature with ECDSA, and the [collateral contract](https://etherscan.io/address/0xc581a68b95fb298f04f02b865d28769a4ef1716a#code) checks its admins the same way.
- In a simulation, two test signatures move all 5,518,603 USDC of [the largest contract](https://etherscan.io/address/0xef92b8af3c92dc87d1526efb195c514608de15b5) to the attacker; one alone fails.
- That contract needs one signature of its [admin](https://etherscan.io/address/0x46cba1e9b1e5db32da28428f2fb85587bcb785e7), a plain account.

## Reviewer notes

### Mechanism

withdrawAsset (Coordinator.sol 978) is open to any caller. _verifySignature (1545) wants one executor or publisher signature; verifyWithdrawAdminSignatures in the collateral contract wants its admin threshold. The recipient is free. makePaymentFromCollateral (1036) needs the executor alone but pays only the stored treasury.

The fix is the administration's. The factory, the shared code's beacon and the coordinator belong to a credit-line contract, whose operator, a Safe, may call them only for functions the credit line's admin has allowed. On a fork the admin allowed updateCoordinator and updateImplementation, and the operator then named a new coordinator and new shared code. Two parties and a new deployment: MEDIUM. Adding another executor does not help: it signs with ECDSA too. An admin that is a contract can answer for its own signature, so users can harden their side alone, but the executor's key stays forgeable.

### Checks

- eth_getCode at block 26,732,540: 18,181 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0x6d1e1634e1fcc463d682123868a0567a27f2b7b6
- Sourcify for 0x2a6070558151d47410ce9e72f8a3483946e5cf35: verified, name Coordinator
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- Read for all 1,304 collateral contracts of the factory: 345 hold USDC or USDT, 16,377,432 and 4,384,330 in all, which is the value here. Each of the 345 needs one admin signature; 340, with $20.2 million, have an admin that is a plain or delegated account.
- Other tokens in those contracts are not counted.
- The team behind the coordinator is not named here: no check for it yet.
- The operator is a Safe that needs four of seven owners. It has sent ten transactions, so four of them do sign. Six have never sent a transaction themselves.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209, from a search for contracts with money that obey a carded address.
- 2026-12-30: the owners of the Safe that makes the fix read, and that it can act (#6544).
