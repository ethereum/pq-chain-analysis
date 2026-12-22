---
id: singletonpaymasterv7-2f392c6d-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; an admin or manager can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  name: SingletonPaymasterV7
  code: verified
  code_url: https://etherscan.io/address/0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have an admin or manager add a new signer with addSigner and remove the old one before the signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  file: src/SingletonPaymasterV7.sol
  line: 170
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  file: src/SingletonPaymasterV7.sol
  line: 172
  has: bool isSignatureValid = signers[recoveredSigner];
  says: only a stored signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  file: src/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager adds signers
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  file: src/base/MultiSigner.sol
  line: 43
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager removes signers
  for:
  - action
  - justification
- id: gate
  source: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  file: src/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: the setters need the admin or manager role
  for:
  - action
  - justification
- id: signer
  call: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  fn: signers(address)(bool)
  args:
  - '0x14808b2a7c3e67706dc603fc9eebbbe6e70eb17b'
  is: 'true'
  says: this address is a stored signer
  for:
  - what
- id: scode
  code: '0x14808b2a7c3e67706dc603fc9eebbbe6e70eb17b'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: deposit
  call: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  fn: getDeposit()(uint256)
  args: []
  is: '9937904144223984'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
- id: sadmin
  call: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x14808b2a7c3e67706dc603fc9eebbbe6e70eb17b'
  is: 'false'
  says: whether the signer holds the admin role
  for:
  - what
- id: smgr
  call: '0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x14808b2a7c3e67706dc603fc9eebbbe6e70eb17b'
  is: 'false'
  says: whether the signer holds the manager role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f392c6d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer must be rotated before its account takes real code. This paymaster sponsors user
    operations only when a stored signer signs them with ECDSA. If that signer''s account takes real code, sponsored
    operations fail until another signer is added; an EIP-7702 delegation keeps working. It holds no ETH; its EntryPoint
    deposit is about 0.0099 ETH. Have an admin or manager add a new signer with addSigner and remove the old one
    before the signer''s account INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paymaster's admin or manager calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (add, remove, gate), and installs a new signer without any signature being recovered. No check shows a live admin or manager; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

This paymaster sponsors user operations only when a stored signer signs them with ECDSA. If that signer's account takes real code, sponsored operations fail until another signer is added; an EIP-7702 delegation keeps working. It holds no ETH; its EntryPoint deposit is about 0.0099 ETH.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0x2f392c6d9ef8de7f151e5bdd1c2ad2b0b8a9781f#code) recovers the paymaster signature with ECDSA and accepts it only from a stored signer.

## Reviewer notes

### Mechanism

Both validation modes (SingletonPaymasterV7.sol, lines 170 and 199) recover the signature with OpenZeppelin ECDSA and set the failure bit unless signers[recovered] is true. addSigner and removeSigner (MultiSigner.sol, lines 43-50) are open to holders of the admin or manager role (ManagerAccessControl.sol, line 21). The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the validation only looks up the recovered address.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA.

### Questions

- Which addresses hold DEFAULT_ADMIN_ROLE and MANAGER_ROLE at block 26,438,999 (RoleGranted/RoleRevoked logs of this address), and are they live? The signer itself holds neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
