---
id: contract-02225f06-rotate-signer-before-migrating
format: 2
title: Referral claims stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  code: bytecode
  code_url: https://etherscan.io/address/0x02225f0666f65e1ecd80632e2774dfe2caeaf48b#code
  proxy_of: '0x5850d1fd28c9237cc575725ef602109343faa859'
  copies: 2
  family: 3a721ea0018ae2c84e73564af0785f74
  upgradeable: 'yes'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Referral Claim
  - 1.0.0
  - 1
  - '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain is named Referral Claim
  for:
  - what
- id: members
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has one member
  for:
  - justification
  - what
- id: member
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x187884246185d246fe424182a14ed8b2e0d6fef6'
  says: the signer key is 0x1878...fef6
  for:
  - what
- id: signer-code
  code: '0x187884246185d246fe424182a14ed8b2e0d6fef6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: invalid
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  from: '0x5c52516e8ca6380588b0bda6cd41f08847e893a6'
  data: '0xf92970eb000000000000000000000000000000000000000000000000000000e8e339922700000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000005c52516e8ca6380588b0bda6cd41f08847e893a600000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be4000000000000000000000000000000000000000000000000000000000000000041ac985e4fe3201e5f8fe024bf64aabc5b07e36685f7cba3559ab33eff64b4295a4822d6142b9c362e84d58d3e85bc5b14412ce21600104edec5bdfa2b355e78e41c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signer
  says: a claim whose signature does not recover a SIGNER_ROLE holder reverts with Invalid signer
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xd23c921737fb1de0e88621232226109c6d4178d5ae10d9e7bf7b2e933b819856'
  to: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  ok: true
  says: a real signed batch claim to this address succeeded
  for:
  - evidence-1
- id: no1271
  selector: '0x5850d1fd28c9237cc575725ef602109343faa859'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-legacy
  selector: '0x5850d1fd28c9237cc575725ef602109343faa859'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: role-admin
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-holds
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: true
  says: 0xee7b...4ae8 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: 211
  says: the admin account is in use (211 transactions)
  for:
  - notes
- id: grant-ok
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  from: '0x5c52516e8ca6380588b0bda6cd41f08847e893a6'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  reverts: true
  says: an account without the admin role cannot grant SIGNER_ROLE
  for:
  - evidence-2
- id: grant-sel
  selector: '0x5850d1fd28c9237cc575725ef602109343faa859'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
- id: revoke-sel
  selector: '0x5850d1fd28c9237cc575725ef602109343faa859'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
- id: unpaused
  call: '0x02225f0666f65e1ecd80632e2774dfe2caeaf48b'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: ecdsa-bound
  bytecode: '0x5850d1fd28c9237cc575725ef602109343faa859'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation carries the ECDSA library's bound on s, used before calling the ecrecover precompile
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02225f06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x02225f06 is an unverified Referral Claim contract whose claim and
    batch claim revert ''Invalid signer'' unless an ECDSA signature recovers to the one key holding the signer role
    (0x1878..fef6, no code), with no ERC-1271 and all gas forwarded; the admin 0xee7b..4ae8 (no code, nonce 211)
    can grant the role to a new key: PQ-17 migration notice, INFORMATIONAL. A real claim paid out. Bytecode evidence
    only, so it stays a candidate; whose is empty. The refuter agreed with no objections. No corrections by the
    reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads settle it: SIGNER_ROLE has one codeless member, the cited claim's own signature with a new nonce reverts Invalid signer, no ERC-1271, and the active admin can grant/revoke the role."
  claims: "b844d79cd0a07b9a2e4874696e8d61877a942ba7c1bb3aec793377bab55ffd5b"
related: []
---

## What happens

This referral claim contract pays a claim only with an ECDSA signature from the one key that holds its signer role. If that key's account takes real code, claims stop until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- Claims like [this one](https://etherscan.io/tx/0xd23c921737fb1de0e88621232226109c6d4178d5ae10d9e7bf7b2e933b819856) succeed; the same signature on another claim reverts with Invalid signer.
- The [admin](https://etherscan.io/address/0xee7b429ea01f76102f053213463d4e95d5d24ae8) holds the default admin role, which grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy runs unverified code (an OpenZeppelin AccessControlEnumerable, Pausable, UUPS and EIP-712 build; domain name Referral Claim). The batch claim function 0xf92970eb checks the deadline (Claim expired), the claim nonce (Claim already claimed), then recovers the EIP-712 signature with ECDSA and requires the recovered address to hold SIGNER_ROLE (Invalid signer). SIGNER_ROLE has one member, 0x1878...fef6, an account without code, which is the address recovered in the three claims of the last 90 days. Its role admin is DEFAULT_ADMIN_ROLE, held by one account without code, 0xee7b...4ae8 (nonce 211), which can call grantRole and revokeRole. A simulated claim with the real signature and a changed nonce reverts with Invalid signer, so the recovered address is checked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a closed path: the contract is not paused at the block and was called 3 times in the 90 days before it.
- Ruled out: a fixed gas amount for the recovery: the scan found no constant gas on the call, and no replay is listed; not checked further without source.
- Ruled out: a direct path: emergencyWithdraw(address) exists for the admin, but a claim to a user has no path without the signer's signature that the code shows; this is why the card avoids saying funds lock.
- Ruled out: whose money the 0.001 ETH it holds is: not established, left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
