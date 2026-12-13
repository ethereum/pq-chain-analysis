---
id: huntards-af8ac934-signed-shortcut-lost
format: 2
title: Huntards token permit stops working for holders that move to real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  name: Huntards
  code: bytecode
  code_url: https://etherscan.io/address/0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 179
impact: liveness
action: Tell holders that permit fails once their account takes real code, and that they approve spenders directly
  then.
evidence_level: bytecode
checks:
- id: name
  call: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: name()(string)
  is: Huntards
  says: the token names itself Huntards on chain
  for:
  - name
  - what
- id: permit-fn
  selector: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 1684810361031557506103139350610b4e56
  says: permit compares the recovered address with the owner and only on a match calls the internal approve at 0xb4e
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: invalid-signer
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 6325c0072360e11b
  says: a mismatch reverts with ERC2612InvalidSigner (0x25c00723 shifted left one bit is 0x4b800e46)
  for:
  - evidence-1
- id: approve-direct
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 6024359033610b4e56
  says: approve calls the same internal approve with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - whose
- id: no-mint
  selector: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-upgrade
  selector: '0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af8ac934, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Huntards token (unverified): permit sets an allowance only when the all-gas ecrecover equals
    the owner, no ERC-1271; direct approve sets the same allowance; no owner or upgrade function. PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode evidence. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (STATICCALL 0xc98) and approves at 0xb4e only if signer==owner (0x301), else ERC2612InvalidSigner; approve uses CALLER into 0xb4e; no 1271 selector"
  claims: "e6955092ad05654dedc3ea99a3621b9ec2ce318b2456af6064409c7c2e1437b5"
related: []
---

## What happens

The Huntards token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [token's code](https://etherscan.io/address/0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1#code) recovers the permit signer with ecrecover and sets the allowance only when it equals the owner.
- The [same code](https://etherscan.io/address/0xaf8ac934ea9086c022b5d19d6fc5f3b1916b5ea1#code) has a direct approve that sets the caller's allowance through the same internal function, and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL at 0xc98), takes OpenZeppelin 5's ECDSA error path (ECDSAInvalidSignature), then compares the recovered address with the owner argument (AND, DUP5, DUP2, SUB, JUMPI at 0x301) and on a match jumps to the internal approve at 0xb4e; otherwise it reverts with ERC2612InvalidSigner (0x4b800e46). approve (0x095ea7b3, at 0x781) calls the same internal function with CALLER as owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the comparison fails and permit reverts; approve is unaffected. The code has no owner, mint or upgrade function and is not a proxy, so it cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and its only STATICCALL is to the ecrecover precompile.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes all remaining gas (GAS opcode).
- Ruled out: an owner or upgrade path: owner(), mint(address,uint256), upgradeTo and upgradeToAndCall selectors are absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
