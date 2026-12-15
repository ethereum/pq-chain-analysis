---
id: balancerpoolvault-29609b3f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29609b3fd68c647c3a619e69de386f2f02ee26e6'
  name: BalancerPoolVault
  code: verified
  code_url: https://etherscan.io/address/0x86858b3d33e01842715a5c9c757de9f7e18e3390#code
  proxy_of: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  copies: 2
  family: b0e647fc94511ca30662c7dc8dc92ee8
  upgradeable: 'yes'
  admin: '0x581ae43498196e3dc274f3f23ff7718d287bc2c6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: BalancerPoolVault.sol
  line: 9
  has: contract BalancerPoolVault is BaseVault {
  says: the contract's name
  for:
  - name
- id: permit-head
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: draft-ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: the signed function is permit
  for:
  - what
- id: permit-body
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 75
  has: function permit(
  says: the whole body of permit
  for:
  - justification
  - what
- id: permit-recover
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer from v, r, s
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: require(signer == owner,
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: draft-ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - what
- id: no1271
  selector: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the implementation's code
  for:
  - what
- id: approve-head
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount)
  says: the direct function is approve
  for:
  - action
  - what
- id: approve-owner
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: ERC20Upgradeable.sol
  line: 142
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: ERC20Upgradeable.sol
  line: 143
  has: _approve(owner, spender, amount);
  says: approve does the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x29609b3fd68c647c3a619e69de386f2f02ee26e6'
  fn: totalSupply()(uint256)
  is: '5011044162201812844'
  says: total supply read through the address
  for:
  - what
- id: ecrecover
  source: '0x86858b3d33e01842715a5c9c757de9f7e18e3390'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover function called by permit uses the ecrecover precompile
  for:
  - evidence-1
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
- who: r-0x29609b3f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:71-74) recovers via ecrecover (ECDSAUpgradeable.sol:152), requires signer == owner, then approves; 1271 selector absent; direct approve at ERC20Upgradeable.sol:141-143."
  claims: "50224d9ac2030452de27cb19c268bb4743537b39d66bbc2bc7ff5558474541f3"
related: []
---

## What happens

permit recovers the signer with ECDSA (ecrecover) and requires it to equal the owner, then approves the spender. No ERC-1271 selector is in the code. An account that takes real code can no longer permit; its direct approve call still works. Total supply reads 5011044162201812844.

## Evidence

- [permit](https://etherscan.io/address/0x86858b3d33e01842715a5c9c757de9f7e18e3390#code) recovers the signer and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x86858b3d33e01842715a5c9c757de9f7e18e3390#code) takes the owner from the caller and approves.

## Reviewer notes

### Mechanism

permit-body shows the whole function; permit-recover and permit-cmp show the recovery and the comparison with the owner; approve-owner and approve-act show the direct call. ecrecover shows the library recovery that permit calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no1271 reads the code of the implementation for the ERC-1271 selector and finds it absent; permit-body holds no call to the signer's account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
