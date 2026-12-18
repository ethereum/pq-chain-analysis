---
id: contract-079397db-rotate-signer-before-migrating
format: 2
title: NFT staking rejects signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Hits only a signer that moves its own account to real code; the admin role can grant the role to
  another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x079397db826a43c37f45e6ed4e01edeca885f1ac#code
  proxy_of: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  copies: 2
  family: e7f71a349324adcbaaef9df6839d80b6
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  has: 60019060a0016020604051602081039080840390855afa158015
  says: the code behind the proxy calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  has: e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the code behind the proxy holds the signer role id, the hash of SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: owner1
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x7b7C3B8C80FDe62cCB490033C462f74c903AD78e'
  says: token 1 belongs to this account, used as the caller of the two staking calls below
  for:
  - notes
- id: stakesig
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  data: '0x280849d70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7b7C3B8C80FDe62cCB490033C462f74c903AD78e'
  reverts_with: '0x8baa579f'
  says: staking token 1 with a well-formed signature from an account without the signer role reverts with InvalidSignature
  for:
  - evidence-2
  - what
- id: stakenone
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  data: '0x280849d70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7b7C3B8C80FDe62cCB490033C462f74c903AD78e'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845434453413a20696e76616c6964207369676e61747572650000000000000000'
  says: a signature that recovers no address makes staking revert, as for a signer with real code
  for:
  - evidence-2
  - what
- id: verify
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  fn: verifySignature(uint256,bytes)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  is: false
  says: verifySignature recovers with ECDSA and answers false for a signer that lacks the role
  for:
  - notes
- id: admin
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - justification
- id: grant
  selector: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - justification
- id: revoke
  selector: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - justification
- id: no1271
  selector: '0xd99717a51a91bd15e126227c2f05fd0e0a0317af'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: paused
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: held
  call: '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  fn: balanceOf(address)(uint256)
  args:
  - '0x079397db826a43c37f45e6ed4e01edeca885f1ac'
  is: 0
  says: the contract holds none of its own tokens at the block
  for:
  - what
- id: lasttx
  tx: '0x918012bd072523991b2f54300b1dc84ca0b90ec2e59d3a0cb5d22da9a9f6776c'
  to: '0x0A0187cBBC8480A241436198CBF3Ee053874C6EC'
  ok: true
  says: the one call in the last 90 days reached this contract from a batch sent by another account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-079397db, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the admin (a live EOA holding DEFAULT_ADMIN and SIGNER) can grantRole
    a new key and revokeRole the old; a notice must say so'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT staking rejects signers whose accounts take real code. Staking a Rare Biden NFT needs a signature
    from an account with the contract''s signer role, recovered with ECDSA. A signer whose account moves to real
    code is rejected; an EIP-7702 delegation keeps working. The contract is not paused and holds none of its tokens.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: action: left empty, but the admin (a live EOA holding DEFAULT_ADMIN and SIGNER)
    can grantRole a new key and revokeRole the old; a notice must say so.'
related: []
---

## What happens

Staking a Rare Biden NFT needs a signature from an account with the contract's signer role, recovered with ECDSA. A signer whose account moves to real code is rejected; an EIP-7702 delegation keeps working. The contract is not paused and holds none of its tokens.

## Evidence

- The [code behind the proxy](https://etherscan.io/address/0xd99717a51a91bd15e126227c2f05fd0e0a0317af#code) is unverified; its bytecode recovers each signature with ECDSA and holds the signer role id.
- A [staking call](https://etherscan.io/address/0x079397db826a43c37f45e6ed4e01edeca885f1ac#readProxyContract) with a signature from an account without the role reverts with InvalidSignature.

## Reviewer notes

### Mechanism

Judged from bytecode and a decompiler reading; the implementation is unverified. The function with selector 0x280849d7 takes token ids and one signature each. Per id it needs the caller to be owner or approved, the id not staked, then verifySignature's logic: keccak of the contract address and the id, EIP-191 prefix, OpenZeppelin ECDSA recover, and hasRole(SIGNER_ROLE, recovered); false reverts InvalidSignature. It then flags the token staked, emits NFTStaked, transfers it to the contract and calls a hook contract kept in storage. An empty ecrecover result makes the library revert with ECDSA: invalid signature, so a signer whose account has real code under EIP-8151 fails the whole call. Roles are the OpenZeppelin kind: grantRole and revokeRole, administered by the default admin role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: the isValidSignature selector is absent from the code (no1271).
- Ruled out: the one call to it in the last 90 days is a setApprovalForAll from an EIP-7702 account inside a batch (lasttx); it recovered no signature.
- Ruled out: one other address runs the same code; it is its own row, not examined here.

### Questions

- Which accounts hold the signer role (id 0xe2f4eaae...5f70) and the default admin role of this proxy at block 26438999? Needs the proxy's RoleGranted and RoleRevoked logs; hasRole only tests named accounts.
- Has any token ever been staked (NFTStaked logs of the proxy), and who keeps the signer key? Without this the card cannot say who must rotate it, so the action is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
