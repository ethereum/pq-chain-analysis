---
id: shidobridge-3d64bd58-signer-key
format: 2
title: "Shido bridge takes its fee quotes on one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging the quote only skips the bridge fee; the owner can upgrade the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  name: "ShidoBridge"
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code"
  proxy_of: "0x9ee44137984af40481663744d27c5ae79210991e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92"
value:
  usd: 29746
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the bridge to check fee quotes with a post-quantum signature."
evidence_level: executed
checks:
- id: "oracle"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  fn: "feeOracle()(address)"
  is: "0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6"
  says: "the stored fee signer at the block"
  for:
  - what
  - evidence-1
- id: "owner"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  fn: "owner()(address)"
  is: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  says: "the owner who can call configFee"
  for:
  - evidence-2
- id: "paused"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  fn: "paused()(bool)"
  is: "false"
  says: "the bridge is not paused"
  for:
  - notes
- id: "real"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  data: "0x1075d47f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000040000020000000000000000000000000fc13a45ea394866d8850ff1c4b629a2ac3a8ef4e000000000000000000000000000000000000000000000000000000000b757ad7000000000000000000000000000000000000000000000000000000000016e3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b20a849000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000411ba11e68e189f61c6abad59d063d398c3bb1e0dd2d18279745f3ff866a991f2d7214aea54c6efae6385301e40349104a2668b0966c647b12913b5c90890d37ca1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc13a45ea394866d8850ff1c4b629a2ac3a8ef4e"
  at: 26632464
  is: "0x"
  says: "a real transfer with its signed quote passes when re-run one block before it"
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: "tampered"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  data: "0x1075d47f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000040000020000000000000000000000000fc13a45ea394866d8850ff1c4b629a2ac3a8ef4e000000000000000000000000000000000000000000000000000000000b757ad7000000000000000000000000000000000000000000000000000000000016e3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b20a849000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000411ba11068e189f61c6abad59d063d398c3bb1e0dd2d18279745f3ff866a991f2d7214aea54c6efae6385301e40349104a2668b0966c647b12913b5c90890d37ca1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc13a45ea394866d8850ff1c4b629a2ac3a8ef4e"
  at: 26632464
  reverts_with: "0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e536869646f4272696467653a20696e76616c6964207369676e61747572650000"
  says: "with one digit of the signature changed it is refused: 'ShidoBridge: invalid signature'"
  for:
  - what
  - evidence-1
  - notes
  - name
- id: "other-oracle"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  data: "0x1075d47f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000040000020000000000000000000000000fc13a45ea394866d8850ff1c4b629a2ac3a8ef4e000000000000000000000000000000000000000000000000000000000b757ad7000000000000000000000000000000000000000000000000000000000016e3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b20a849000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000411ba11e68e189f61c6abad59d063d398c3bb1e0dd2d18279745f3ff866a991f2d7214aea54c6efae6385301e40349104a2668b0966c647b12913b5c90890d37ca1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc13a45ea394866d8850ff1c4b629a2ac3a8ef4e"
  at: 26632464
  reverts_with: "0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e536869646f4272696467653a20696e76616c6964207369676e61747572650000"
  override:
    "0x3d64bd587300af85ae54007d350bfd293dc24581":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x000000000000000000000000bebebebebebebebebebebebebebebebebebebebe"
  says: "with another account stored as fee signer, the same quote is refused"
  for:
  - what
  - evidence-1
  - notes
- id: "config"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  data: "0x6b449506000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  is: "0x"
  says: "the owner can store another fee signer"
  for:
  - evidence-2
  - justification
  - notes
- id: "config-other"
  call: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  data: "0x6b449506000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - evidence-2
- id: "proxy-owner"
  call: "0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92"
  fn: "owner()(address)"
  is: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  says: "the proxy's admin contract answers to the same owner"
  for:
  - justification
  - action
  - notes
