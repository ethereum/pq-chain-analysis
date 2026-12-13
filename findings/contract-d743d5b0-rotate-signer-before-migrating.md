---
id: contract-d743d5b0-rotate-signer-before-migrating
format: 2
title: Action adapter's trusted signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the trusted signer's account takes real code; the governor can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd743d5b09ecea67880c4bc326a18a874bafe246e#code
  proxy_of: '0xf9f721117329c911e297533377bc0e4b6a8b354b'
  copies: 4
  family: f80da18b51d7be91efc03d77a6cf6e88
  upgradeable: 'yes'
  admin: '0xb955186caa749968a1ff69970696b25bff2f0c7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 108
impact: liveness
action: Replace the trusted signer with setTrustedSigner, from the governor, before the signer's account moves to
  real code.
evidence_level: executed
checks:
- id: signer
  call: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  fn: trustedSigner()(address)
  is: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  says: the stored trusted signer is 0xad8a6497
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  is: empty
  says: the trusted signer's account has no code
  for:
  - notes
- id: governor
  call: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  fn: governor()(address)
  is: '0xc679cca4fcbc84302603447e7c0d770248a1280f'
  says: the governor is 0xc679cca4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gov-live
  nonce: '0xc679cca4fcbc84302603447e7c0d770248a1280f'
  min: 49
  says: the governor key has sent transactions
  for:
  - action
  - justification
- id: gov-eoa
  code: '0xc679cca4fcbc84302603447e7c0d770248a1280f'
  is: empty
  says: the governor is an account without code
  for:
  - notes
- id: paused
  call: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  fn: paused()(bool)
  is: false
  says: the proxy is not paused
  for:
  - evidence-2
- id: set-sel
  selector: '0xf9f721117329c911e297533377bc0e4b6a8b354b'
  fn: setTrustedSigner(address)
  says: the implementation has setTrustedSigner
  for:
  - action
  - what
- id: no-1271
  selector: '0xf9f721117329c911e297533377bc0e4b6a8b354b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: no-1271-legacy
  selector: '0xf9f721117329c911e297533377bc0e4b6a8b354b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 call
  for:
  - notes
- id: set-gov
  call: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  from: '0xc679cca4fcbc84302603447e7c0d770248a1280f'
  is: 0x
  says: the governor can call setTrustedSigner at the block
  data: '0x56a1c7010000000000000000000000001111111111111111111111111111111111111111'
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0xd743d5b09ecea67880c4bc326a18a874bafe246e'
  fn: setTrustedSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xdf1c1d29ecc43ba3db99f282d6b19ba0eebb4bd0'
  reverts_with: '0xee3675d4'
  says: anyone else gets NotGovernor
  for:
  - action
  - justification
  - what
- id: acct
  code: '0x94bddf30806b8707169585961bbc2740a9153557'
  is: delegation
  target: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  says: the account in the replayed action is an EIP-7702 account
  for:
  - what
- id: r-today
  replay: '0xc1550312d905be279df35c9f93a498a1949dd87c6397b219e034029956e833c1'
  run: today
  ok: true
  says: the replay reproduces the real action
  for:
  - evidence-1
  - justification
  - what
- id: r-code
  replay: '0xc1550312d905be279df35c9f93a498a1949dd87c6397b219e034029956e833c1'
  run: eip8151_signer_code
  ok: false
  says: with real code at the trusted signer, the action reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-deleg
  replay: '0xc1550312d905be279df35c9f93a498a1949dd87c6397b219e034029956e833c1'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the trusted signer, it succeeds
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0xc1550312d905be279df35c9f93a498a1949dd87c6397b219e034029956e833c1'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the action succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d743d5b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Action adapter proxy (unverified implementation 0xf9f72111): actions need the stored trusted signer''s
    ECDSA signature; the live governor replaces it with setTrustedSigner; the study''s replay of 0xc1550312 reverts
    with real code at the signer and passes with a 7702 delegation; INFORMATIONAL PQ-17. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stored trusted signer 0xad8a has no code; live governor 0xc679 can call setTrustedSigner, others get NotGovernor; no ERC-1271 selector; the study's replay reverts with code at the signer"
  claims: "65f4aa3b6eab70d4c47fdddd95cdd6bef4d175f3f6e8294e87075d5481843211"
related: []
---

## What happens

This proxy runs actions for accounts, such as vault deposits, each authorised by an ECDSA signature of one stored trusted signer. If that signer's account takes real code, the actions revert; an EIP-7702 delegation keeps working. The governor can set a new signer.

## Evidence

- A [real action](https://etherscan.io/tx/0xc1550312d905be279df35c9f93a498a1949dd87c6397b219e034029956e833c1) succeeds as sent and reverts when replayed with real code at the trusted signer.
- The [proxy](https://etherscan.io/address/0xd743d5b09ecea67880c4bc326a18a874bafe246e#readProxyContract) stores the trusted signer and the governor, and is not paused.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code at 0xf9f72111. Read from its bytecode with a decompiler: every execute* action (ERC-4626, Syrup, Centrifuge, Aave, CCTP, Stargate and others) checks a per-caller nonce and a deadline, hashes the action, ecrecovers the 65-byte authorisation and reverts with InvalidActionAuthorization unless it equals the stored trustedSigner. setTrustedSigner(address) reverts with NotGovernor for anyone but the governor, rejects zero, the governor and the registry's guardian, then stores the new signer and emits TrustedSignerUpdated. The governor is an account without code that has sent 49 transactions; governance moves by setGovernor and acceptGovernor. In the replayed transaction a relayer calls a gas-delegation contract's execute(account, this proxy, 0, data) for an account with an EIP-7702 delegation; the action executeErc4626DepositWithSweep recovers the trusted signer 0xad8a6497. The replay with real code at that signer reverts; with a delegation there it succeeds as today.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the implementation's bytecode.
- Ruled out: a signer already unusable: the trusted signer has no code and has sent no transaction (it signs off chain), so it is presumed live.
- Ruled out: a dead setter: setTrustedSigner succeeds in a call from the governor at the block and reverts with NotGovernor from another sender; the governor has no code and a nonce of 49.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: another signer behind the replay's revert: the relay contract checks the account's own signature for 0x94bddf30, an EIP-7702 account, which the code-at-signer run leaves unchanged; only the trusted signer was given code.
- Ruled out: a rated break: the replay under EIP-8151 alone succeeds, using 1,136,523 gas against a limit of 1,641,668.
- Ruled out: three other addresses run this code; this card is about this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
