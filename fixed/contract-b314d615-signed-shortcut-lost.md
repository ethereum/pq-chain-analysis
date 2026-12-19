---
id: contract-b314d615-signed-shortcut-lost
format: 2
title: Chest factory managers lose signed role changes once accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A manager with real code can no longer sign role requests, but still changes roles by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb314d6159dfcc89743dd43f514a5325594201369'
  project: cryptominer-world
  code: bytecode
  code_url: https://etherscan.io/address/0xb314d6159dfcc89743dd43f514a5325594201369#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 27
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Change roles with direct updateRole calls, not signed requests, from any manager account that moves to real
  code.
evidence_level: bytecode
checks:
- id: team
  ref: https://github.com/vgorin/crypto-miner/blob/f6915bd347589e95f3a1ce8ad8c566e046effc9a/addresses.txt#L36
  says: the CryptoMiner World repository lists this address as its ChestFactory
  for:
  - project
  - what
- id: src
  ref: https://github.com/vgorin/crypto-miner/blob/f6915bd347589e95f3a1ce8ad8c566e046effc9a/contracts/AccessMultiSig.sol#L295-L345
  says: the published updateMsig counts the sender and ecrecover-recovered managers up to a quorum of two, with
    no ERC-1271 path
  for:
  - evidence-2
  - what
- id: uid
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: FACTORY_UID()(bytes32)
  is: '0xbde25f6e305dc7db3abcb8fb22d8c3c2495f858a49b61d26fda4e3c8a065c476'
  says: the factory id equals the constant in the published ChestFactory source
  for:
  - what
- id: sel-msig
  selector: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: updateMsig(address,uint256,uint256,uint8[],bytes32[],bytes32[])
  says: the code dispatches the signed role update
  for:
  - justification
  - what
- id: sel-role
  selector: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: updateRole(address,uint256)
  says: the code dispatches the direct role update
  for:
  - what
- id: prefix
  bytecode: '0xb314d6159dfcc89743dd43f514a5325594201369'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds the eth_sign message prefix that it hashes before ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: gasall
  bytecode: '0xb314d6159dfcc89743dd43f514a5325594201369'
  has: 5afa
  says: the precompile calls pass all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: no1271
  selector: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  selector: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - notes
- id: quorum
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: MSIG_QUORUM()(uint8)
  is: 2
  says: a signed request needs two managers
  for:
  - what
- id: msig-alone
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: updateMsig(address,uint256,uint256,uint8[],bytes32[],bytes32[])()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 9999999999
  - []
  - []
  - []
  from: '0x5738bfc44c17d72272e198d8d3ae5f598c802d97'
  reverts: true
  says: a manager sending alone, with no signature, cannot pass the signed path
  for:
  - what
- id: msig-off
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: isFeatureEnabled(uint256)(bool)
  args:
  - '0x8000000000000000000000000000000000000000000000000000000000000000'
  is: false
  says: multisig mode is off at the block
  for:
  - action
  - evidence-3
  - justification
