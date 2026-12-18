---
id: contract-0d680831-rotate-signer-before-migrating
format: 2
title: Cyan's dormant ApeCoin plan signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant, but an upgrade restores it; the key then stops counting once its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d68083147e52207892c818b0be5788b2ccc5fdf#code
  proxy_of: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateCyanSignerAddress before its holder moves that account to real code or the
  signed plan code returns.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  says: the proxy runs implementation 0x49292f3f at the block
  for:
  - evidence-2
  - what
- id: old-verify
  source: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  file: contracts/main/CyanApeCoinPlan.sol
  line: 574
  has: if (signedHash.recover(signature) != cyanSigner) revert InvalidSignature();
  says: the earlier code reverts unless the recovered signer is the stored cyanSigner
  for:
  - evidence-1
  - justification
  - what
- id: old-bayc-call
  source: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  file: contracts/main/CyanApeCoinPlan.sol
  line: 157
  has: verifySignature(planId, signedBlockNum, loanAmount, tokenId, BAYC_POOL_ID, rewardStakeToCyanVault, signature);
  says: createBaycPlan checks the signature before opening the plan
  for:
  - evidence-1
- id: old-cyan
  source: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  file: contracts/main/CyanApeCoinPlan.sol
  line: 145
  has: '@param signature Signature from Cyan'
  says: the source names the signature as Cyan's
  for:
  - what
- id: old-rotate
  source: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  file: contracts/main/CyanApeCoinPlan.sol
  lines:
  - 644
  - 647
  has: cyanSigner = _cyanSigner;
  says: updateCyanSignerAddress replaces the stored signer, for DEFAULT_ADMIN_ROLE
  for:
  - action
- id: old-bayc
  selector: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  fn: createBaycPlan(uint256,uint32,uint224,bool,uint256,bytes)
  says: the earlier implementation has the signed createBaycPlan
  for:
  - what
- id: old-slot-cc
  bytecode: '0x6c672100d53178e0b149b8a402e703ecdc3b4e06'
  has: 60cc54
  says: the earlier implementation reads storage slot 0xcc
  for:
  - what
- id: new-no-bayc
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: createBaycPlan(uint256,uint32,uint224,bool,uint256,bytes)
  absent: true
  says: the running implementation has no createBaycPlan
  for:
  - evidence-2
  - what
- id: new-no-mayc
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: createMaycPlan(uint256,uint32,uint224,bool,uint256,bytes)
  absent: true
  says: the running implementation has no createMaycPlan
  for:
  - what
- id: new-no-bakc-bayc
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: createBakcPlanWithBAYC(uint256,uint32,uint32,uint224,bool,uint256,bytes)
  absent: true
  says: the running implementation has no createBakcPlanWithBAYC
  for:
  - what
- id: new-no-bakc-mayc
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: createBakcPlanWithMAYC(uint256,uint32,uint32,uint224,bool,uint256,bytes)
  absent: true
  says: the running implementation has no createBakcPlanWithMAYC
  for:
  - what
- id: new-no-apecoin
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: createApeCoinPlan(uint256,uint256,bool,uint256,bytes)
  absent: true
  says: the running implementation has no createApeCoinPlan
  for:
  - evidence-2
  - what
- id: bayc-reverts
  call: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  fn: createBaycPlan(uint256,uint32,uint224,bool,uint256,bytes)()
  args:
  - 1
  - 1
  - 1
  - false
  - 26438990
  - 0x
  reverts: true
  says: the proxy reverts a createBaycPlan call at the block
  for:
  - what
- id: slot-cc
  storage: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  slot: '0xcc'
  is: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  says: the proxy still stores signer 0x4477332a in slot 0xcc
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the stored signer has no code yet
  for:
  - notes
- id: rotate-sel
  selector: '0x49292f3f14c002e906cd142e07a94f7a0c5d20db'
  fn: updateCyanSignerAddress(address)
  says: the running implementation keeps updateCyanSignerAddress
  for:
  - action
  - evidence-2
- id: rotate-ok
  call: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  data: '0x97933505000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: 0x
  says: the admin 0xdf576863 can replace the signer at the block
  for:
  - action
  - evidence-2
