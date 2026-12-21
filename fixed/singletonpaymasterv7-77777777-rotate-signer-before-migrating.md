---
id: singletonpaymasterv7-77777777-rotate-signer-before-migrating
format: 2
title: Pimlico paymaster refuses a sponsor signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the admin or a manager can add another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x777777777777aec03fd955926dbf81597e66834c'
  name: SingletonPaymasterV7
  code: verified
  code_url: https://etherscan.io/address/0x777777777777aec03fd955926dbf81597e66834c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 576
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 170
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the sponsor is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 172
  has: bool isSignatureValid = signers[recoveredSigner];
  says: it must be in the signers set
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: the admin or a manager adds signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/base/MultiSigner.sol
  line: 43
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: the admin or a manager removes signers
  for:
  - action
  - what
- id: add-other
  call: '0x777777777777aec03fd955926dbf81597e66834c'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a plain address cannot add a signer
  for:
  - evidence-1
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x777777777777aec03fd955926dbf81597e66834c'
  is: '556000000'
  says: the paymaster holds 556 USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x777777777777aec03fd955926dbf81597e66834c'
  is: '20680000'
  says: the paymaster holds 20.68 USDC
  for:
  - what
- id: guard
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender)) {
  says: onlyAdminOrManager checks only that msg.sender holds the admin or manager role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pimlico SingletonPaymaster V7: sponsorship needs a signature from a stored signer that the owner
    can replace before it takes real code. INFORMATIONAL PQ-17, candidate. It holds 556 USDT and 20.68 USDC; whose
    (operator fee revenue or stray tokens) is not established and stays an open question, as the refuter noted.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paymaster's admin or manager calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (add, remove, guard, add-other), and installs a new signer without any signature being recovered. No check shows a live admin or manager; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

This paymaster sponsors a user operation only when ECDSA recovers a key in its signers set from the paymaster data. If that signer's account takes real code, sponsorships are refused; an EIP-7702 delegation keeps working. It also holds 556 USDT and 20.68 USDC; whose is not established.

## Evidence

- [The paymaster](https://etherscan.io/address/0x777777777777aec03fd955926dbf81597e66834c#code) accepts a sponsorship when the ECDSA-recovered address is in signers; addSigner is admin- or manager-only.

## Reviewer notes

### Mechanism

_validateVerifyingMode and _validateERC20Mode recover the sponsor with OpenZeppelin ECDSA (src/SingletonPaymasterV7.sol line 170) and accept only if signers[recovered] is true (line 172). MultiSigner.addSigner and removeSigner (lines 43-52) are onlyAdminOrManager; a plain address reverts. Under EIP-8151 a signer with real code no longer recovers, so its sponsorships fail; the admin or a manager can add another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the paymaster checks signers[ECDSA.recover] only.
- Ruled out: quantum forgery of a signer key: the first-study card on this address.

### Questions

- Whether the 556 USDT and 20.68 USDC the paymaster holds are the operator's fee revenue from ERC-20 mode or stray user tokens: needs the fee-collection event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
