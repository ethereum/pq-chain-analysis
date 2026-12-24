---
id: contract-784e6df1-signer-key
format: 2
title: "Token gateway pays withdrawals on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws what the gateway holds; its admin can move the funds to a new one."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x784e6df1490ee2b49a293405e443e2f72279cb25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01bf1d7c5e192313c26414e134584275f46271cf"
value:
  usd: 2596
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw the balance as admin, or move it to a gateway that checks post-quantum signatures."
evidence_level: executed
checks:
- id: "valset"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  fn: "validators(address)(bool)"
  args: ["0x968d0cd7343f711216817e617d3f92a23dc91c07"]
  is: true
  says: "the key that recovered in its real withdrawals is in the stored validator set at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "quorum"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  fn: "quorum()(uint256)"
  is: 1
  says: "one signature meets the quorum"
  for:
  - what
  - evidence-1
  - justification
- id: "rot"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  fn: "nonce()(uint256)"
  is: 0
  says: "the rotation counter is 0: no addValidator, removeValidator or modifyQuorum call has ever succeeded"
  for:
  - notes
- id: "notpaused"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for:
  - notes
- id: "admin"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  fn: "admin()(address)"
  is: "0x01bf1d7c5e192313c26414e134584275f46271cf"
  says: "the admin account that can sweep the balance to itself"
  for:
  - evidence-3
  - admin
- id: "simrevert"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  data: "0x833a4888000000000000000000000000000000000000000000000000000000000000dead1f6e8fcbd54f931150bb67590c9d82aa80b86dc5fc18f9bcd358a6f05b65e3a900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004201166b8fd3dc062954c108ef92aabb5fe88fbdcad4e041adb64cbb8a65e459d6b308d610c73e08a1055468fc80e664a48347208ccb600894c43f8cb8c158965a5a1c0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "a well-formed withdrawal signed by a fresh key is refused: the recovered address is not a validator"
  for:
  - what
  - evidence-1
- id: "simok"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  data: "0x833a4888000000000000000000000000000000000000000000000000000000000000dead1f6e8fcbd54f931150bb67590c9d82aa80b86dc5fc18f9bcd358a6f05b65e3a900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004201166b8fd3dc062954c108ef92aabb5fe88fbdcad4e041adb64cbb8a65e459d6b308d610c73e08a1055468fc80e664a48347208ccb600894c43f8cb8c158965a5a1c0000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x784e6df1490ee2b49a293405e443e2f72279cb25": {"stateDiff": {"0x1bbf9c9ac68f859133c1d843c23e23a5c45e73aadbcca4c5a2a8d5a30332704d": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "the same call pays out once that key is written into the validator set: the message must recover to a stored validator"
  for:
  - what
  - evidence-1
- id: "ethbal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x784e6df1490ee2b49a293405e443e2f72279cb25"]
  is: 1664500000000000000
  says: "the gateway holds 1.6645 ETH at the block"
  for:
  - what
  - notes
- id: "firsttx"
  tx: "0x07c015c518031a2c75e52b80b91a1fbdd829db4d1f63420a2c6efa615ea402d7"
  to: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  ok: true
  says: "a real withdrawal of 16 July 2019 succeeded on the validator's signature"
  for:
  - whose
  - evidence-2
- id: "wmsg"
  bytecode: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  has: "0x7769746864726177457468"
  says: "the code builds a withdrawal message named 'withdrawEth'"
  for:
  - notes
- id: "erc20msg"
  bytecode: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  has: "0x77697468647261774552433230"
  says: "the ERC-20 withdrawal signs a message named 'withdrawERC20'"
  for:
  - notes
- id: "erc721msg"
  bytecode: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  has: "0x7769746864726177455243373231"
  says: "the ERC-721 withdrawal signs a message named 'withdrawERC721'"
  for:
  - notes
- id: "logsquiet"
  logs: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  topic: "0x649b6442d6f01ce59072b00b237d7ba3246b2df9a4072cdd5dbef9aff0ba25e6"
  from: 25845000
  count: 0
  says: "no withdrawal was signed in the 90 days to the block"
  for:
  - what
- id: "sweepok"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  data: "0x7362377b"
  from: "0x01bf1d7c5e192313c26414e134584275f46271cf"
  is: "0x"
  says: "withdrawEther() succeeds from the admin in simulation: the whole ETH balance leaves with no signature"
  for:
  - evidence-3
  - justification
  - action
- id: "sweeptok"
  call: "0x784e6df1490ee2b49a293405e443e2f72279cb25"
  data: "0x89476069000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x01bf1d7c5e192313c26414e134584275f46271cf"
  is: "0x"
  says: "withdrawToken(WETH) succeeds from the admin in simulation: the token balance leaves with no signature too"
  for:
  - evidence-3
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: a fresh key's withdrawal is refused and passes once stored, the quorum is one, no withdrawal log in the last 90 days, and the admin's withdrawEther and withdrawToken pass without a signature"
  claims: "53e6aa89e05bedf317f0a01f7ab3c0364f843298cdb56168c47e56affb26151c"
related:
- contract-784e6df1-rotate-signer-before-migrating
---

## What happens

This gateway holds ETH and tokens. It pays a withdrawal on an ECDSA signature of its one validator. A quantum attacker who derives that key can sign withdrawals of everything to any address. No withdrawal was signed in the last 90 days.

## Evidence

- A withdrawal signed by another key is refused; [the same call](https://etherscan.io/address/0x784e6df1490ee2b49a293405e443e2f72279cb25) pays once that key is written into the validator set.
- [A real withdrawal](https://etherscan.io/tx/0x07c015c518031a2c75e52b80b91a1fbdd829db4d1f63420a2c6efa615ea402d7) succeeded on the validator's signature.
- The [admin](https://etherscan.io/address/0x01bf1d7c5e192313c26414e134584275f46271cf) can take the whole balance out by a direct call.

## Reviewer notes

### Mechanism

Unverified. withdrawEth, withdrawERC20 and withdrawERC721 split the signature bytes into 66-byte chunks, recover each with ecrecover and require listed validators up to quorum() (1). Adding or removing a validator needs the validator's signature. The contract isn't a proxy; withdrawEther() and withdrawToken(address) let the admin empty it. Rated MEDIUM (exposure rubric, step 3): a new gateway must be deployed; the admin can move the balance.

### Checks

- eth_getCode at block 26,700,000: 8,622 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x01bf1d7c5e192313c26414e134584275f46271cf
- Sourcify and Etherscan for 0x784e6df1490ee2b49a293405e443e2f72279cb25: not verified
- value at block 26,700,000: 1.66 ETH + 1 priced token = $2,596
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000: idle since May 2021 had no check, now the 90 days the logs cover; whose set to users (its withdrawals pay the gateway's users); MEDIUM kept (exposure rubric, step 3: a new gateway; the admin can move the balance).
