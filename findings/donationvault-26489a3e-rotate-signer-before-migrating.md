---
id: donationvault-26489a3e-rotate-signer-before-migrating
format: 2
title: DonationVault stops binding payout wallets if its signer moves to code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to code, and the owner can rotate the signer at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  name: "DonationVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26489a3e789670045d9cdf397b38d3b9f29fddf7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before moving the signer's account to code.
evidence_level: source
checks:
- id: recover
  source: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  file: src/DonationVault.sol
  lines: [232, 233]
  has: "recovered != signer"
  says: each wallet binding is recovered with ECDSA and must match the stored signer
  for: [what, evidence-1, justification]
- id: signer
  call: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  fn: signer()(address)
  is: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  says: the stored signer at the block
  for: [what, evidence-1]
- id: signer-code
  code: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: empty
  says: the signer's account has no code today, so it still signs
  for: [justification]
- id: rotate
  source: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  file: src/DonationVault.sol
  line: 398
  has: "function setSigner(address newSigner) external onlyOwner"
  says: the owner replaces the signer at once, voiding bindings that are not due yet
  for: [action, justification, evidence-2]
- id: redeem
  source: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  file: src/DonationVault.sol
  line: 323
  has: "function redeem(bytes32 key, uint256[] calldata itemIds)"
  says: a bound wallet redeems without any signature, so payouts outlive a migrated signer
  for: [what, notes, evidence-2]
- id: held
  call: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  fn: totalDcty()(uint256)
  is: 0
  says: the vault holds no donated $DCTY at the block
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L2
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: no-direct-bind
  source: "0x26489a3e789670045d9cdf397b38d3b9f29fddf7"
  file: src/DonationVault.sol
  line: 264
  has: function cancelBinding(bytes32 key) external onlyOwner
  says: the owner can only cancel a binding; no function binds a wallet without the signature
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: bindWallet requires tryRecover == signer (DonationVault.sol:232-233); owner only cancels bindings (264) or re-keys (398); signer is a plain key"
  claims: "1bc0118456fdaab9c0ca7eb5345d3721cc86a0897ef9324b24b14ef84a2b6677"
related: []
---

## What happens

This vault holds donations until each channel's owner redeems them. The platform binds each channel's payout wallet with a signature from its stored signer, a plain key. If that key's account takes real code, no wallet can be bound until the owner sets another signer; held donations are untouched.

## Evidence

- The [verified source](https://etherscan.io/address/0x26489a3e789670045d9cdf397b38d3b9f29fddf7#code) recovers each
  wallet binding with ECDSA and requires the signer stored in `signer`.
- [`setSigner`](https://etherscan.io/address/0x26489a3e789670045d9cdf397b38d3b9f29fddf7#code) lets the owner replace
  the signer at once; `redeem` pays a bound wallet without any signature.

## Reviewer notes

### Mechanism

`bindWallet` (lines 226-233) hashes the binding with EIP-712, recovers it with `ECDSA.tryRecover` and requires the stored `signer`. A binding waits 24 hours, and a signer rotation voids bindings not yet due. `setSigner` (line 398) is owner-only and refuses the owner as signer. The owner can only cancel bindings (line 264), and no other function binds a wallet, so there is no direct twin. Donations and `redeem` (line 323) check no signature.

### Checks

- eth_getCode at block 26,590,000: 9,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xaebc7898c3774f8a968045bed077a1cf1837f78e
- Sourcify/Blockscout for 0x26489a3e789670045d9cdf397b38d3b9f29fddf7: verified, name DonationVault
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- signer() at block 26,590,000: 0xa79a257d9d046f8da0e708bce8bab970dc420869, a plain key (no code), so the signed path
  is live
- totalDcty() at block 26,590,000: 0, and the address holds no ETH or priced tokens: nothing is locked either way

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).