- id: rotate-other
  call: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  data: '0x97933505000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: is missing role
  says: another address cannot replace the signer
  for:
  - action
- id: admin-role
  call: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: true
  says: 0xdf576863 holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-slot
  storage: '0x0d68083147e52207892c818b0be5788b2ccc5fdf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x891222addfaf54ab043152e651d7908433941374'
  says: the proxy's EIP-1967 admin is the ProxyAdmin 0x891222ad
  for:
  - evidence-3
- id: admin-owner
  call: '0x891222addfaf54ab043152e651d7908433941374'
  fn: owner()(address)
  is: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  says: the ProxyAdmin's owner is 0xdf576863
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  min: 981
  says: the owner has sent 981 transactions, a live key
  for:
  - notes
- id: upgrade-ok
  call: '0x891222addfaf54ab043152e651d7908433941374'
  data: '0x99a88ec40000000000000000000000000d68083147e52207892c818b0be5788b2ccc5fdf0000000000000000000000006c672100d53178e0b149b8a402e703ecdc3b4e06'
  from: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: 0x
  says: the owner can upgrade the proxy back to the earlier signature-checking code at the block
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0d680831-c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (Cyan''s live CyanApeCoinPlan proxy). Dormant PQ-17 notice, INFORMATIONAL: the running
    implementation 0x49292f3f checks no signature, but the stored signer in slot 0xcc remains and the live ProxyAdmin
    owner 0xdf576863 can upgrade back to signature-checking code or call updateCyanSignerAddress first (both pass
    at the block). First draft proposed not-affected; the second refuter showed the path is dormant, not closed
    for good, so it was redone as this notice and its refuter agrees. Holds /bin/bash.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "486fd661f83a3bf3b148c56c6357cea41d191946cdb3f730b76806cccc4c8318"
related: []
---

## What happens

Its earlier code opened ApeCoin staking plans only with a signature from one stored Cyan key; the running code has no such function, so that path is dormant. If the admin restores that code after the key's account takes real code, every signed plan is refused.

## Evidence

- [verifySignature](https://etherscan.io/address/0x6c672100d53178e0b149b8a402e703ecdc3b4e06#code) in the earlier code accepts a plan only when the signature recovers the stored cyanSigner.
- The [proxy](https://etherscan.io/address/0x0d68083147e52207892c818b0be5788b2ccc5fdf) now runs code without the signed plan functions, but still stores the signer and lets its admin replace it.
- Its [ProxyAdmin](https://etherscan.io/address/0x891222addfaf54ab043152e651d7908433941374) owner can point the proxy back at the earlier code.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, admin the ProxyAdmin 0x891222ad, owned by EOA 0xdf576863 with 981 transactions) ran CyanApeCoinPlan 0x6c672100, whose createBaycPlan, createMaycPlan, createBakcPlanWithBAYC/MAYC and createApeCoinPlan call verifySignature, verifyBakcSignature or verifyApeCoinPlanSignature (lines 558-621): each recovers an EIP-191 hash with OpenZeppelin ECDSA and reverts unless it equals cyanSigner. cyanSigner is set in initialize and by updateCyanSignerAddress (DEFAULT_ADMIN_ROLE, lines 644-647). At the block the proxy runs unverified 0x49292f3f, which has none of the five signed selectors and no ecrecover sequence, but keeps updateCyanSignerAddress; slot 0xcc (read by the old code) still holds 0x4477332a, an account with no code and no transactions. The owner 0xdf576863 holds DEFAULT_ADMIN_ROLE and both a rotation and an upgrade back to 0x6c672100 succeed from it in a call at the block. Under EIP-8151 a restored signature check would refuse the stored key once its account has real code; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: no; the ProxyAdmin owner is a live EOA and upgrade(proxy, 0x6c672100) from it succeeds at the block, so the path is dormant, not closed.
- Ruled out: fixed gas: the earlier code's recovery sequence forwards all gas (GAS then STATICCALL), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: ERC-1271 or a second path for the signer: the earlier signature checks compare only the recovered address with cyanSigner (lines 558-621).
- Ruled out: the running code still checking the signer: it lacks the ecrecover sequence and all five signed plan selectors, and a createBaycPlan call reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
