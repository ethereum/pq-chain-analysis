---
id: contract-be097e6e-rotate-signer-before-migrating
format: 2
title: zPass mint signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop if a signer key's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  project: zpass
  code: bytecode
  code_url: https://etherscan.io/address/0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3#code
  proxy_of: '0x672b3b6b4eb19e4c258aee0d8aa62925940b7d18'
  copies: 4
  family: bde672eff2ef2025ae23c1867df6d303
  upgradeable: 'yes'
value:
  usd: 46
  whose: operator
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Grant the signer role to a new key and revoke the old one before any signer account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x672b3b6b4eb19e4c258aee0d8aa62925940b7d18'
  has: 6119417fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7082611215565b611977576040517fca31867a
  says: after the recovery the mint looks up SIGNER_ROLE for the recovered address and reverts with UnauthorizedSigner
    when it is missing
  for:
  - evidence-1
  - justification
  - what
- id: roleon
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  data: '0xa84f37f7000000000000000000000000045065931bcbc1ff65cd01b07589121cceb358490000000000000000000000000000000000000000000000000000000000001dc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bd68d2f9f7db80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af5f7f900000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411ae0a7b0a73ed0f9f83aef9d6ab337610b93abed775c8d0782200d18369f9621703794998748869cae52c99a366146dcbe69d8daf6dd21463e981c0ba0cbe8831b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x045065931bcbc1ff65cd01b07589121cceb35849'
  at: 26400077
  reverts_with: '0x58d620b3'
  says: a real mint's calldata, sent without its ETH one block before it, passes the signer check and fails only
    on the fee
  for:
  - evidence-1
  - evidence-3
  - what
- id: roleoff
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  data: '0xa84f37f7000000000000000000000000045065931bcbc1ff65cd01b07589121cceb358490000000000000000000000000000000000000000000000000000000000001dc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bd68d2f9f7db80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af5f7f900000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411ae0a7b0a73ed0f9f83aef9d6ab337610b93abed775c8d0782200d18369f9621703794998748869cae52c99a366146dcbe69d8daf6dd21463e981c0ba0cbe8831b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x045065931bcbc1ff65cd01b07589121cceb35849'
  at: 26400077
  override:
    '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3':
      stateDiff:
        '0x929507c68b1102d8c921264dca63df1ae954c10d3c592d9b10e8f576be49bc3a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xca31867a'
  says: 'the same call with the signer''s role bit cleared fails with UnauthorizedSigner: the recovered address
    must hold the role'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x672b3b6b4eb19e4c258aee0d8aa62925940b7d18'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: paused
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: s1
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xd92a272b15995394d3d9011f43d78ab36681e686'
  is: true
  says: the key that signed recent mints holds the signer role
  for:
  - evidence-2
  - what
- id: s2
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x01eb03230038b70103349e3640b2ff52041d6616'
  is: true
  says: a second key holds the signer role
  for:
  - what
- id: roleadmin
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is managed by the default admin role
  for:
  - what
- id: admin
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x579fb61c3df6119f5615aa838d63720da618d6a1'
  is: true
  says: this account holds the default admin role
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x579fb61c3df6119f5615aa838d63720da618d6a1'
  min: 34
  says: the admin account has sent transactions
  for:
  - what
- id: grant
  tx: '0x9f011d823fa6547c27dfc6864f9654c58a0e6102a4f5b41f6f15bcbcb36071e0'
  to: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  ok: true
  says: the admin called grantRole(SIGNER_ROLE, 0xd92a27...) successfully
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xd92a272b15995394d3d9011f43d78ab36681e686'
  from: '0x579fb61c3df6119f5615aa838d63720da618d6a1'
  is: []
  says: the admin can revoke the current signer
  for:
  - action
  - what
- id: revokeother
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xd92a272b15995394d3d9011f43d78ab36681e686'
  from: '0x045065931bcbc1ff65cd01b07589121cceb35849'
  reverts_with: '0xe2517d3f'
  says: anyone else is refused
  for:
  - notes
