---
id: paradedrop-7942b7e4-rotate-signer-before-migrating
format: 2
title: NFT drop's signed allowlist stops verifying if a stage's signer takes code
status: confirmed
severity: INFORMATIONAL
justification: No stage has a signer at the block, and the owner re-keys stages by updateMintSchedule before any migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  name: ParadeDrop
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7942b7e4425fd1089491c04ebfef283eebcb1af2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44c8621d766c91b5534863764f023cf51a6f057a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Configure stage signers whose accounts stay plain keys, or re-key the stage before the signer's account takes code.
evidence_level: source
checks:
- id: name
  source: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  file: ParadeDrop.sol
  line: 21
  has: contract ParadeDrop is ERC721A, ERC2981, Ownable2Step, ReentrancyGuard, EIP712
  says: the verified contract names itself ParadeDrop
  for: [name]
- id: recover
  source: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  file: ParadeDrop.sol
  line: 356
  has: ECDSA.recover(digest, signature) != stage.signer
  says: a signed allowlist mint must recover to the signer stored for its stage
  for: [what, evidence-1]
- id: unset-guard
  source: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  file: ParadeDrop.sol
  line: 345
  has: stage.signer == address(0)
  says: a stage with no signer reverts before any signature is checked
  for: [what, justification]
- id: rekey
  source: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  file: ParadeDrop.sol
  line: 374
  has: function updateMintSchedule(MintScheduleConfig calldata config) external onlyOwner
  says: the owner alone sets and replaces every stage's signer
  for: [action, justification]
- id: stages
  call: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  fn: allowlistStageCount()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no allowlist stage exists at the block
  for: [what, evidence-2, justification]
- id: team-drop
  call: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  data: "0x0c8d83dd"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: the team-reserved drop is closed and its stored signer is the zero address at the block
  for: [what, evidence-2, justification]
- id: owner-code
  code: "0x44c8621d766c91b5534863764f023cf51a6f057a"
  is: empty
  says: the owner's account is a plain key today, so it can still re-key
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L425
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: team-guard
  source: "0x7942b7e4425fd1089491c04ebfef283eebcb1af2"
  file: ParadeDrop.sol
  lines: [340, 345]
  has: if (!stage.mintOpen) revert SaleClosed();
  says: the team drop also needs its sale open, and it is closed at the block
  for: [what, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mints require recover == stage.signer (ParadeDrop.sol:318, 356); no stage and a closed team drop with zero signer at the block: dormant, owner reopens"
  claims: "3118cabea0ad644958dc748ecb988f1be852236132673e574a3eda331b08d392"
related: []
---

## What happens

A verified NFT drop sells signed allowlist and team mints only against signatures from the signer the owner sets for each stage. At the block no stage exists and the team drop is closed with no signer, so the signed paths are dormant; the owner can open them with a signer that must stay a plain key.

## Evidence

- The [verified code](https://etherscan.io/address/0x7942b7e4425fd1089491c04ebfef283eebcb1af2#code) reverts when a stage's signer is unset and otherwise requires `ECDSA.recover` to match it; only the owner's updateMintSchedule sets signers.
- `allowlistStageCount()` reads 0 and the team drop reads closed with a zero signer at block 26,590,000 ([the account](https://etherscan.io/address/0x7942b7e4425fd1089491c04ebfef283eebcb1af2)).

## Reviewer notes

### Mechanism

mintSignedAllowlist (lines 294-318) needs an open stage and a signature over minter, stage, epoch, quantity, allowance, deadline and nonce that recovers (OZ ECDSA 5.6) to the stage's signer; mintTeamReserved (lines 332-356) does the same for the team drop and also needs its sale open and its window. updateMintSchedule (line 374, onlyOwner) sets stages and signers, so a live owner reopens both. ownerMint is the owner's own act and publicMint sells on other terms, so neither replaces a signed mint.

### Checks

- allowlistStageCount (0), teamReservedDrop (price 0, 1 per transaction, no window, sale closed, no root, zero signer), totalSupply (0), maxSupply (5,000) and the owner's code (empty) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
