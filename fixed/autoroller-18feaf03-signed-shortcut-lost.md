---
id: autoroller-18feaf03-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses the signed permit but keeps approve by a direct call; nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  name: AutoRoller
  code: verified
  code_url: https://etherscan.io/address/0x18feaf033ef3cafa61a11059c168e180b67e5aba#code
  copies: 8
  family: ec2bd9bb1f5ad227bec4c9e4ac2b93a5
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to approve spenders directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  file: lib/morpho-core-v1/lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  file: lib/morpho-core-v1/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 154
  - 156
  has: recoveredAddress == owner
  says: the recovered address must be the share owner, whose own allowance is then set
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  file: lib/morpho-core-v1/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-sel
  selector: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: no-1271
  selector: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - notes
- id: supply
  call: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - evidence-2
  - what
- id: maturity
  call: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: maturity()(uint256)
  is: '4294967295'
  says: 'maturity is the not-set marker: no series is active'
  for:
  - notes
- id: asset-bal
  call: '0x5b487e3fcd7660d59f5af7cd6e56d6708a4b40ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  is: '0'
  says: the vault holds none of its asset token
  for:
  - evidence-2
- id: asset
  call: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: asset()(address)
  is: '0x5B487e3fcD7660d59F5af7cD6E56D6708a4b40cE'
  says: the vault's asset token
  for:
  - evidence-2
- id: last-settle
  call: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  fn: lastSettle()(uint256)
  is: '0'
  says: the vault has never settled a series
  for:
  - notes
- id: import
  source: '0x18feaf033ef3cafa61a11059c168e180b67e5aba'
  file: lib/auto-roller/src/AutoRoller.sol
  line: 4
  has: import { ERC20 } from "solmate/src/tokens/ERC20.sol";
  says: AutoRoller builds its shares on solmate's ERC20
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-18feaf03, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AutoRoller vault (solmate ERC20 shares): permit recovers the signer with ECDSA and compares it
    with the owner, no ERC-1271; approve stays direct. A holder whose account takes real code loses only permit.
    A migration notice: INFORMATIONAL PQ-19 (was LOW). The card states the vault is empty at the block (no shares,
    no asset, maturity unset); deposits stay possible, so the path can be used again. The source checks cite the
    byte-identical solmate copy vendored under lib/morpho-core-v1 (same cited lines). 7 other direct deployments
    by the same deployer are their own contracts, not covered here. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the owner by ecrecover (solmate ERC20.sol:130,154-156) while approve (68-69) stays open by direct call; AutoRoller overrides neither, has no 1271, supply 0"
  claims: "3d5075b090c6c2ff94949475b91691e63cf322fc8b4e3899a5ef1be64815204e"
related: []
---

## What happens

This Sense auto-roller vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps permits working. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x18feaf033ef3cafa61a11059c168e180b67e5aba#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0x18feaf033ef3cafa61a11059c168e180b67e5aba#readContract) is 0 at the block, and the vault holds none of its asset token.

## Reviewer notes

### Mechanism

AutoRoller is a solmate ERC4626 vault whose shares are a solmate ERC20. permit (ERC20, lines 116-159) builds the EIP-712 Permit digest, recovers it with ecrecover, requires the recovered address to be non-zero and equal to owner, and sets that owner's allowance. approve (lines 68-69) sets the caller's allowance with no signature, so the same act stays open by a direct call. AutoRoller does not override permit or approve. Redeem, withdraw and eject check allowance or msg.sender, not a signature. At block 26,438,999 totalSupply is 0, maturity is unset (no active series) and lastSettle is 0 (roll never completed a settle), and the vault holds 0 of its asset token. The verified source holds two copies of solmate's ERC20 (solmate/ and lib/morpho-core-v1/lib/solmate/); they differ only in comments and the cited lines are the same text in both; the checks cite the second because the checker cannot name the first uniquely.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit has no code-size branch (lines 154-156).
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards the available gas; no fixed gas amount is given in the source.
- Ruled out: a pooled loss: totalSupply is 0 and the asset balance is 0 at the block, so no holder relies on permit today.
- Ruled out: the row's other copies of this code (7 more): not listed in the dossier and not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
