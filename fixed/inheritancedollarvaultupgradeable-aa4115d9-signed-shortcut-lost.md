---
id: inheritancedollarvaultupgradeable-aa4115d9-signed-shortcut-lost
format: 2
title: Inheritance Dollar holders moving to real code lose signed permits and transfers
status: candidate
severity: INFORMATIONAL
justification: Only signed permits and transfers stop for holders who move to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  name: InheritanceDollarVaultUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x0a5ace6e1f76a4f750e5946992279a7d274db467#code
  proxy_of: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade permit and transferWithInheritanceBySig to accept ERC-1271 signatures, or tell holders to use the
  direct calls.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  lines:
  - 480
  - 481
  has: address signer = ECDSA.recover(digest, v, r, sSig); require(signer == owner, "bad-signature");
  says: permit sets an allowance only if ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-gate
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  line: 473
  has: if (registry.isInitialized(owner)) _revertOwnerDisabled();
  says: permit's only guard before the signature is the registry check on the owner
  for:
  - what
- id: bysig-ecdsa
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  line: 710
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: transferWithInheritanceBySig recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  lines:
  - 491
  - 497
  has: _allowances[owner][spender] = amount;
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: twi
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  lines:
  - 645
  - 659
  has: return _executeTransferWithInheritance(sender, to, amount, waitSeconds, characteristic, nowTs);
  says: transferWithInheritance does the same transfer for msg.sender without a signature
  for:
  - action
  - justification
  - what
- id: security-v2
  call: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  fn: securityV2()(bool)
  is: true
  says: the token runs in its current (V2) mode at the block
  for:
  - what
- id: upgrade-auth
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  line: 180
  has: function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}
  says: an UPGRADER_ROLE holder can upgrade the token
  for:
  - action
- id: upgrader-role
  call: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x39c4446f661db7d2f56ebdc8f0ad8983c563a4e5'
  is: true
  says: the Safe holds UPGRADER_ROLE
  for:
  - action
  - evidence-2
- id: admin-role
  call: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x39c4446f661db7d2f56ebdc8f0ad8983c563a4e5'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: safe-threshold
  call: '0x39c4446f661db7d2f56ebdc8f0ad8983c563a4e5'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two owner signatures
  for:
  - action
  - evidence-2
- id: safe-balance
  call: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  fn: totalBalanceOf(address)(uint256)
  args:
  - '0x39c4446f661db7d2f56ebdc8f0ad8983c563a4e5'
  is: '10000000000000000000000000000'
  says: the Safe holds 10,000,000,000 IND
  for:
  - evidence-2
- id: supply
  call: '0xaa4115d9921c2d63e1b014581cac4318a1d132f2'
  fn: totalSupply()(uint256)
  is: '10000003000004445046743357722'
  says: the total supply is about 10,000,003,000 IND
  for:
  - evidence-2
- id: name
  source: '0x0a5ace6e1f76a4f750e5946992279a7d274db467'
  file: contracts/InheritanceDollarVaultUpgradeable.sol
  line: 17
  has: contract InheritanceDollarVaultUpgradeable is
  says: the verified source declares the contract InheritanceDollarVaultUpgradeable
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa4115d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: others hold about 3,000 IND (supply 10,000,003,000 vs the Safe''s 10,000,000,000),
    not about 3; the card should say about 3,000; whose: the Safe holding nearly all IND is a contract that never
    could use these signed paths; the holders the notice concerns hold about 3,000 IND, so whose should be users,
    not operator (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Inheritance Dollar permit and transferWithInheritanceBySig are ECDSA-only,
    direct approve and transfer open. The refuter''s objections are resolved: evidence-2 says about 3,000 IND outside
    the Safe, whose is a question; reopened once to add the verified name.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "032f586baf2f7d641356a3a981585287b2cc273e2279b94019f3191047523b63"
related: []
---

## What happens

The Inheritance Dollar token accepts a holder's ECDSA signature for permit and for signed inheritance transfers; no pause guards either path. A holder whose account takes real code loses both; approve and transferWithInheritance still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0x0a5ace6e1f76a4f750e5946992279a7d274db467) and transferWithInheritanceBySig accept a signature only if ECDSA recovers the holder; there is no ERC-1271 branch.
- The team's [Safe](https://etherscan.io/address/0x39c4446f661db7d2f56ebdc8f0ad8983c563a4e5), two of three owners, can upgrade the token and holds all but about 3,000 of its 10,000,003,000 IND.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of InheritanceDollarVaultUpgradeable 0x0a5ace6e (UUPS). permit (lines 470-489) refuses owners registered in the key registry (line 473), then compares ECDSA.recover of the EIP-712 digest with owner (lines 480-481) and sets the allowance. transferWithInheritanceBySig (lines 617-643) does the same with _recoverTransferWithInheritanceSigner (line 710) and requires signer == from (line 638). OZ ECDSA calls the ecrecover precompile with all gas (ECDSA.sol line 142). The direct paths approve (line 491) and transferWithInheritance (line 645) take msg.sender and the same registry gate. securityV2 is true at the block: the token runs on registry 0x43204fe5, whose consent and statement checks use SignatureChecker (ERC-1271 for signers with code). _authorizeUpgrade (line 180) needs UPGRADER_ROLE, held by Safe 0x39c4446f (1.4.1, threshold 2 of 3), which also holds DEFAULT_ADMIN_ROLE and MINTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit or transferWithInheritanceBySig: both use ECDSA.recover only (lines 480, 710).
- Ruled out: a break with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all gas; no fixed gas amount.
- Ruled out: the registry's own signed paths (initKeysWithConsent, confirmBinding, rotateWithConsent, signAnnualBalance): INDRegistryV2 lines 229 and 418 use SignatureChecker.isValidSignatureNow, which asks a signer with code through ERC-1271 with the full signature; not affected.
- Ruled out: an unused address: totalSupply is about 10,000,003,000 IND at the block and the proxy points at 0x0a5ace6e, upgraded at block 26,386,820 and re-initialized (initializeV2) by the Safe at block 26,387,680 (tx 0x61ed5727...).
- Ruled out: a closed path: the contract has no pause; permit is refused only to owners registered in the key registry.

### Questions

- Who holds the about 3,000 IND outside the team's Safe (totalSupply minus the Safe's balance at the block): user accounts that could sign a permit, or the team's own accounts? No Transfer logs of the token were found from block 25,700,000 to the pinned block, so its holders were not listed; until then whose money the signed paths concern is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
