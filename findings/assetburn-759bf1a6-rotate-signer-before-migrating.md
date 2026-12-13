---
id: assetburn-759bf1a6-rotate-signer-before-migrating
format: 2
title: Token migration's access signature stops verifying if its signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Burning is not opened yet; once open, a signer that takes code blocks signed migrations until the owner re-keys.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  name: AssetBurn
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x759bf1a61a6f8549499433a557c75e39feb71127#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x66a0b1cebcf96bbc085f540adafc82a684dcc73a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner, or turn the requirement off, before the signer's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  line: 17
  has: contract AssetBurn is IAssetBurn, Pausable, EIP712
  says: the verified contract names itself AssetBurn
  for: [name]
- id: recover
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  lines: [346, 347]
  has: recovered != signer
  says: while the access requirement is on, a migration needs a signature over the caller and deadline recovering to the stored signer
  for: [what, evidence-1]
- id: unsigned-blocked
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  lines: [176, 177]
  has: if (requireSignature) revert AccessSignatureRequired();
  says: while the requirement is on, the unsigned migrate functions revert, so a user has no direct path around the signature
  for: [what, notes]
- id: rekey
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  lines: [288, 292]
  has: signer = newSigner
  says: the owner replaces the signer, voiding every signature of the old one, and can also turn the requirement off
  for: [action, justification]
- id: opened-guard
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  lines: [312, 316]
  has: if (!opened) revert NotOpened();
  says: every migrate function reverts until burning is opened, and after closeAt
  for: [what, justification, notes]
- id: open-owner
  source: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  file: AssetBurn.sol
  lines: [241, 245]
  has: if (opened) revert AlreadyOpened();
  says: only the owner opens burning, once, for MIGRATION_PERIOD (90 days)
  for: [justification, notes]
- id: opened
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: opened()(bool)
  is: false
  says: burning has not been opened at the block, so no migration runs yet
  for: [what, evidence-2, justification]
- id: close-at
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: closeAt()(uint256)
  is: "0"
  says: no close time is set at the block, as before open()
  for: [notes]
- id: paused
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for: [notes]
- id: required
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: requireSignature()(bool)
  is: true
  says: the access-signature requirement is on at the block
  for: [what, evidence-2, justification]
- id: signer
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: signer()(address)
  is: "0xd53da90b0feea796a1bbc079fb41bd29c3ae6976"
  says: the stored access signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0xd53da90b0feea796a1bbc079fb41bd29c3ae6976"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: owner
  call: "0x759bf1a61a6f8549499433a557c75e39feb71127"
  fn: owner()(address)
  is: "0x66a0b1cebcf96bbc085f540adafc82a684dcc73a"
  says: the immutable owner, who opens burning and re-keys the signer
  for: [admin, notes]
- id: owner-code
  code: "0x66a0b1cebcf96bbc085f540adafc82a684dcc73a"
  is: empty
  says: the owner is a plain key at the block, so it can call open and setSigner directly
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L433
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
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (AssetBurn.sol:346-347) compares with the stored signer, setSigner (288) re-keys; opened() false makes the path dormant and open() (241) reopens it"
  claims: "97c2bfcc797ef31a558a54620d3628ffee31e5f0750c9a59f07478b0fa6a37b6"
related: []
---

## What happens

A token-migration contract burns old tokens for a new one. While its access requirement is on, as it is, each burn needs a signature over the caller and deadline from the stored signer. Burning has not been opened yet, so the signed path is dormant until the owner opens it.

## Evidence

- The [verified code](https://etherscan.io/address/0x759bf1a61a6f8549499433a557c75e39feb71127#code) reverts InvalidAccessSignature unless the recovered signer equals `signer`; only the owner's setSigner re-keys it.
- `opened()` reads false, `requireSignature()` true and `signer()` 0xd53da90b…6976, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x759bf1a61a6f8549499433a557c75e39feb71127)).

## Reviewer notes

### Mechanism

The four migrate functions share _migrate (lines 311 to 316), which requires not paused, opened and block time up to closeAt. The two signed ones first call _checkAccess (line 339), which returns at once while `requireSignature` is false and otherwise recovers an EIP-712 signature over (caller, deadline) with OZ ECDSA.tryRecoverCalldata and requires it to equal the stored `signer`; the code never asks the signer's account through ERC-1271. While the requirement is on, the two unsigned functions revert (line 177), so no user path avoids the signature. Under EIP-8151 a signer account with real code blocks every migration until the owner re-keys with setSigner or lifts the requirement.

### Checks

- Sourcify full match. The owner is immutable (line 35) and a plain key at the block.
- The signed path is dormant: `opened()` is false and `closeAt()` 0, so every migrate function reverts NotOpened. The owner opens burning once with open() (line 241) for 90 days, extendable by extendClose. Not paused at the block.
- Ruled out: a direct twin for the signer. The signer only authorizes callers; the owner's way around it (setRequireSignature(false)) is an owner setting, not the signer's own act.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; the guard read (opened false) makes the signed path dormant, rating stands; open questions on the key's operator and the old supply dropped, as neither decides the card.
