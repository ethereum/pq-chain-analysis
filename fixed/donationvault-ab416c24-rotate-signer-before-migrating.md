---
id: donationvault-ab416c24-rotate-signer-before-migrating
format: 2
title: "DonationVault binds no new wallets if its signer's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the payout signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  name: "DonationVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code
  proxy_of:
  copies: 1
  family: "0x2a7ba58265854834e39a33069b8a5e42c04a837c9a3d67a6dcb300ac17487d89"
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Have the owner call setSigner with a new payout signer before the current signer's account takes real code."
evidence_level: "source"
checks:
- id: bind-recover
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [232, 233]
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();"
  says: binding a payout wallet requires the stored signer's signature over the binding digest
  for: [what, evidence-1]
- id: signer-set
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [398, 400]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the payout signer, bumping the signer epoch
  for: [justification, action]
- id: epoch-bump
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [405, 409]
  has: "signerEpoch = epoch;"
  says: _setSigner increments the signer epoch and then writes the new signer
  for: [evidence-1, notes]
- id: void-pending
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  line: 300
  has: "valid = pending.epoch == signerEpoch || pending.activatesAt <= epochStartedAt[pending.epoch + 1];"
  says: a pending binding from an older epoch counts only if it was due before the rotation
  for: [notes]
- id: redeem-no-signer
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [328, 335]
  has: "address wallet = _activeWallet[key];"
  says: redeem pays the active wallet and checks no signature
  for: [what, notes]
- id: no-1271
  bytecode: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, notes]
- id: no-1271-legacy
  bytecode: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, notes]
- id: signer
  call: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  fn: signer()(address)
  is: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  says: the stored signer at the block
  for: [what, notes]
- id: signer-eoa
  code: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: empty
  says: the signer has no code today, so it still recovers
  for: [what, notes]
- id: signer-nonce
  nonce: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: 0
  says: the signer has sent no transaction, so by the rules its key is presumed live
  for: [notes]
- id: owner
  call: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  fn: owner()(address)
  is: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  says: the owner that can call setSigner
  for: [justification, action]
- id: owner-live
  nonce: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  is: 80
  says: the owner is an account that has sent 80 transactions, so it can act
  for: [justification, action, notes]
- id: pending-owner
  call: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  fn: pendingOwner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no ownership transfer is pending
  for: [notes]
- id: epoch
  call: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  fn: signerEpoch()(uint32)
  is: 1
  says: the signer has not been rotated since deployment
  for: [notes]
- id: total-dcty
  call: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  fn: totalDcty()(uint256)
  is: 0
  says: the vault holds no donated DCTY at the block
  for: [notes]
- id: no-renounce
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [419, 420]
  has: "revert RenounceDisabled();"
  says: renounceOwnership always reverts
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bindWallet (src/DonationVault.sol:232-233) requires tryRecover to equal stored signer; no other function sets a wallet; owner-only setSigner (398) rotates; no ERC-1271"
  claims: "f51de807ed13dbd43ffe33310ce13edbccfa8327061d5a346d70fb59f648b53a"
related: []
---

## What happens

This donation vault binds a channel's payout wallet only against a signature from its stored payout signer. A signer whose account takes real code is no longer recovered, so new bindings stop until the owner sets another; active bindings keep redeeming.

## Evidence

- [bindWallet](https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code) requires the stored signer's signature; [setSigner](https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code) is the owner's rotation and bumps the signer epoch.

## Reviewer notes

### Mechanism

bindWallet hashes the EIP-712 BIND_TYPEHASH digest over the channel key, wallet, per-key nonce and deadline, and requires ECDSA.tryRecover to return the stored signer. The bound wallet activates after BINDING_DELAY; redeem pays the active wallet. setSigner (onlyOwner) writes the signer and increments signerEpoch, which voids pending bindings not yet due at the rotation. Under EIP-8151 a payout signer whose account has real code is not recovered, so bindWallet reverts InvalidSignature until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 320 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2a7ba582`, 1 address of the sweep runs this code.
- Source read from Sourcify (exact match). Ruled out ERC-1271: neither isValidSignature selector is in the code, and bindWallet uses ECDSA.tryRecover only. Ruled out a direct twin: no other function writes a pending or active wallet; cancelBinding only deletes one.
- Signer 0xa79a257d… has no code and nonce 0 (presumed live); owner 0xaebc7898… has no code and nonce 80; pendingOwner is unset; signerEpoch is 1. The vault holds no DCTY (totalDcty 0).
- renounceOwnership reverts, so an owner always exists to rotate.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): title no longer reads as a present outage; action starts with a verb; added checks for the signer and owner at the block, no ERC-1271, the epoch bump, the voiding rule and redeem; no change to severity or pattern.
