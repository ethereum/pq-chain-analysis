---
id: contract-1e183b23-entry-by-own-signature-only
format: 2
title: Vault keepers cannot set an operation key whose account has real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a key's account moves to real code; keys already set stay recorded.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e183b23103ade31d88218419739d37e16036b41'
  code: decompiled
  code_url: code/0x2c317085b1dd14c8b878667aa7a8405f98e1a8354c6f8262c22ff55ca0af2eed.sol
  proxy_of: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  copies: 4
  family: e212c146d29c3153ec0d7b3f5325a40a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 75
impact: liveness
action: Tell vault keepers to set operation keys before those accounts move to real code, or upgrade to accept ERC-1271
  proofs.
evidence_level: bytecode
checks:
- id: tx-set
  tx: '0x23f8563acfe6e55eec314a6ad158409055de2ff859dcc865c6a5afcca93e207f'
  to: '0x1e183b23103ade31d88218419739d37e16036b41'
  ok: true
  says: a vault keeper's setOperationEthKey call with its new key's signature succeeded
  for:
  - evidence-1
- id: live
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  from: '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  data: '0xf30a764c000000000000000000000000f93892d520630d3eb0ed9a2157746e0a63a9e6f200000000000000000000000053ac51ab198950249a76ba3e3eaa97375cdac86a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419a06d8b41c4512d41e2007a8625975d26137642e491d9632b5d6b982be0262583cb853bc1d6381c401c95f80c1d70c3dc90164e8a8ec0b1a06725ac4266e3a681c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: at the block the same keeper's call with that key's signature still succeeds, so the path is live
  for:
  - evidence-1
  - justification
  - what
- id: bound-key
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  from: '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  data: '0xf30a764c000000000000000000000000f93892d520630d3eb0ed9a2157746e0a63a9e6f200000000000000000000000053ac51ab198950249a76ba3e3eaa97375cdac86b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419a06d8b41c4512d41e2007a8625975d26137642e491d9632b5d6b982be0262583cb853bc1d6381c401c95f80c1d70c3dc90164e8a8ec0b1a06725ac4266e3a681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x15971b66'
  says: 'the same signature for another key reverts with InvalidEthProofOfPossession: the key named must have signed'
  for:
  - evidence-1
  - what
- id: bound-keeper
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  from: '0x209a705d8a3e64aabce37ee2334f52c72777cc59'
  data: '0xf30a764c000000000000000000000000f93892d520630d3eb0ed9a2157746e0a63a9e6f200000000000000000000000053ac51ab198950249a76ba3e3eaa97375cdac86a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419a06d8b41c4512d41e2007a8625975d26137642e491d9632b5d6b982be0262583cb853bc1d6381c401c95f80c1d70c3dc90164e8a8ec0b1a06725ac4266e3a681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x15971b66'
  says: 'the same signature sent by another keeper reverts: the proof binds the keeper too'
  for:
  - what
- id: keeper
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: isVaultKeeper(address,address)(bool)
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  is: true
  says: the caller is a listed vault keeper of the application
  for:
  - what
- id: not-blocked
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: isBlocklistedVaultKeeper(address,address)(bool)
  args:
  - '0xf93892d520630d3eb0ed9a2157746e0a63a9e6f2'
  - '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  is: false
  says: that keeper is not blocklisted at the block
  for:
  - what
- id: unpaused
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: pauseState()(uint8)
  is: 0
  says: the registry is neither paused nor frozen at the block
  for:
  - what
- id: pause-no-guard
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  from: '0xd4166bdc21fc0ce608e63d2800f958a4435ddc9c'
  data: '0xf30a764c000000000000000000000000f93892d520630d3eb0ed9a2157746e0a63a9e6f200000000000000000000000053ac51ab198950249a76ba3e3eaa97375cdac86a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419a06d8b41c4512d41e2007a8625975d26137642e491d9632b5d6b982be0262583cb853bc1d6381c401c95f80c1d70c3dc90164e8a8ec0b1a06725ac4266e3a681c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1e183b23103ade31d88218419739d37e16036b41':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 0x
  says: 'with the pause state set to paused, setOperationEthKey still succeeds: pausing does not guard it'
  for:
  - what
