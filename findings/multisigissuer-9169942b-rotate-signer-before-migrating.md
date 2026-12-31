---
id: multisigissuer-9169942b-rotate-signer-before-migrating
format: 2
title: MultisigIssuer owner keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until an owner's account takes real code, and the other owners can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  name: MultisigIssuer
  code: verified
  code_url: https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code
  proxy_of: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace any owner key with addOwner and removeOwner before that account takes real code; a 7702 delegation
  keeps working.
evidence_level: source
checks:
- id: clone
  code: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  is: contract
  bytes: 45
  says: '45 bytes of proxy code: a minimal proxy that delegates every call to the address fixed in it'
  for:
  - what
- id: clone-target
  bytecode: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  has: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  says: the proxy's code names the shared MultisigIssuer implementation it delegates to
  for:
  - what
- id: owners
  call: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  fn: getOwners()(address[])
  is:
  - '0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa'
  - '0x21103289e2ba37e27c110303963454bfd057cff1'
  - '0x4fc62805c39ea44086fd8a06954efec6ffceb340'
  says: 'the clone''s stored owner set: three addresses'
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  fn: getThreshold()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - justification
  - what
- id: recover
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol
  line: 108
  has: address currentSigner = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-owners
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol
  lines:
  - 112
  - 114
  has: revert NotOwner(currentSigner);
  says: a recovered address outside the stored owner set reverts the call
  for:
  - evidence-1
  - what
- id: nsignatures
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol
  lines:
  - 124
  - 127
  has: if (len < _threshold) {
  says: a call with fewer signatures than the stored threshold reverts
  for:
  - what
- id: empty-recovery
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: the library reverts when the precompile recovers nothing, so a migrated owner's signature fails the whole
    call
  for:
  - justification
  - what
- id: add-owner
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: project/contracts/multisigs/baseUpgradeable/OwnerManager.sol
  lines:
  - 37
  - 44
  has: function addOwner(bytes[] calldata signatures, AddOwnerData calldata data) external virtual {
  says: a signed call from the current owners can add a replacement key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  source: '0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16'
  file: project/contracts/multisigs/baseUpgradeable/OwnerManager.sol
  lines:
  - 54
  - 64
  has: function removeOwner(bytes[] calldata signatures, DelOwnerData calldata data) external virtual {
  says: a signed call from the current owners can remove an owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-a-code
  code: '0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa'
  is: empty
  says: the first owner's account holds no code
  for:
  - evidence-3
  - justification
- id: owner-b-code
  code: '0x21103289e2ba37e27c110303963454bfd057cff1'
  is: empty
  says: the second owner's account holds no code
  for:
  - evidence-3
  - justification
- id: owner-c-code
  code: '0x4fc62805c39ea44086fd8a06954efec6ffceb340'
  is: empty
  says: the third owner's account holds no code
  for:
  - evidence-3
  - justification
- id: mints-ran
  call: '0x9169942befcea98d355aebbdfda9d6d1f532da7e'
  fn: burnAllowance()(uint256)
  is: '699000000000000000000000'
  says: 'a positive burn allowance, which only a signed mint raises: the signed path has run'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9169942b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice on the live clone of the MultisigIssuer
    implementation. Its three stored owners (all codeless EOAs, threshold 2) sign by plain ECDSA with no ERC-1271
    path in any encoding, so each owner key must be replaced via the live, role-free addOwner/removeOwner before
    that account takes real code; a 7702 delegation keeps signing. In use: the 699,000-unit burn allowance only
    the signature-gated mint raises. Liveness: after one owner migrates, two of three still meet threshold; with
    a second unrotated migration the issuer is stuck. No project or label verified; the action addresses the owner
    key holders.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: ECDSA-only recovery to three stored owners at threshold two, signed addOwner/removeOwner the only owner change, no ERC-1271 path, owners codeless \u2014 PQ-17 fits."
  claims: "e47cb5ed69a875d73487277547c93edd19552bd2e6d42db0785691c3ec2547f0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three stored owners sign every call by plain ECDSA, and any two can replace the third. mint, burn and managedTransfer take any caller, so users can't make an owner vouch; nothing locks while two keys sign: INFORMATIONAL."
  claims: "4ab8bdffdefa9f86708cf2d8f09683dcac65aa0fc9c8479e70dedc9e83717072"
related: []
---

## What happens

A minimal proxy of a RuBa mint issuer: signatures must recover by plain ECDSA to stored owners. Two of its three owners must sign; an owner whose account takes real code loses its signature until the others swap in a fresh key. Its burn allowance shows signed mints have already run.

## Evidence

- The [verified source](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code) recovers each signature with plain ECDSA and reverts unless it matches a stored owner.
- `addOwner` and `removeOwner` let the current owners swap a key by signed call ([code](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code)).
- Its three owner accounts hold no code today ([proxy](https://etherscan.io/address/0x9169942befcea98d355aebbdfda9d6d1f532da7e)).

## Reviewer notes

### Mechanism

This address is a 45-byte EIP-1167 clone of the MultisigIssuer implementation (clone, clone-target). initialize (MultisigIssuer.sol, lines 36-48) set the owner list and threshold through _setupOwners (OwnerManager.sol, lines 191-215). mint, burn, managedTransfer, delegateAllowance, the role grants, reject and the owner functions all call _checkSignatures (MultisigLogic.sol, lines 103-117): at least the stored threshold of signatures (lines 124-127), each recovered with plain ECDSA (line 108), each recovered address in the stored owner mapping (lines 112-114), or it reverts. The owner set changes only through addOwner (OwnerManager.sol, lines 37-44) and removeOwner (lines 54-64): at a threshold of two, any two current owners can remove or replace a third. Under EIP-8151 a recovery whose account holds real code returns nothing and the library reverts on that (empty-recovery), so a call carrying the migrated owner's signature fails; a 7702 delegation still recovers. Nothing else changes owners or repairs the contract: the clone's target is fixed in its code, the implementation has no upgrade function, and the role-gated functions set allowances, not owners. At the block the three owner accounts hold no code, so nothing has broken yet; a positive burn allowance, which only a signed mint raises, shows the signed path has run (mints-ran). If two owners migrate without rotating, no pair of remaining signatures reaches the threshold, and the mint, burn and transfer paths stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account holds code: the source's only signature check recovers each signature with ECDSA and reverts unless the recovered address is in the stored owner mapping (recover, match-owners).
- Ruled out: an owner already migrated: all three owner accounts hold no code at the block (owner-a-code, owner-b-code, owner-c-code).
- Ruled out: a second copy of this code taking unsigned calls at the storage-default threshold: the stored set is three owners at threshold two (owners, threshold).
- Ruled out: a repair path that needs no signatures: none - only the signed addOwner and removeOwner write the owner mapping, the clone's target is fixed in its 45 bytes, and the implementation has no upgrade function (add-owner, remove-owner, clone, clone-target).
- Ruled out: a copy nobody uses: a positive burn allowance, which only a signed mint raises, shows the signed path has run (mints-ran).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
- 2026-12-28: re-read under the lead's rule on #6053 (8156445080): users send mint, burn and managedTransfer with the owners' signatures themselves: unfixed third-party; nothing locks, so INFORMATIONAL.
- 2026-12-31: confirmed (#6858).
