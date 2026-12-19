---
id: contract-b9313ff5-rotate-signer-before-migrating
format: 2
title: Attestation signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer's signature check fails only if that key's account takes real code; the admins can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f#code
  proxy_of: '0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982'
  copies: 2
  family: 67a2d77b2e2be9821866ad0447d09618
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0xcd1a9872ae7bcb0e8df5fed98b4849bdbe5c371c'
  says: the one holder of SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: count
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one member
  for:
  - what
- id: signercode
  code: '0xcd1a9872ae7bcb0e8df5fed98b4849bdbe5c371c'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: tx
  tx: '0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad'
  to: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  ok: true
  says: a real call of the signed function succeeded
  for:
  - evidence-1
- id: accepts
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x801e6da3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000014e81b6451cba001000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000e5ad00445f419dd050dede75575bb763160ab17c00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000067b63ffa0b52f33f8000000000000000000000000000000000000000000000000e81ffdaf335abc00000000000000000000000000000000000000000000000000000000006afc0d2d0000000000000000000000000000000000000000000000000000000000000000585212a01754821cca543817658f30fa073108509f2e88ad30a5e36eaa0dd8ee000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041216387632eb0fddd7b8f7a2c61210c964cf02856d37045be7b7e13d3e5f01a651703dd2ede2b8805f600f2137eb3c4c6663b1338a02d0f265998383799c5c3081c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000121020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000000000000000000000000006604e2ed291720000000000000000000000000000000000000000000000000000000000006afbff1d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f497a70bfa9c822125f5d8d3cdc8b27ce2adfabf1374f49c515bcbfb110c72cd12a5d2a37721018ebe21c05214fa812ab4ba1a4e608fc7f6138039ace2ef9a0c1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x38bfa57f5fe5fa06763acad1a4606d3b8ba0de76'
  at: 26433215
  is: '0x000000000000000000000000000000000000000000000000e81ffdaf335abc00'
  says: the real call's input is accepted as it stands
  for:
  - evidence-1
  - what
- id: rejects
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x801e6da3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000014e81b6451cba001000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000e5ad00445f419dd050dede75575bb763160ab17c00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000067b63ffa0b52f33f8000000000000000000000000000000000000000000000000e81ffdaf335abc00000000000000000000000000000000000000000000000000000000006afc0d2d0000000000000000000000000000000000000000000000000000000000000000585212a01754821cca543817658f30fa073108509f2e88ad30a5e36eaa0dd8ee000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041216387632eb0fddd7b8f7a2c61210c964cf02856d37045be7b7e13d3e5f01a651703dd2ede2b8805f600f2137eb3c4c6663b1338a02d0f265998383799c5c3081c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000121020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000000000000000000000000006604e2ed291720000000000000000000000000000000000000000000000000000000000006afbff1d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f497a70bfa9c822125f5d8d3cdc8b27ce2adfabf1374f49c515bcbfb110c72cd12a5d2a37721018ebe21c05214fa812ab4ba1a4e608fc7f6138039ace2ef9a0c1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x38bfa57f5fe5fa06763acad1a4606d3b8ba0de76'
  at: 26433215
  override:
    '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f':
      stateDiff:
        '0x53d6d4ecdfe98f43d40df7ecf6c7d1a7f83e93272f79f786a2d3565a18705fc9': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x127a982d'
  says: the same call reverts with InvalidAttestationSigner() (0x127a982d) once the recovered key loses the signer
    role
  for:
  - evidence-2
  - justification
  - what
- id: unreg
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x801e6da3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000014e81b6451cba001000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000e5ad00445f419dd050dede75575bb763160ab17c00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000067b63ffa0b52f33f8000000000000000000000000000000000000000000000000e81ffdaf335abc00000000000000000000000000000000000000000000000000000000006afc0d2d0000000000000000000000000000000000000000000000000000000000000000585212a01754821cca543817658f30fa073108509f2e88ad30a5e36eaa0dd8ee000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041216387632eb0fddd7b8f7a2c61210c964cf02856d37045be7b7e13d3e5f01a651703dd2ede2b8805f600f2137eb3c4c6663b1338a02d0f265998383799c5c3081c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000121020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000000000000000000000000006604e2ed291720000000000000000000000000000000000000000000000000000000000006afbff1d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f497a70bfa9c822125f5d8d3cdc8b27ce2adfabf1374f49c515bcbfb110c72cd12a5d2a37721018ebe21c05214fa812ab4ba1a4e608fc7f6138039ace2ef9a0c1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26433215
  reverts_with: '0x2163950f'
  says: an unregistered caller is refused with UserNotRegistered() (0x2163950f)
  for:
  - what
