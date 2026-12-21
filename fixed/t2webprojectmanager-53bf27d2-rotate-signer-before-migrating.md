---
id: t2webprojectmanager-53bf27d2-rotate-signer-before-migrating
format: 2
title: T2Web sales and fee claims stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; a live admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53bf27d2d1c28efa19d59ae62b23a32224f6e249'
  name: T2WebProjectManager
  code: verified
  code_url: https://etherscan.io/address/0x02bbf0d4062b138bfd84123842fb58a03da97eba#code
  proxy_of: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  copies: 1
  upgradeable: 'yes'
  admin: '0x05a7ec98a84bb2b677dc52418ae26ff7db6df23e'
value:
  usd: 184
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/lib/Signature.sol
  line: 24
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/lib/Signature.sol
  line: 36
  has: require(recoverSigner(message, signature) == signer, "INVALID_SIGNATURE");
  says: the recovered address must equal the expected signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: sig-create
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 123
  has: messageHash.verifySignature(signature_, _signer);
  says: createProject checks a signature of the stored signer
  for:
  - what
- id: sig-buy
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 303
  has: messageHash.verifySignature(signature_, _signer);
  says: buy checks a signature of the stored signer
  for:
  - what
- id: sig-claim
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 391
  has: messageHash.verifySignature(signature, _signer);
  says: claimFee checks a signature of the stored signer
  for:
  - what
- id: setsigner
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  lines:
  - 89
  - 90
  has: function setSigner(address signer_) external onlyAdmin {
  says: setSigner, admin only, writes a new signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyadmin
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 64
  has: 'require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender), "ProjectManager: caller is not admin");'
  says: onlyAdmin requires the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  selector: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: signer
  storage: '0x53bf27d2d1c28efa19d59ae62b23a32224f6e249'
  slot: '0x98'
  is: '0x000000000000000000000000c073afd75cd893096dfb3a5a69d658b30dcd9891'
  says: _signer (slot 152 by the declared layout) is 0xc073…9891
  for:
  - evidence-2
  - what
- id: master
  call: '0x53bf27d2d1c28efa19d59ae62b23a32224f6e249'
  fn: getProjectMaster()(address)
  is: '0xc8407f274ddbaad3341615b90290300adcd60595'
  says: the getter of slot 151 answers the value read there, which confirms the layout
  for:
  - what
- id: master-slot
  storage: '0x53bf27d2d1c28efa19d59ae62b23a32224f6e249'
  slot: '0x97'
  is: '0x000000000000000000000000c8407f274ddbaad3341615b90290300adcd60595'
  says: slot 151 holds _projectMaster
  for:
  - what
- id: signer-code
  code: '0xc073afd75cd893096dfb3a5a69d658b30dcd9891'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: adminrole
  call: '0x53bf27d2d1c28efa19d59ae62b23a32224f6e249'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf3870cb937c2f2cf6f80d941d8ad8a036d1e9595'
  is: true
  says: 0xf387…9595 holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminnonce
  nonce: '0xf3870cb937c2f2cf6f80d941d8ad8a036d1e9595'
  is: 34
  says: the admin account has sent 34 transactions
  for:
  - evidence-3
  - justification
- id: admincode
  code: '0xf3870cb937c2f2cf6f80d941d8ad8a036d1e9595'
  is: empty
  says: the admin account has no code
  for:
  - evidence-3
- id: fee-admin
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 363
  has: if (user == _adminFeeReceiver) {
  says: the admin fee receiver claims its share of the sale money
  for:
  - whose
- id: fee-owner
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 366
  has: if (user == _projectOwners[projectId]) {
  says: project owners claim their share of the sale money
  for:
  - whose
- id: fee-dist
  source: '0x02bbf0d4062b138bfd84123842fb58a03da97eba'
  file: contracts/T2WebProjectManager.sol
  line: 369
  has: if (distributorFee > 0) {
  says: distributors claim their share of the sale money
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-53bf27d2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: T2WebProjectManager proxy: createProject, buy, buyByOperator and claimFee accept only an ECDSA
    signature from the stored signer (no code); the live admin-role holder can replace it with setSigner. No ERC-1271
    path. Holds 0.102 ETH. INFORMATIONAL PQ-17 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (contracts/lib/Signature.sol:36) needs ecrecover == _signer, no 1271; signer 0xc073 has no code; setSigner is onlyAdmin and admin 0xf387 is live (nonce 34)"
  claims: "a73060618b2cb5447dbf91b1b429ab9d1a738f466cf327e5dbedd24bed009506"
related: []
---

## What happens

This proxy lets users create projects, buy items and claim sale fees only with a signature from one stored signer key, checked with ECDSA. If that key's account takes real code, these calls fail until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x02bbf0d4062b138bfd84123842fb58a03da97eba#code) recovers the signer with ecrecover and requires it to equal the stored signer; there is no ERC-1271 path.
- The stored [signer](https://etherscan.io/address/0xc073afd75cd893096dfb3a5a69d658b30dcd9891) is an account without code.
- setSigner replaces the key; the admin role holder [0xf387…9595](https://etherscan.io/address/0xf3870cb937c2f2cf6f80d941d8ad8a036d1e9595) is an account that has sent 34 transactions.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (verified as T2WebProxy) running T2WebProjectManager. createProject, buy, buyByOperator and claimFee hash their arguments and call Signature.verifySignature, which prefixes the hash, recovers the address with ecrecover and requires it to equal _signer. _signer is in slot 152 by the declared layout (Initializable slot 0, two 50-slot gaps, _roles at 101, a 49-slot gap, then _projectMaster at 151 and _signer at 152); getProjectMaster returns the address in slot 151, which confirms the layout. setSigner (onlyAdmin, DEFAULT_ADMIN_ROLE) writes _signer. initialize also writes it, but the proxy is initialized (slot 0 is 1). claimAffiliateReward pays referrers without a signature. The ProxyAdmin 0x05a7…f23e can also upgrade the code; its owner is the same admin-role account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only compares the ecrecover result, and the implementation code has no isValidSignature selector (0x1626ba7e).
- Ruled out: an unset or contract signer: slot 152 holds 0xc073…9891, an account with no code and nonce 0 (never sent a transaction, presumed live).
- Ruled out: a dead admin: 0xf387…9595 has DEFAULT_ADMIN_ROLE, no code and nonce 34; it also owns the ProxyAdmin.
- Ruled out: use of this address: the dossier has no activity leads and no event logs were read, so the card claims neither use nor idleness; the project master 0xc840…0595 reports 9 projects and grants this proxy its OPERATOR_ROLE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