- id: direct-ok
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: updateRole(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x5738bfc44c17d72272e198d8d3ae5f598c802d97'
  is: []
  says: a manager can change a role by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-other
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: updateRole(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: an account without the role cannot
  for:
  - action
  - evidence-3
- id: grants
  logs: '0xb314d6159dfcc89743dd43f514a5325594201369'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 8355238
  to: 8357237
  count: 2
  topics:
  - '0x0000000000000000000000005738bfc44c17d72272e198d8d3ae5f598c802d97'
  says: the creator granted roles twice right after deployment
  for:
  - evidence-1
- id: grant-501e
  logs: '0xb314d6159dfcc89743dd43f514a5325594201369'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 8355238
  to: 8357237
  has: 501e13c2ae8d9232b88f63e87dfa1df28103acb6
  says: one grant went to 0x501e13c2
  for:
  - evidence-1
- id: grant-aa48
  logs: '0xb314d6159dfcc89743dd43f514a5325594201369'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 8355238
  to: 8357237
  has: aa4812ead3c0e009995fdbcbbee9211eeaeb42fb
  says: the other went to 0xaa4812ea
  for:
  - evidence-1
- id: role-5738
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: userRoles(address)(uint256)
  args:
  - '0x5738bfc44c17d72272e198d8d3ae5f598c802d97'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the creator holds every role
  for:
  - evidence-1
- id: role-501e
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: userRoles(address)(uint256)
  args:
  - '0x501e13c2ae8d9232b88f63e87dfa1df28103acb6'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 0x501e13c2 holds every role
  for:
  - evidence-1
- id: role-aa48
  call: '0xb314d6159dfcc89743dd43f514a5325594201369'
  fn: userRoles(address)(uint256)
  args:
  - '0xaa4812ead3c0e009995fdbcbbee9211eeaeb42fb'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 0xaa4812ea holds every role
  for:
  - evidence-1
- id: code-5738
  code: '0x5738bfc44c17d72272e198d8d3ae5f598c802d97'
  is: empty
  says: the creator has no code
  for:
  - evidence-1
- id: code-501e
  code: '0x501e13c2ae8d9232b88f63e87dfa1df28103acb6'
  is: empty
  says: 0x501e13c2 has no code
  for:
  - evidence-1
- id: code-aa48
  code: '0xaa4812ead3c0e009995fdbcbbee9211eeaeb42fb'
  is: empty
  says: 0xaa4812ea has no code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b314d615, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CryptoMiner World ChestFactory (unverified; team source at f6915bd): updateMsig recovers co-signing
    managers with ecrecover, no ERC-1271; with multisig mode off at the block, a manager''s direct updateRole works,
    so a migrated manager loses only signed requests. Moved from PQ-17 to PQ-19, INFORMATIONAL, candidate (bytecode).
    Refuter agrees; verify_card accepted. Noted, not on the card: any manager can turn multisig mode on with updateFeatures,
    which would leave signed requests as the only role path; role grants after the first 2,000 blocks were not scanned.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateMsig recovers managers with ecrecover, no ERC-1271 (src, prefix, no1271); multisig mode is off and a manager's direct updateRole succeeds (msig-off, direct-ok)"
  claims: "b292b3fd32de4d95fd2a939d3afe28e3acb07da1913375f59d7107e5e0493731"
related: []
---

## What happens

This CryptoMiner World chest factory lets its managers change roles and features by a direct call, or by a request one manager sends with another's ECDSA signature. A manager whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [Three manager accounts](https://etherscan.io/address/0xb314d6159dfcc89743dd43f514a5325594201369#events) hold every role, and none of them has code.
- [The deployed code](https://etherscan.io/address/0xb314d6159dfcc89743dd43f514a5325594201369#code) recovers signers with ecrecover over an eth_sign message and has no ERC-1271 call.
- [Multisig mode is off](https://etherscan.io/address/0xb314d6159dfcc89743dd43f514a5325594201369#code), so a manager can still change a role by calling updateRole itself.

## Reviewer notes

### Mechanism

The code is unverified on chain. The team lists this address as its ChestFactory, and FACTORY_UID matches the published ChestFactory, which inherits AccessMultiSig. updateMsig (selector 0xe5b64167) counts the sender if it holds ROLE_ACCESS_MANAGER, then recovers each (v, r, s) with ecrecover, first over the eth_sign prefix of keccak(to, role, expiresOn, nonce, this), then over the bare hash, and counts a recovered address that holds ROLE_ACCESS_MANAGER; it requires exactly MSIG_QUORUM = 2 distinct managers. There is no ERC-1271 call and no code-size branch. updateRole (and updateFeatures) let one manager act directly while FEATURE_MSIG_ENABLED is off, which it is at the block (features = 0). Three EOAs hold the full mask: the creator and the two it granted in the RoleUpdated logs right after deployment. Under EIP-8151 a manager whose account has real code gets no address back from ecrecover, so its signature never counts. It keeps the direct path: updateRole while multisig mode is off, and the sender slot of updateMsig when it is on. Both precompile calls forward all remaining gas (GAS before STATICCALL), so nothing fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for managers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code, and the published source has none.
- Ruled out: a fixed gas amount: both ecrecover calls pass GAS to STATICCALL.
- Ruled out: a stored-signer notice: the same act stays open to a manager by a direct call (updateRole, or as the sender of updateMsig), so it is a lost signed shortcut, not a key to rotate.
- Ruled out: a closed path: three EOA managers hold ROLE_ACCESS_MANAGER at the block, so updateMsig can still succeed with one sending and another signing.
- Ruled out: a role grant later than the first 2,000 blocks: only the logs of blocks 8,355,238 to 8,357,237 were read; the role reads at the block are what the card rests on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
