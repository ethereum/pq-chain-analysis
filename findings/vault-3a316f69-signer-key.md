---
id: vault-3a316f69-signer-key
format: 2
title: "Bridge releases deposits on one fixed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases what it holds; the code is fixed, but the operator still signs releases."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  name: "Vault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature and release the deposits to it."
evidence_level: bytecode
checks:
- id: "operator"
  call: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  fn: "OPERATOR()(address)"
  is: "0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3"
  says: "the contract names one operator key"
  for: [what, evidence-1]
- id: "operator-in-code"
  bytecode: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  has: "39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3"
  says: "the operator is an address written into the code, which has no function that replaces it"
  for: [evidence-1, what, justification]
- id: "released"
  tx: "0x3f4082ac072e2127a51bd6bcfa1f9a0a8340a67e1d02f56c5165ac1603ed269b"
  to: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  ok: true
  says: "a release paid out on the operator's signature"
  for: [evidence-2, justification, action]
- id: "recipient-submits"
  call: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  data: "0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e08310898da14af992ef7ed96189af22a28cdb825f160a157062ce204cb1c25f743204f97c0cea15f95dedf0f545be833c55da1ff74d01942d6675f50e3b0c731b00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  from: "0x3a1e3191d54f8d39c91123b5657380da1798392c"
  override: {"0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b": {"stateDiff": {"0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  says: "with that release marked unprocessed, its recipient submits it and it pays"
  for: [what, justification, action]
- id: "stranger-refused"
  call: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  data: "0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e08310898da14af992ef7ed96189af22a28cdb825f160a157062ce204cb1c25f743204f97c0cea15f95dedf0f545be833c55da1ff74d01942d6675f50e3b0c731b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "RECIPIENT_MISMATCH"
  from: "0x1111111111111111111111111111111111111122"
  override: {"0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b": {"stateDiff": {"0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  says: "an account that is neither the recipient nor the operator cannot submit it"
  for: [notes]
- id: "other-key"
  call: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  data: "0xf9e7fe7470999814a7210b9f38a4fe5ced2ed51ed990346f0abc69fd924372e0fb70ae770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000003a1e3191d54f8d39c91123b5657380da1798392c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041aa6ec9282d0ac6f25ea13d98bd606e628de0b40bca44931dfffddbc435e39edb2952e162777fdb66be49ffda1c09ef2e1b9fb7fa6bb86cf28558910e5231b4941c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "INVALID_OPERATOR_SIG"
  from: "0x3a1e3191d54f8d39c91123b5657380da1798392c"
  override: {"0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b": {"stateDiff": {"0x0579174425f875c36b63b30e4ed5a12c73bcfdee7a03b1e319d56bc933f8b331": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  says: "the same release signed by another key is refused"
  for: [what, justification]
- id: "deposits"
  call: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  fn: "depositCount()(uint256)"
  is: 7
  says: "seven deposits were made"
  for: [notes, whose]
- id: "user-deposit"
  tx: "0xd849535b6d861c929b2c3db2ac1681a34fb611e8161bbf8b82354ea95ead56f7"
  to: "0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b"
  ok: true
  says: "an account that is not the operator deposited the ETH that the release above paid back"
  for: [what, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5242, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified all 8 Etherscan source and archive-node checks at block 26,700,000 for immutable OPERATOR ECDSA signature release and users deposits. MEDIUM holds."
  claims: "2d619eade6e9f07c9f60556906b827f4076f148e3194820d1b0b7c60ae8ce9fd"
related:
- contract-3a316f69-fixed-operator-key
---

## What happens

This bridge releases deposited ETH and tokens on a message signed with ECDSA by one operator key fixed at its deployment. A quantum attacker who derives that key can sign releases of everything to itself.

## Evidence

- [claimWithdrawal](https://etherscan.io/address/0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b#code) recovers the signer and requires the operator, an address fixed at deployment that nothing replaces.
- [A signed release](https://etherscan.io/tx/0x3f4082ac072e2127a51bd6bcfa1f9a0a8340a67e1d02f56c5165ac1603ed269b) paid a depositor in 2026.

## Reviewer notes

### Mechanism

claimWithdrawal (Vault.sol 224) takes a burn hash, a token (zero for ETH), an amount, a recipient and a signature. It refuses a processed burn, takes the call only from the recipient or the operator, recovers the signer and requires OPERATOR (268), an immutable. Then it pays the recipient. The burn happens on another chain, so the contract can't check it. No owner, no proxy. Rated MEDIUM (exposure rubric, step 3): a new contract, which the operator can release the deposits to.

### Checks

- eth_getCode at block 26,700,000: 10,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x3a316f69bb6a36f3c7279d3b80f971e15906ad8b: verified, name Vault
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: a stranger submitting a release: only its recipient or the operator can, and an attacker names itself.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at block 26,700,000 by siriusthemaster:reader-5242 (#5242); verified all 8 Etherscan source and archive-node checks.
