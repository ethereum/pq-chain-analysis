---
id: bankrlaunchpadregistry-893bfef8-rotate-signer-before-migrating
format: 2
title: Launch registry's pad signers stop verifying if their accounts take code
status: candidate
severity: INFORMATIONAL
justification: Each pad's stored signer authorizes its launches, and the pad's operator re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x893bfef8dd523e9cf28f91498ee305cbeb37ac80"
  name: BankrLaunchpadRegistry
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x893bfef8dd523e9cf28f91498ee305cbeb37ac80#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa73215e8226258e1a367c85a728ad346172d6530"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new pad signer with setSigner before the signer's account takes code; the pad's operator can do it at once.
evidence_level: source
checks:
- id: name
  source: "0x893bfef8dd523e9cf28f91498ee305cbeb37ac80"
  file: BankrLaunchpadRegistry.sol
  line: 19
  has: contract BankrLaunchpadRegistry is IBankrLaunchpadRegistry, Ownable2Step, EIP712
  says: the verified contract names itself BankrLaunchpadRegistry
  for: [name]
- id: recover
  source: "0x893bfef8dd523e9cf28f91498ee305cbeb37ac80"
  file: BankrLaunchpadRegistry.sol
  line: 164
  has: _consumeAuthorization(id, signer, launcher, paramsHash, auth)
  says: recording a launch consumes a one-use authorization that must verify against the pad's stored signer
  for: [what, evidence-1]
- id: rekey
  source: "0x893bfef8dd523e9cf28f91498ee305cbeb37ac80"
  file: BankrLaunchpadRegistry.sol
  lines: [106, 108]
  has: _pads[id].signer = signer
  says: each pad's operator alone replaces its signer
  for: [action, justification]
- id: shape
  source: "0x893bfef8dd523e9cf28f91498ee305cbeb37ac80"
  file: BankrLaunchpadRegistry.sol
  lines: [157, 159]
  has: revert BankrSignerUnset
  says: the reserved launchpad refuses to record while its signer is unset
  for: [what, justification]
- id: owner-code
  code: "0xa73215e8226258e1a367c85a728ad346172d6530"
  is: empty
  says: the registry owner is a plain key at the block
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L496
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

A verified launchpad registry records launches for pads, each with a stored signer whose one-use EIP-712 authorization over the launch parameters is consumed at record time. A pad's operator re-keys its signer with setSigner.

## Evidence

- The [verified code](https://etherscan.io/address/0x893bfef8dd523e9cf28f91498ee305cbeb37ac80#code) reverts BankrSignerUnset for the reserved pad without a signer and otherwise consumes the authorization against the stored signer; only the pad's operator re-keys.
- The registry owner reads 0xa73215e8…6530, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x893bfef8dd523e9cf28f91498ee305cbeb37ac80)).

## Reviewer notes

### Mechanism

BankrLaunchpadRegistry tracks launchpads (operator, signer, pause, badge, vanity): the factory calls recordLaunch with the pad's id, and the pad's signer must have signed a one-use authorization over the params hash, verified with OZ SignatureChecker against the pad's stored signer (the sweep's eq_storage). setSigner(uint64, address) is operator-gated. The registry owner is a plain key at the block. Under EIP-8151 a pad signer's account with real code stops its launches until re-keyed.

### Checks

- Sourcify full match; one ecrecover site in the SignatureChecker path
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).

### Questions

- Which pads have signers set at the block, and who operates them.