- id: admin-path
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  from: '0x2498eebde75ec91e951a883d42d1084402bf0590'
  data: '0xa1943055000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000209a705d8a3e64aabce37ee2334f52c72777cc59f36560c13c8c5fc75d45cf96716e0597fecbcbb6a518c5c357a42fdfc72ad1f400000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000d4166bdc21fc0ce608e63d2800f958a4435ddc9c000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000225120bbf7ebbcd67626bd1eb215b87859b4140f6ee55b019ad61b4a994050e6eec6620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xfce698f7'
  says: registerApplication by the admin naming an operation key with no signature reverts in the ECDSA check (ECDSAInvalidSignatureLength)
  for:
  - what
- id: admin-role
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x1ed62fc876d64f57d676f69de3c912671b23b0ea264a0d39c39294757f190268'
  - '0x2498eebde75ec91e951a883d42d1084402bf0590'
  is: true
  says: this address holds TBV_PROTOCOL_ADMIN, the role that registers applications and keepers
  for:
  - notes
- id: default-admin
  call: '0x1e183b23103ade31d88218419739d37e16036b41'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2498eebde75ec91e951a883d42d1084402bf0590'
  is: true
  says: the same address holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: ecdsa-code
  bytecode: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-oz
  bytecode: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery carries the ECDSA library's upper bound on s
  for:
  - evidence-2
- id: no1271
  bytecode: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
- id: upgrade
  selector: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation can be replaced through upgradeToAndCall
  for:
  - action
- id: blocklist
  selector: '0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77'
  fn: setVaultKeeperBlocklist(address,address,bool)
  says: the admin can blocklist a keeper, which closes its path
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e183b23, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-21; setOperationEthKey live, pause does
    not stop it; addVaultKeepersVersion also needs the key''s signature.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block show setOperationEthKey is live and key- and keeper-bound, registerApplication's empty proof hits ECDSA, and the bytecode has ecrecover with no ERC-1271"
  claims: "163db2e3e2c53c31f530ef0ddc8094e327a7067e63c29f6ed40c0918b81557f6"
related: []
---

## What happens

The registry sets a vault keeper's operation Ethereum key only with that key's ECDSA signature, also when the admin names it while registering an application. Live at the block for listed keepers not blocklisted. A key whose account has real code cannot be set; an EIP-7702 delegation still works.

## Evidence

- [A keeper's call](https://etherscan.io/tx/0x23f8563acfe6e55eec314a6ad158409055de2ff859dcc865c6a5afcca93e207f) set its operation key with that key's signature; the same call for another key reverts.
- [The registry's code](https://etherscan.io/address/0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77#code) calls the ECDSA precompile and never asks ERC-1271.

## Reviewer notes

### Mechanism

The proxy runs unverified code (selectors resolved by name). setOperationEthKey(app, key, proof) requires the caller to be a vault keeper of the app's current keeper version and not blocklisted, and key to be nonzero; it then recovers the proof with ECDSA (OpenZeppelin tryRecover, precompile 0x01 with all gas) and reverts InvalidEthProofOfPossession unless the recovered address is key. The signed message binds keeper and key: the real proof replays for its keeper but fails for another key or another keeper. registerApplication and addVaultKeepersVersion (TBV_PROTOCOL_ADMIN) take per-keeper tuples with an optional operation key and its proof; in registerApplication a key with an empty proof reverts in the same ECDSA check. addVaultKeepersVersion refuses a key for a keeper that already has one (EthKeyAlreadyRegistered); its proof check for a keeper without a key was not exercised, as no such keeper exists here. Pause and freeze do not guard setOperationEthKey (a call with the pause state overridden to paused succeeds). The admin, a contract holding TBV_PROTOCOL_ADMIN and DEFAULT_ADMIN_ROLE, can blocklist a keeper (setVaultKeeperBlocklist) or replace the keeper list, and can upgrade the UUPS implementation. Under EIP-8151 a key whose account has real code recovers to nothing, so it cannot be set; keys already set are only read back by getters here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: a direct path that sets an operation key without its signature: setOperationEthKey and registerApplication both run the ECDSA check (calls at the block); addVaultKeepersVersion takes the same tuple and is assumed to, untested.
- Ruled out: the Bitcoin key proof (setOperationBtcKey, keeper registration): it is checked by a delegated BIP-340 library that uses the ecrecover trick on an address derived from the proof's R point, not an account, so EIP-8151 does not change it.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: pausing: the pause state does not guard setOperationEthKey.
- Ruled out: the family's 3 other addresses are separate rows and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
