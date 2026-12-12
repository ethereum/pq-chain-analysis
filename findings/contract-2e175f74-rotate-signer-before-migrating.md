---
id: contract-2e175f74-rotate-signer-before-migrating
format: 2
title: Minting stops if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the role can be given to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e175f748976cd5cdb98f12d1abc5d137d6c9379#code
  proxy_of: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  copies: 2
  family: 1233e7051a1c2be5b81486ae189db70b
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 280
impact: liveness
action: Give the signer role to a new key and revoke the old one before that account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004f23002a2cf0e2a9bba78f158090c7da324d5231'
  says: the proxy's implementation slot holds the code address
  for:
  - notes
- id: codeproxy
  code: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  is: contract
  bytes: 225
  says: the address is a 225-byte proxy contract
  for:
  - notes
- id: codeimpl
  code: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  is: contract
  bytes: 10396
  says: the implementation holds 10,396 bytes of runtime code
  for:
  - notes
- id: mintsel
  selector: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  fn: mint(uint256,uint256,bytes)
  says: the code has the mint entry point
  for:
  - evidence-2
  - what
- id: ecdsa
  bytecode: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  has: 60015afa
  says: the recovery calls the precompile with all the gas left, not a fixed amount
  for:
  - evidence-2
  - what
- id: rolecheck
  storage: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  slot: '0x56f59b7249be4b2ba636a293df1f8573de36fef73750d257947e35b41b4e1c5a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer mapping the mint reads has this account marked as a signer
  for:
  - what
- id: rolesigner
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x8a777f3d31684dd7fd2948391180a1a2bea01c10'
  is: true
  says: the account holds the signer role at the block
  for:
  - action
  - evidence-3
  - what
- id: signercode
  code: '0x8a777f3d31684dd7fd2948391180a1a2bea01c10'
  is: empty
  says: the signer role holder has no code at the block
  for:
  - evidence-3
- id: signernonce
  nonce: '0x8a777f3d31684dd7fd2948391180a1a2bea01c10'
  is: 0
  says: the signer role holder's account has never sent a transaction
  for:
  - notes
- id: oldsigner
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x870d384b4950ba828e5070ba411beb2f08d31259'
  is: false
  says: an earlier signer no longer holds the role
  for:
  - notes
- id: zerosig
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  data: '0x08dc9f420000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to nothing aborts the mint with ECDSAInvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: notsigner
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  data: '0x08dc9f420000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a signature that recovers to an account without the role is rejected
  for:
  - evidence-2
  - what
- id: realmint
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  data: '0x08dc9f4296ef93ed6bcca2c7532457402b3e3cc4953a1b681702bcd64ae8c3c63d3749d0000000000000000000000000000000000000000000000000000000000000000d000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410cdd22c412d4288f58ffef7a1db79d1c853a160019930033e3caa7003231309636bd92045fdb8fb6830294fe582d8dfc9a31d51bbf405374efa3bc12e0fd7e201c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x91d9209a6a5506edbe16085d0411375d27477925'
  at: 22931284
  says: a real signed mint passes the checks at block 22,931,284
  is: 0x
  for:
  - what
- id: lastmint
  tx: '0x8ab057b762cf3ca7af2c9cdbf1afcce5d00488b0a4cabcd6efae8e345bbf6c42'
  to: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  ok: true
  says: the transaction that made the last mint succeeded
  for:
  - evidence-1
  - what
- id: counter
  storage: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000002012'
  says: the minted counter is 8,210 at the block
  for:
  - evidence-1
  - what
- id: counterlast
  storage: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  slot: 1
  at: 22931285
  is: '0x0000000000000000000000000000000000000000000000000000000000002012'
  says: the counter already stood at 8,210 in block 22,931,285
  for:
  - evidence-1
  - what
- id: mintincrements
  bytecode: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  has: 5b60015461166a816123a4565b600155
  says: at 0x165e, after the mint's event loop, the code adds to storage slot 1 and stores it
  for:
  - what
- id: paused
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: cap
  bytecode: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  has: 6122b0
  says: the code holds 8,880, the cap the mint compares the counter with
  for:
  - what
- id: grant
  selector: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  fn: grantRole(bytes32,address)
  says: the signer role can be granted to another account
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  fn: revokeRole(bytes32,address)
  says: the signer role can be revoked
  for:
  - action
- id: admin
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminholder
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x846721b6048a1edf774dccd249465beef53d2d3b'
  is: true
  says: that account holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grantcall
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000001111111111111111111111111111111111111111'
  from: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  says: a grant sent by that account does not revert, so it can give the role away
  is: 0x
  for:
  - action
  - evidence-3
- id: no1271
  selector: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check to fall back on
  for:
  - notes
- id: rolebase
  bytecode: '0x4f23002a2cf0e2a9bba78f158090c7da324d5231'
  has: ed82e8858f919528fd86c81da277f0812ef4876fae8bc5251645af9640d3f49f
  says: the code holds the base of the role mapping it reads
  for:
  - what
