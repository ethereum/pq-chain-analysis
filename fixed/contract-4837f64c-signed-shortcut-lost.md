---
id: contract-4837f64c-signed-shortcut-lost
format: 2
title: FalconSwap vault orders stop working for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: A depositor's signed orders stop counting once its account takes real code; its direct withdraw keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  project: falconswap
  code: bytecode
  code_url: https://etherscan.io/address/0x4837f64cd9201abf0f7625fd7126249cab8bd556#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77ba75a9a95b5ab756749ff5519ac40ed4aab486'
value:
  usd: 12672
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell depositors that signed orders stop working once their account takes real code, and that a direct withdraw
  still pays out.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds the Ethereum signed-message prefix before recovering
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  has: 6020604051602081039080840390855afa158015611658573d6000803e3d6000fd
  says: a STATICCALL (all gas forwarded) to the recovery precompile whose failure reverts
  for:
  - evidence-1
  - justification
  - what
- id: used
  bytecode: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  has: 46616c636f6e537761703a205369676e617475726520416c7265616479205573
  says: the code reverts with a 'Signature Already Used' message of FalconSwap
  for:
  - what
- id: no1271
  bytecode: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - evidence-1
  - justification
  - what
- id: bal
  call: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  fn: balance(address,address)(uint256)
  args:
  - '0x8e22d3974eaae0710e45933b1b4730bf158ac7d3'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: 933380000000000
  says: the vault holds a WETH balance keyed by depositor address
  for:
  - what
- id: wd-ok
  call: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  data: '0xd9caed12000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000008e22d3974eaae0710e45933b1b4730bf158ac7d30000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8e22d3974eaae0710e45933b1b4730bf158ac7d3'
  is: ''
  says: a depositor withdraws 1 wei of WETH to itself by a direct call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wd-other
  call: '0x4837f64cd9201abf0f7625fd7126249cab8bd556'
  data: '0xd9caed12000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000008e22d3974eaae0710e45933b1b4730bf158ac7d30000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'FalconSwap: Insufficient Balance'
  says: 'the same call from an address with no balance reverts: the withdraw is keyed on the caller'
  for:
  - action
  - evidence-2
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4837f64c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FalconSwap vault (unverified, bytecode and decompile): the vault recovers each order signature and
    moves that depositor''s own balance; no stored signer, so not the row''s PQ-17; a direct withdraw by the depositor
    stays open, so PQ-19. The author did not cite a replay that bundles other signed steps; project falconswap rests
    on the revert text ''FalconSwap:'' (a check on the unverified code) and is for the lead to confirm. Candidate
    INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ok: ecrecover STATICCALL with prefix, no 1271 selector, direct withdraw by depositor succeeds and reverts for others; no duplicate card"
  claims: "c7f6b019fbcd159822e6e5313c26a082d1d48fdf07becd3299fb31f70d541dde"
related: []
---

## What happens

FalconSwap's vault keeps a balance per depositor and recovers each order signature with ECDSA, marking it used. A depositor whose account takes real code stops counting as a signer; an EIP-7702 delegation keeps working. A direct withdraw still pays that depositor.

## Evidence

- [Vault bytecode](https://etherscan.io/address/0x4837f64cd9201abf0f7625fd7126249cab8bd556#code) recovers signatures with the signed-message prefix and has no ERC-1271 call.
- [Depositor withdraw](https://etherscan.io/address/0x4837f64cd9201abf0f7625fd7126249cab8bd556#readContract): a call from a depositor succeeds with no signature; from another address it reverts.

## Reviewer notes

### Mechanism

Read from the bytecode and a decompiler's output (code is unverified). The settlement function (selector d203468c) is open to any caller, requires a listed token, loops over orders and, per order, hashes it, applies the signed-message prefix and recovers with ecrecover (STATICCALL forwarding all gas, so no fixed gas). The order hash is stored as used (map at slot 3). The recovered address is then used as the key of the vault's per-depositor balance (map at slot 6, keyed address then token): the balance moves for the signer. Nothing is compared with a stored signer. The same balances are paid out by withdraw(token,to,amount) (d9caed12) keyed on msg.sender, no signature. Under EIP-8151 an order signed by an account with real code recovers nothing and cannot move its balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17: no stored signer is compared; the recovered address is the depositor whose balance moves, and owner() (0x77ba...) only lists tokens and takes the fee pool.
- Ruled out: ERC-1271: the bytecode has no 0x1626ba7e or 0x20c13b0b, so a signer with code is not asked.
- Ruled out: PQ-14: the ecrecover call forwards GAS (855afa), no constant.
- Ruled out: A replay of tx 0xfac08e... fails with code at a signer, but that transaction bundles other signed steps through a delegated EOA; not cited.
- Ruled out: Idle: 6 calls in the 90 days to the block; the contract is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
