---
id: contract-657e8cb8-rotate-signer-before-migrating
format: 2
title: Payout vault's operator path is closed while the deployment is uninitialized
status: candidate
severity: INFORMATIONAL
justification: The owner and operator are unset at the block, so no signature is checked and nothing breaks by migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: roles
  call: "0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, as is the operator, so initialize has not run
  for: [what, evidence-2, justification]
- id: operator-shape
  selector: "0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7"
  fn: operator()
  says: the code stores an operator beside sweep(address,address,uint256) and an EIP-712 domain, the payout-authority shape
  for: [what]
- id: upgrade-shape
  selector: "0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7"
  fn: proxiableUUID()
  says: the contract is a UUPS implementation with an upgrade interface
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L500
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified payout vault (sweep, an operator role, an EIP-712 domain, UUPS upgrade) is uninitialized at the block: the owner and operator read zero, so no signature is checked and nothing breaks by migration.

## Evidence

- The [code](https://etherscan.io/address/0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7#code) carries `operator()`, `sweep(address,address,uint256)`, an EIP-712 domain, a UUPS upgrade interface and Ownable2Step.
- `owner()` and `operator()` read the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7)).

## Reviewer notes

### Mechanism

The dispatch decodes to an Ownable2Step + UUPS payout vault: sweep(address,address,uint256), an operator role, an EIP-712 domain for the signed payout path the sweep's eq_storage flagged (the recovered-compared-with-stored shape; the exact consumer is not decoded), and the ERC-1967 errors beside it. The deployment is the uninitialized implementation (the EIP-1967 slot reads zero, owner zero). Under EIP-8151, once live, the compared key's account taking code stops that path until re-keyed or upgraded.

### Checks

- eth_getCode at block 26,590,000: 7,294 bytes; no EIP-7702 designator; Sourcify and Blockscout hold no verified source
- eip712Domain() answers; pendingOwner() reads zero
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Which stored value the recovered signature must match once initialized (the operator or a separate signer), and who will initialize it.
