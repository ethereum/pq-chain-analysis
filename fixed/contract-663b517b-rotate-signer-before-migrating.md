---
id: contract-663b517b-rotate-signer-before-migrating
format: 2
title: TAO bridge signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the role admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  code: bytecode
  code_url: https://etherscan.io/address/0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8#code
  proxy_of: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  bytecode: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  has: 612cb784826117a8565b611f6d576040516320578759
  says: after recovery the code calls the hasRole routine on the recovered address and reverts if it is false
  for:
  - evidence-1
  - justification
  - what
- id: signeruse
  bytecode: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  has: 6020613ca55f395f51905f52905089612bb456
  says: a signed path loads SIGNER_ROLE and passes it to the signature check routine
  for:
  - what
- id: no1271
  bytecode: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: grant
  selector: '0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d'
  fn: grantRole(bytes32,address)
  says: the role admin can grant a role, such as the signer role, to a new key
  for:
  - action
- id: signerrole
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: 0xa94d...8bb5 holds SIGNER_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: adminholds
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: 0xa94d...8bb5 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: keycode
  code: '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: token
  call: '0x74ea431a04460e0a9efc0723c0ede12a9a52f3c3'
  fn: name()(string)
  is: Wrapped TAO
  says: the token the bridge registered is Wrapped TAO
  for:
  - what
- id: mints
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: mintRequestIdCounter()(uint256)
  is: 0
  says: no signed mint has been processed
  for:
  - what
- id: burns
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: burnRequestIdCounter()(uint256)
  is: 0
  says: no signed burn has been processed
  for:
  - what
- id: refunds
  call: '0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8'
  fn: refundRequestIdCounter()(uint256)
  is: 0
  says: no signed refund has been processed
  for:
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
- who: r-663b517b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped TAO bridge proxy (unverified implementation 0x2e112e45): mint, burn and refund messages recover
    an ECDSA signer and require the signer role, held by a live key without code that is also the role''s admin;
    PQ-17 migration notice, INFORMATIONAL, fixed by granting the role to a new key. Refuter agreed with no objections;
    whether another address holds the role stays an open question, so the card remains a candidate.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code recovers via ecrecover then requires SIGNER_ROLE (no 1271); 0xa94d...8bb5 holds signer and default admin roles, has no code; counters and token supply are 0, not paused."
  claims: "635af806bdfcbafb8f0855688ef8be51991cc1dd85de462ed77a472b58fe29ea"
related: []
---

## What happens

This Wrapped TAO bridge accepts signed messages only when the address recovered from the signature holds the signer role. If that key's account takes real code, the recovery fails and signed messages stop; an EIP-7702 delegation keeps working. No message has been processed yet.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d#code) recovers the signer with ECDSA and reverts unless it holds the signer role.
- At the block, [0xa94d…8bb5](https://etherscan.io/address/0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5) holds the signer role and the admin role that grants it, and has no code.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an ERC-1967 proxy. The routine at 0x2bb4 (reached from two places, each loading SIGNER_ROLE from the code at 0x3ca5) checks chain id, a deadline and a used-nonce map, hashes the message with the Ethereum Signed Message prefix, recovers the signer through the ecrecover precompile with all remaining gas (0x2f03), reverts on a zero result, then calls hasRole(role, signer) at 0x17a8 (reads OpenZeppelin AccessControl storage 0x02dd7bc7...) and reverts with 0x815e1d64 if false. The callers then mark the nonce used; one goes on to call the token's mint(address,uint256). By the disassembly (not simulated), one call site lies in the body of burn(bytes,bytes) and the other in a routine (0x27a9) that mint(bytes,bytes) and refund(bytes,bytes) both enter. The role admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE; grantRole and revokeRole are the standard AccessControl functions. At initialization (tx 0x85dcc38b..., block 23,817,971) one EOA, 0xa94d...8bb5, received DEFAULT_ADMIN_ROLE, ADMIN_ROLE and SIGNER_ROLE, and subnet 0 was registered with a Wrapped TAO clone token 0x74ea...f3c3. At the block the mint, burn and refund counters and the token's supply are zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: a direct path: mintByRouter and burnByRouter are gated by ROUTER_ROLE, which the initial admin does not hold; whether anyone else holds it needs logs (see questions). They are a second path the admin can open by granting that role.
- Ruled out: an unused implementation: this address is the proxy, initialized with its own state (roles set, subnet 0 registered).

### Questions

- Does any address other than 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 hold SIGNER_ROLE, ROUTER_ROLE or DEFAULT_ADMIN_ROLE at block 26,438,999? This needs RoleGranted and RoleRevoked logs of 0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8 from block 23,817,971 to 26,438,999.
- Which team runs this bridge? Neither the code nor the chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
