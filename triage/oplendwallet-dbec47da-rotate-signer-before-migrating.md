---
id: oplendwallet-dbec47da-rotate-signer-before-migrating
format: 2
title: Lending wallet's backend withdrawals stop verifying while its signer is unset
status: candidate
severity: INFORMATIONAL
justification: The backend signer is unset at the block, so no withdrawal verifies, and the owner re-keys without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  name: OpLendWallet
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbec47dac7b71a00eb0bec53a5164af62b1fa546#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Initialize with a backend signer whose account stays a plain key, or re-key with setBackendSigner before migrating.
evidence_level: source
checks:
- id: name
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 11
  has: contract OpLendWallet is Initializable, OwnableUpgradeable, UUPSUpgradeable
  says: the verified contract names itself OpLendWallet
  for: [name]
- id: recover
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 86
  has: recovered != backendSigner
  says: a withdrawal of the wallet's opLend needs a backend signature over the operation, nonce-bound and single-use
  for: [what, evidence-1]
- id: rekey
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  lines: [44, 47]
  has: backendSigner = signer
  says: the owner alone replaces the backend signer
  for: [action, justification]
- id: signer
  call: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, so initialize(admin, signer) has not run and the backend signer is unset too
  for: [what, evidence-2, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L480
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

A verified lending wallet holds opLend tokens per operation and releases them only against backend signatures that must recover to the stored backendSigner. The owner and the signer are unset at the block, so initialize has not run, no withdrawal verifies, and nothing breaks by migration.

## Evidence

- The [verified code](https://etherscan.io/address/0xdbec47dac7b71a00eb0bec53a5164af62b1fa546#code) reverts InvalidSignature unless the recovered signer equals `backendSigner`; only the owner's setBackendSigner re-keys it.
- `owner()` reads the zero address at block 26,590,000, and no getter in the dispatch answers (the uninitialized state) ([the account](https://etherscan.io/address/0xdbec47dac7b71a00eb0bec53a5164af62b1fa546)).

## Reviewer notes

### Mechanism

OpLendWallet (OZ Initializable + UUPS) is the per-user wallet of the opLend lending operation (the same platform family as the opLend diamond at 0x732c8f84): it holds opLend balance per operation id and moves it on a backend-authorized withdrawal whose recovered signer must equal the stored `backendSigner` (the sweep's eq_storage), optionally whitelisting the destination through the opLend contract's own signed whitelist. initialize(admin, signer) sets both; setBackendSigner (onlyOwner) rotates. At the block the deployment is uninitialized. Under EIP-8151 the signer's account taking real code stops withdrawals until re-keyed; the owner can also upgrade the wallet by UUPS.

### Checks

- Sourcify full match; the EIP-1967 slot reads zero at the block (the implementation, not behind a live proxy)
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).

### Questions

- Whether any proxy of this wallet initializes later, and who holds its admin and backend keys.