- id: caproom
  call: '0x2e175f748976cd5cdb98f12d1abc5d137d6c9379'
  data: '0x08dc9f420000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000029f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x232c3e47'
  says: 8,210 plus 671 is over the cap, so 8,880 is the limit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e175f74, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified implementation 0x4f23002a behind the 225-byte proxy 0x2e175f74, so the card is bytecode
    evidence and a candidate: mints need a signature recovering to an account holding the collection''s signer role,
    and the card says minting stops unless another key holds the role. Dormant but open: minting is not paused,
    the role is still held, and 8,210 of the 8,880 copies are minted with none since July 2025; the refuter showed
    the mint open by overriding the role slot for a test key. The role''s holder list cannot be enumerated through
    the gateway, so the card names 0x8a777f as a holder (no code, nonce 0) and does not claim it is the only signer;
    its key is presumed live because it never sent a transaction. The chain answers Lil Z''s Adventure to name()
    while the tool''s header read empty; the card does not state a name, so nothing on it is false. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint recovers each signature with ecrecover and rejects an empty or non-role signer, the role is held by a codeless account, and minting is open at 8,210 of 8,880 with the last mint in July 2025."
  claims: "c87aa6bd07ddbf9590adf1fae52697f4f19c14905e9014f52f43bcbbad4e3df1"
related: []
---

## What happens

Mints need a signature that recovers to an account holding the collection's signer role. If that account takes real code, its signatures stop recovering, and minting stops unless another key holds the role. Minting is not paused; 8,210 of the 8,880 copies are minted, none since July 2025.

## Evidence

- [The last mint](https://etherscan.io/tx/0x8ab057b762cf3ca7af2c9cdbf1afcce5d00488b0a4cabcd6efae8e345bbf6c42) succeeded in July 2025 and took the counter to 8,210.
- [The code](https://etherscan.io/address/0x4f23002a2cf0e2a9bba78f158090c7da324d5231#code) recovers each mint signature with ecrecover, forwards all gas, and rejects a recovery that is empty or not a signer.
- The signer role is held by [0x8a777f…](https://etherscan.io/address/0x8a777f3d31684dd7fd2948391180a1a2bea01c10), an account with no code; the default admin role, held by [0x846721…](https://etherscan.io/address/0x846721b6048a1EDF774DCcd249465BEef53D2D3b), can give the role to another key.

## Reviewer notes

### Mechanism

The address is a 225-byte ERC1967Proxy whose implementation slot points to 0x4f23002a2cf0e2a9bba78f158090c7da324d5231 (10,396 bytes, unverified). Its mint(uint256 key, uint256 amount, bytes signature) first requires the minted counter (storage slot 1) plus amount to stay at or under 8,880. It then builds keccak256(abi.encodePacked(msg.sender, key, amount, uint256(0), address(this))), applies the Ethereum signed-message prefix and recovers with OpenZeppelin's ECDSA, which calls the ecrecover precompile with all the gas left (PUSH1 1 GAS STATICCALL). A recovery of address zero reverts with ECDSAInvalidSignature (0xf645eedf); a recovered account without the role reverts with InvalidSignature (0x8baa579f). Otherwise it mints amount tokens and adds amount to slot 1. The role check reads the SIGNER_ROLE mapping (base 0xed82e8858f919528fd86c81da277f0812ef4876fae8bc5251645af9640d3f49f); grantRole and revokeRole replace it, callable by the role's admin, DEFAULT_ADMIN_ROLE, which 0x846721b6048a1edf774dccd249465beef53d2d3b holds. 0x8a777f3d31684dd7fd2948391180a1a2bea01c10 holds SIGNER_ROLE, has no code and nonce 0, and the last mint's signature recovers to it. At the block the contract is not paused, slot 1 is 8,210, and no mint has run since block 22,931,285 (2025-07-16).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the implementation has no isValidSignature selector and the only precompile call is the ECDSA recovery, so a signer with real code cannot sign here.
- Ruled out: the signed path closed for good: mint is not paused, the role is set and 8,210 of 8,880 copies are minted, so the team could sign again; it is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery is called with GAS, not a constant, so the higher price alone does not break it; the dossier has no replay of this contract.
- Ruled out: one holder of the role: I cannot list the role's holders, so the card says what happens to a signer that takes real code, not that the role has a single holder.
- Ruled out: this address not in use: it is the proxy users call, with 280 calls in the 90 days to the block, and the last mint was sent to it.
- Ruled out: the other address that runs this code (the study counts two): this card's facts, state and checks are this address's own.
- Ruled out: the earlier signer 0x870d384b4950ba828e5070ba411beb2f08d31259 was already rotated out: hasRole is false for it at the block, so rotation has happened before.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