- id: roleadmin
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - evidence-3
- id: admins
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 2
  says: two accounts hold DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admin1
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  says: first admin
  for:
  - evidence-3
- id: admin2
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0x38bfa57f5fe5fa06763acad1a4606d3b8ba0de76'
  says: second admin
  for:
  - evidence-3
- id: admin1n
  nonce: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  min: 1
  says: the first admin has sent transactions
  for:
  - notes
- id: grant
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  is: ''
  says: an admin can grant the signer role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000cd1a9872ae7bcb0e8df5fed98b4849bdbe5c371c'
  from: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  is: ''
  says: an admin can revoke the signer role from the current key
  for:
  - action
  - evidence-3
- id: denied
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot grant the role
  for:
  - evidence-3
- id: paused
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9313ff5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the replay of the real attestation call reverts under EIP-8151 with nobody
    migrating; this is not a migration notice but a rated breaks-at-activation finding (cause, gas limit or code
    budget, still to be established); what-2: ''an EIP-7702 delegation keeps working'' is contradicted by the delegated-signer
    replay, which reverts; justification/severity/pattern/action: ''breaks only if the signer migrates'', INFORMATIONAL,
    PQ-17 and ''rotate the signer'' do not fit a call that fails at  (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified attestation proxy: attestations from registered users run only with an ECDSA signature
    from the sole holder of its signer role (a re-run of the real input with that role slot cleared reverts with
    InvalidAttestationSigner); the two admin accounts can grant the role to a new key and revoke the old one. Re-rated
    LOW to INFORMATIONAL PQ-17, a candidate on bytecode. The refuter objected that the real call already reverts
    under EIP-8151 with nobody migrating (428,281 of 434,528 gas, tight); that activation failure is this address''s
    separate card contract-b9313ff5-sender-gas-limits (LOW, PQ-18, kept in an earlier batch), so this notice covers
    only the signer. Corrections: dropped ''an EIP-7702 delegation keeps working'', which the delegated replay of
    this tight-gas call does not show, and the justification now speaks only of the signature check.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the single SIGNER_ROLE holder has no code, the real call is accepted and reverts with InvalidAttestationSigner once the role slot is cleared, and a live admin can grant and revoke the role. INFORMATIONAL fits a key holder's migration with an admin able to rotate first."
  claims: "83534b71cbf1087bfdf49853d9d98559d401fe7ad1ded39421259c0f20f1ead3"
related: []
---

## What happens

This proxy runs attestations from registered users only when one key, the sole holder of its signer role, signs them with ECDSA. If that key's account takes real code, its signatures stop counting and the call reverts.

## Evidence

- [A real call](https://etherscan.io/tx/0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad) was accepted with a signature from the one key holding the signer role.
- [The code](https://etherscan.io/address/0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f#code) reverts with InvalidAttestationSigner when the recovered key does not hold the signer role.
- [Two admin accounts](https://etherscan.io/address/0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f#code) can grant and revoke the signer role; other callers are refused.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982. Function 0x801e6da3 first requires the caller to be a registered user (UserNotRegistered otherwise), then recovers the attestation signature with ecrecover and checks hasRole(SIGNER_ROLE, recovered). With the role slot of the signer cleared by a state override, the real call of block 26,433,216 reverts with InvalidAttestationSigner; unchanged, it succeeds. SIGNER_ROLE has one member, an EOA with no code and nonce 0. Its role admin is DEFAULT_ADMIN_ROLE, held by two EOAs, which can call grantRole and revokeRole (AccessControlEnumerable). paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the decompiled signed function shows only ecrecover and a role check, and the override run reverts on the role check (lead from decompiled code; the code is unverified).
- Ruled out: the key being unset or a contract: the one SIGNER_ROLE member has empty code at the block.
- Ruled out: the setter being dead: grantRole and revokeRole succeed from a DEFAULT_ADMIN_ROLE holder and revert from another caller, both admins are EOAs with sent transactions.
- Ruled out: the path being closed: paused() is false and the real call of block 26,433,216 succeeded.
- Ruled out: a separate issue for the reader: the dossier's replay of tx 0xdd570c34... fails under EIP-8151 alone (gas used 428,281 against a gas limit of 434,528, marked tight), with the signer still an EOA. It is not folded into this notice; it may be a sender-gas-limit issue, and no eip8151_more_gas run is recorded to show more gas fixes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
