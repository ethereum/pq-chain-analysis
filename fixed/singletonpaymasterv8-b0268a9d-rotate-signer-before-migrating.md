---
id: singletonpaymasterv8-b0268a9d-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; an admin or manager can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  name: SingletonPaymasterV8
  code: verified
  code_url: https://etherscan.io/address/0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity: {}
impact: liveness
action: The signer, also the admin, should add a new signer and remove itself before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  file: contracts/singleton/SingletonPaymasterV7.sol
  line: 150
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  file: contracts/singleton/SingletonPaymasterV7.sol
  line: 152
  has: bool isSignatureValid = signers[recoveredSigner];
  says: only a stored signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  file: contracts/singleton/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager adds signers
  for:
  - action
  - justification
  - what
- id: remove
  source: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  file: contracts/singleton/base/MultiSigner.sol
  line: 43
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager removes signers
  for:
  - action
  - justification
- id: gate
  source: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  file: contracts/singleton/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: the setters need the admin or manager role
  for:
  - action
  - justification
- id: signer
  call: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  fn: signers(address)(bool)
  args:
  - '0x803cd3b6f49851df7b8f96b1f4a1f78988f7cb84'
  is: 'true'
  says: this address is a stored signer
  for:
  - what
- id: scode
  code: '0x803cd3b6f49851df7b8f96b1f4a1f78988f7cb84'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: deposit
  call: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  fn: getDeposit()(uint256)
  args: []
  is: '92499100049410681'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
- id: sadmin
  call: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x803cd3b6f49851df7b8f96b1f4a1f78988f7cb84'
  is: 'true'
  says: whether the signer holds the admin role
  for:
  - action
  - justification
- id: smgr
  call: '0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x803cd3b6f49851df7b8f96b1f4a1f78988f7cb84'
  is: 'true'
  says: whether the signer holds the manager role
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0268a9d, the row's refuter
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
    deposit is about 0.092 ETH. The signer, also the admin, should add a new signer and remove itself before its
    account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer 0x803c...cb84, an account without code that holds both the admin and the manager role (scode, sadmin, smgr), calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (add, remove, gate), and installs a new signer without any signature being recovered."
related: []
---

## What happens

This paymaster sponsors user operations only when a stored signer signs them with ECDSA. If that signer's account takes real code, sponsored operations fail until another signer is added; an EIP-7702 delegation keeps working. It holds no ETH; its EntryPoint deposit is about 0.092 ETH.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0xb0268a9d65a1d6b34efef9e9bd4f69e1b16846e4#code) recovers the paymaster signature with ECDSA and accepts it only from a stored signer.

## Reviewer notes

### Mechanism

Both validation modes (SingletonPaymasterV7.sol, lines 150 and 176) recover the signature with OpenZeppelin ECDSA and set the failure bit unless signers[recovered] is true. addSigner and removeSigner (MultiSigner.sol, lines 43-50) are open to holders of the admin or manager role (ManagerAccessControl.sol, line 21). The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the validation only looks up the recovered address.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