- id: mintpaid
  tx: '0xffe9814a06a3511593a50d199a7283fe6280889e177e6b987f4c92d627e5256e'
  to: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  ok: true
  says: a minter paid ETH for a mint signed by the current key
  for:
  - evidence-3
  - whose
- id: withdraw
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: withdrawTokens(address,address)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x045065931bcbc1ff65cd01b07589121cceb35849'
  from: '0x045065931bcbc1ff65cd01b07589121cceb35849'
  reverts_with: '0xe2517d3f'
  says: only the admin role can withdraw what the contract holds
  for:
  - whose
- id: team
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: getBaseURI()(string)
  is: https://client.zpass.ai/zpass/metadata/
  says: the contract's metadata is served from zpass.ai
  for:
  - project
- id: tname
  call: '0xbe097e6e6db8dbac460cb8c89bad0af28296d0b3'
  fn: name()(string)
  is: zPass
  says: the token is named zPass
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be097e6e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''two keys hold the role'' is unbacked. hasRole shows 0xd92a27 and 0x01eb03 hold it,
    but the role is not enumerable and grants and revokes since deployment were not read; the card should say ''at
    least two keys (0xd92a27…, 0x01eb03…) hold the role''. (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: zPass (EIP-1967 proxy) mints a pass only on an ECDSA signature from a key with its signer role, with
    no ERC-1271 path; the admin, a live EOA, grants and revokes the role. INFORMATIONAL PQ-17: minting breaks only
    if a signer moves its own account to code, and the fix is to rotate the role to a new key first. Refuter objection
    resolved: ''two keys hold the role'' became ''at least two keys'', since the role is not enumerable and an earlier
    signer was revoked. What happens trimmed to 300 characters.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: roleon/roleoff replays show the mint requires SIGNER_ROLE for the recovered key 0xd92a27 (slot cleared = its role bit); paused() false, grant tx is grantRole to it"
  claims: "c23c5ce9d7dada9ef313a661cc1a9f3197f95155e90952f05e504c9c5dcba42e"
related: []
---

## What happens

zPass mints a pass only on an ECDSA signature from a key with its signer role, never a signer contract. Minting is live: not paused, and at least two keys hold the role, which the admin grants and revokes. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The mint code](https://etherscan.io/address/0x672b3b6b4eb19e4c258aee0d8aa62925940b7d18#code) recovers the signer with ECDSA and reverts with UnauthorizedSigner unless it holds the signer role.
- [The admin granted](https://etherscan.io/tx/0x9f011d823fa6547c27dfc6864f9654c58a0e6102a4f5b41f6f15bcbcb36071e0) the signer role to the key that signed recent mints.
- [A mint](https://etherscan.io/tx/0xffe9814a06a3511593a50d199a7283fe6280889e177e6b987f4c92d627e5256e) paid in ETH and authorised by that key's signature.

## Reviewer notes

### Mechanism

The proxy runs unverified code. Mint (selector 0xa84f37f7: to, tokenId, payment token, amount, deadline, signature) checks not paused, one pass per address, a new token id, the deadline and the recipient's nonce, builds an EIP-712 hash, recovers it with ECDSA (65-byte signature, precompile call) and then requires hasRole(SIGNER_ROLE, recovered), else UnauthorizedSigner (0xca31867a); the fee is checked after. Replaying a real mint's calldata one block before it, without its ETH, passes the signer check and fails on the fee; with the signer's role bit cleared by a storage override it fails with UnauthorizedSigner. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by an EOA that has sent 34 transactions and that granted the current key. grantRole and revokeRole succeed from it and revert for others.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the implementation, and the recovered address goes straight to the role lookup.
- Ruled out: a closed path: paused() is false and at least two keys hold the role at the block; pause and unpause need the admin.
- Ruled out: a mint without a signature: no other selector mints; the deployer no longer holds either role.
- Ruled out: the replay under EIP-8151 alone succeeds; a separate sender-gas-limits row covers this address, not folded in here.

### Questions

- Whose keys the known signer accounts are (the team's own backend or another service) is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
