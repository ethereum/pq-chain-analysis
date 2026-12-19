---
id: qlock-d1866aec-rotate-signer-before-migrating
format: 2
title: Vault NFT's mint vouchers stop verifying if its signer's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  name: QLock
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1866aec345c085ba786b56e7cf7e41eae3df3f0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82782942e06bc9da074fa6364e18b1d8c2583ad1"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new voucherSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  file: QLock.sol
  line: 37
  has: contract QLock is ERC721, ERC2981, EIP712, Ownable
  says: the verified contract names itself QLock, a vault NFT with a Winternitz one-time-signature vault
  for: [name]
- id: recover
  source: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  file: QLock.sol
  line: 122
  has: ECDSA.recover(digest, signature) != voucherSigner
  says: minting against a voucher requires the signature to recover to the stored voucherSigner
  for: [what, evidence-1]
- id: wots
  source: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  file: QLock.sol
  lines: [212, 228]
  has: WOTS.commitmentOf(sig, m, vaultKeyTag(tokenId, nonce)) != key
  says: unlocking a locked token verifies a hash-based Winternitz signature against the stored commitment, which ecrecover never touches
  for: [what, justification]
- id: rekey
  source: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  file: QLock.sol
  lines: [99, 101]
  has: voucherSigner = signer_
  says: the owner alone replaces the voucher signer
  for: [action, justification]
- id: signer
  call: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  fn: voucherSigner()(address)
  is: "0xb8317041520362170b285ab25c54a3652f131d27"
  says: the stored voucher signer at the block
  for: [what, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L456
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: signer-code
  code: "0xb8317041520362170b285ab25c54a3652f131d27"
  is: empty
  says: the voucher signer is a plain key today, so it still signs
  for: [what, evidence-2]
- id: mint-closed
  call: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  fn: mintOpen()(bool)
  is: false
  says: minting is closed at the block, so the voucher path is dormant
  for: [what, evidence-2, justification]
- id: reopen
  source: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  file: QLock.sol
  lines: [94, 97]
  has: mintOpen = open;
  says: the owner reopens minting once the art is sealed
  for: [what, justification, notes]
- id: minted
  call: "0xd1866aec345c085ba786b56e7cf7e41eae3df3f0"
  fn: totalMinted()(uint256)
  is: "0x000000000000000000000000000000000000000000000000000000000000074b"
  says: 1,867 of 3,333 are minted, so vouchers could still mint once reopened
  for: [notes]
- id: owner-code
  code: "0x82782942e06bc9da074fa6364e18b1d8c2583ad1"
  is: delegation
  says: the owner is an EIP-7702-delegated account, which still calls its setters under EIP-8151
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == voucherSigner (QLock.sol:122); mintOpen false at the block with supply left, setMintOpen owner-only: dormant as stated"
  claims: "0be7f270e4667572369967929536964bff6c5a1806287f2430037f5197ce6d1e"
related: []
---

## What happens

A verified vault NFT mints only against vouchers signed by the stored voucherSigner, a plain key. Minting is closed at the block; the owner can reopen it. If the signer's account then has real code, mints fail until the owner sets a new signer. Its Winternitz vault locks are unaffected.

## Evidence

- The [verified code](https://etherscan.io/address/0xd1866aec345c085ba786b56e7cf7e41eae3df3f0#code) reverts BadVoucher unless `ECDSA.recover` equals `voucherSigner`, and unlockVault verifies a 67-word WOTS signature against the stored commitment.
- `voucherSigner()` reads 0xb8317041…1d27, a plain key, and `mintOpen()` reads false at block 26,590,000 ([the account](https://etherscan.io/address/0xd1866aec345c085ba786b56e7cf7e41eae3df3f0)).

## Reviewer notes

### Mechanism

mint (lines 114-130) needs mintOpen, a caller that is the transaction origin, an unexpired voucher over minter, price, run and deadline that recovers (OZ ECDSA 5.6) to the stored `voucherSigner`, and public supply left. setMintOpen (lines 94-97) reopens it only while the renderer is sealed, and setVoucherSigner (lines 99-101) re-keys; both are owner-only. teamMint is the owner's reserve, a different act. The vault lock and unlock paths use hash-based one-time signatures, not ECDSA.

### Checks

- voucherSigner and its code (empty), mintOpen (false), totalMinted (1,867), teamMinted (111), maxSupply (3,333), teamReserve (111) and the owner's code (an EIP-7702 delegation) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
