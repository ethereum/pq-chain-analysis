---
id: equoravault-8032ebeb-signed-shortcut-lost
format: 2
title: EquoraVault holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  name: EquoraVault
  code: verified
  code_url: https://etherscan.io/address/0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with a direct call instead of a signed permit.
evidence_level: source
checks:
- id: recover
  source: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  file: EquoraVault.sol
  line: 1489
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  file: EquoraVault.sol
  lines:
  - 1490
  - 1494
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  file: EquoraVault.sol
  lines:
  - 835
  - 837
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  file: EquoraVault.sol
  line: 5039
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: a holder of MINTER_ROLE can mint new tokens
  for:
  - what
- id: supply
  call: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no EVA tokens exist at the block
  for:
  - evidence-2
  - what
- id: minter
  call: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcfdc1a853ff5ae9797571db052a652ae876aff3f'
  is: 'true'
  says: 0xcfdc...ff3f holds MINTER_ROLE at the block
  for:
  - evidence-2
  - what
- id: deploy
  logs: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23405626
  to: 23405626
  count: 2
  has: cfdc1a853ff5ae9797571db052a652ae876aff3f
  says: at deployment the token granted its admin and minter roles to 0xcfdc...ff3f
  for:
  - evidence-2
- id: minter-live
  code: '0xcfdc1a853ff5ae9797571db052a652ae876aff3f'
  is: delegation
  says: the minter is an EOA with an EIP-7702 delegation, so its key is live
  for:
  - notes
- id: no1271
  selector: '0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8032ebeb, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EquoraVault: permit is ECDSA-only, approve stays open. Supply 0, with a live minter. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; supply is zero but the live minter can mint: PQ-19, INFORMATIONAL."
  claims: "b9e508e7c28de6f78ce31d7a73b55b2d4274e4f576721b7fd9090c543ebcbe8d"
related: []
---

## What happens

EquoraVault (EVA) lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist at the block; its minter can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.
- [totalSupply](https://etherscan.io/address/0x8032ebeb104e842f9694c4df7b72e9d2e00b3f3d#readContract) is 0 at the block, and the account given the minter role at deployment still holds it.

## Reviewer notes

### Mechanism

The token is OpenZeppelin 5.4 ERC20Permit. permit (lines 1472-1495) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 1489), reverts unless it equals the owner argument (line 1490) and then sets the allowance. There is no ERC-1271 branch. approve (lines 835-839) sets the caller's allowance with no signature, so a holder whose account takes real code keeps the same act by a direct call. Under the amended EIP-8151 text the holder's account can vouch in the transaction that uses the permit. mint (line 5039) is limited to MINTER_ROLE; 0xcfdc...ff3f was granted both DEFAULT_ADMIN_ROLE and MINTER_ROLE at deployment (block 23,405,626) and still holds the minter role at block 26,438,999; it is an EOA with an EIP-7702 delegation and nonce 10. totalSupply is 0 at the block, so no holder exists yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code has no isValidSignature selector 0x1626ba7e, and permit has no such branch (lines 1472-1495).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover calls ecrecover with all gas (line 1664), so nothing breaks with nobody migrating.
- Ruled out: a closed path: the supply is 0, but the minter role holder can mint, so the permit path can be used again.
- Ruled out: proxy or copies: the dossier lists no copies and the scaffold read no proxy slots.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
