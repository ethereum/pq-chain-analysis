---
id: jane-33333333-signed-shortcut-lost
format: 2
title: JANE token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: A migrated holder loses the signed permit and keeps a direct approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  name: Jane
  code: verified
  code_url: https://etherscan.io/address/0x33333333bdf4698acbd9b79d472af4eb81fe909c#code
  copies: 2
  family: 8b513e07e68aa4e8674092c3b54eada6
  upgradeable: 'no'
  admin: '0x1226858e04b9d077258f153275613734421cd06b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: no1271
  selector: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for a signer with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b15e5968f9071c6552c78163ec8b22bc4e1310ec634621faebe08ad02fba152376f14436d4184a929a0571cb3850f454462e98608b0714186c3c09e963995fe4a'
  is: 0x
  says: a permit signed with ECDSA by its owner (a test key, 0xf39f...2266) is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b15e5968f9071c6552c78163ec8b22bc4e1310ec634621faebe08ad02fba152376f14436d4184a929a0571cb3850f454462e98608b0714186c3c09e963995fe4a'
  reverts_with: '0x4b800e4600000000000000000000000025fe32d0c6df1ccaf97833e9c86c9f003f190c65000000000000000000000000000000000000000000000000000000000000dead'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner(recovered, owner): the recovered
    address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a holder can approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: minters
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 0
  says: MINTER_ROLE has no member
  for:
  - evidence-2
  - what
- id: minter-admin
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  says: OWNER_ROLE administers MINTER_ROLE
  for:
  - what
- id: owner-role
  call: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - '0x1226858E04b9d077258F153275613734421cD06B'
  is: true
  says: the owner 0x1226...d06b holds OWNER_ROLE and so can grant MINTER_ROLE
  for:
  - what
- id: owner-live
  nonce: '0x1226858e04b9d077258f153275613734421cd06b'
  min: 1196
  says: the owner key has sent transactions
  for:
  - what
- id: name
  source: '0x33333333bdf4698acbd9b79d472af4eb81fe909c'
  file: src/jane/Jane.sol
  line: 12
  has: contract Jane is ERC20, ERC20Permit, AccessControlEnumerable {
  says: the verified source declares the contract Jane
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33333333, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows ''Code: verified'', but the dossier reads the code as unverified with no
    source; it should say code: bytecode (the explorer''s bytecode page), matching evidence_level bytecode (the
    card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x33333333 is the JANE token (verified on Sourcify and Blockscout since 2026-11-21; judged from
    bytecode and eth_call): permit accepts only the owner''s ECDSA signature (ERC2612InvalidSigner otherwise), with
    no ERC-1271 path, so a holder whose account takes real code loses permit; approve stays open. Dormant: supply
    0 and no minter, but the live owner can grant minting. PQ-19, INFORMATIONAL (re-rated from LOW), candidate.
    Refuter''s one objection (the code label) does not hold: the source is verified; the wording was corrected.
    Reopened before filing to state the contract name the newly verified source declares.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers only via ecrecover with no ERC-1271 (ERC20Permit.sol) beside direct approve; all node checks ok at block 26438999; PQ-19 fits, no duplicate"
  claims: "51a9001cac138231438b67dc903f7370f24f55fed1a3f14a2b6e39ff41d4bfc1"
related: []
---

## What happens

The JANE token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. No tokens exist and no account may mint; the owner can grant that right.

## Evidence

- The [contract](https://repo.sourcify.dev/1/0x33333333bdf4698acbd9b79d472af4eb81fe909c) recovers the permit signer with ECDSA, rejects any other signer, and has no ERC-1271 check.
- The [token](https://etherscan.io/address/0x33333333bdf4698acbd9b79d472af4eb81fe909c#readContract) has a total supply of zero and no minter at the block.

## Reviewer notes

### Mechanism

Source verified on Sourcify and Blockscout since 2026-11-21 (after the dossier was read); judged here from bytecode, a decompiler's reading and calls. permit (0xd505accf) builds the EIP-2612 digest with the cached domain separator, calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner; otherwise it sets the allowance and bumps the nonce. A permit signed by a fresh key succeeds in an eth_call at the block; the same signature for another owner reverts with ERC2612InvalidSigner. approve (0x095ea7b3) sets the caller's allowance with no signature and returns true. The code has no ERC-1271 selector, so an owner with real code cannot use permit under EIP-8151. Roles: OWNER_ROLE (keccak 'OWNER_ROLE') has one member, the owner EOA 0x1226...d06b (nonce 1196); it is the admin of MINTER_ROLE, which has no member, and totalSupply is 0. The other staticcall in the code goes to the markdownController (unset), not to a precompile.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: selector 0x1626ba7e is absent from the code; the only other staticcall targets the markdownController slot, not a signer.
- Ruled out: fixed gas: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: path-closed: supply is zero and MINTER_ROLE is empty, but the owner, a live EOA holding OWNER_ROLE (the admin of MINTER_ROLE), can grant minting, so permit can matter again.
- Ruled out: direct-path: approve from an arbitrary address returns true at the block with no signature.
- Ruled out: activity: the row claimed 2,974 transactions in 90 days, while the dossier's use read counts 0 calls in 90 days; neither is cited on the card.
- Ruled out: copies: the row says the code runs at 2 addresses; the dossier lists no other copy, so this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