- id: "upgrade"
  call: "0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92"
  data: "0x9623609d0000000000000000000000003d64bd587300af85ae54007d350bfd293dc245810000000000000000000000009ee44137984af40481663744d27c5ae79210991e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  is: "0x"
  says: "that owner can upgrade the bridge at the block"
  for:
  - justification
  - action
  - notes
- id: "upgrade-other"
  call: "0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92"
  data: "0x9623609d0000000000000000000000003d64bd587300af85ae54007d350bfd293dc245810000000000000000000000009ee44137984af40481663744d27c5ae79210991e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "deposit-log"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26632465
  to: 26632465
  topics:
  - "0x000000000000000000000000fc13a45ea394866d8850ff1c4b629a2ac3a8ef4e"
  - "0x0000000000000000000000003d64bd587300af85ae54007d350bfd293dc24581"
  min: 1
  says: "the real crossTo pulls the user's USDC into the bridge"
  for: [whose, evidence-1, notes]
- id: "real-tx"
  tx: "0xbb5dfba5cb075106a7880c1615752d106412cde940ea8c6652771bc3882705e8"
  to: "0x3d64bd587300af85ae54007d350bfd293dc24581"
  ok: true
  says: "the real transfer transaction succeeded at block 26,632,465"
  for: [evidence-1, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acc9-79a5-7339-8b36-99db3399ddf3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: one stored ECDSA fee signer gates quotes; the replay passes and a changed digit or signer reverts; only the fee is at stake; the owner can upgrade."
  claims: "3433dc11dff96a80a2c44aebfee218ba1464b126a89a28d16e26e2421120dea3"
related:
- shidobridge-3d64bd58-rotate-signer-before-migrating
---

## What happens

This bridge takes a fee quote signed with ECDSA by one stored fee signer for each transfer out. A quantum attacker who derives that key can sign quotes with no fee. Payouts of the tokens it holds don't use this check.

## Evidence

- [A real transfer](https://etherscan.io/tx/0xbb5dfba5cb075106a7880c1615752d106412cde940ea8c6652771bc3882705e8) passes when re-run. With one signature digit changed, or with another account stored as fee signer, it is refused.
- The [owner](https://etherscan.io/address/0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6) can name another fee signer, who still signs with ECDSA.

## Reviewer notes

### Mechanism

A transfer out (0x1075d47f) carries a fee quote. The bridge recovers its signer with ECDSA and wants the stored feeOracle, 0x18e822bb. Re-run at block 26,632,464, one block before tx 0xbb5dfb..., the exact calldata passes; with a changed signature, or with another account in the feeOracle slot, it fails with 'ShidoBridge: invalid signature'. configFee replaces feeOracle. The tokens it holds are users' deposits for bridging; the real crossTo pulls the user's USDC into the bridge, and payouts on inbound messages don't use this quote. Rated LOW (exposure rubric): the check guards only the fee. The owner 0x494f5d0e can upgrade the proxy.

### Checks

- eth_getCode at block 26,700,000: 806 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9ee44137984af40481663744d27c5ae79210991e
- EIP-1967 admin slot at block 26,700,000: 0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92
- Etherscan for 0x3d64bd587300af85ae54007d350bfd293dc24581: only a Similar Match of 0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b, a lead; Routescan shows the verified TransparentUpgradeableProxy shell; Sourcify and Routescan for 0x9ee44137984af40481663744d27c5ae79210991e: not verified
- name: ShidoBridge from the revert string 'ShidoBridge: invalid signature' on chain
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $29,746
- whose: users: the tokens it holds are users' deposits for bridging; the real crossTo pulls the user's USDC into the bridge
- Ruled out: a payout on this signature: none.
- The replay is the linked transaction's exact calldata at the block before it; one hex digit changed reverts with 'ShidoBridge: invalid signature'.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- No site the gate can reach shows the implementation's source, so the card rests on calls, bytecode and re-run transactions.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; whose users; the replay is the linked transaction's calldata one block before it.
