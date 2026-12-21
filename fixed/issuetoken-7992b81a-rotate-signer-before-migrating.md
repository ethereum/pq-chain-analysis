---
id: issuetoken-7992b81a-rotate-signer-before-migrating
format: 2
title: Registrar keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a registrar's account takes real code; no registrar is set now, and the platform
  can add one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  name: IssueToken
  project: equitymint
  code: verified
  code_url: https://etherscan.io/address/0x7992b81a914f74cf8d35d6575d025185e57559b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a registrar's account takes real code, register a replacement registrar key in the controller.
evidence_level: source
checks:
- id: recover
  source: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  file: contracts/IssueToken.sol
  line: 926
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner returns the ecrecover precompile's answer
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  file: contracts/IssueToken.sol
  line: 892
  has: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: whitelistUserWithRegKey recovers the registrar's signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  file: contracts/IssueToken.sol
  lines:
  - 896
  - 902
  has: KECCAK_REGISTRAR, recoveredSigner
  says: the recovered address must be a Registrar or ThirdPartyRegistrar of the controller, else NotRegistrar
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ctrl
  call: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  fn: peerTreasuryController()(address)
  is: '0xE9022f74D23c41E38c229EE76908aF7edf973E23'
  says: the token's controller is 0xE9022f74D23c41E38c229EE76908aF7edf973E23
  for:
  - evidence-2
- id: reg-type
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  reverts_with: '0x9162df4b'
  says: the controller does not know the Registrar type at the block (0x9162df4b is the error InvalidAdminType())
  for:
  - evidence-2
  - justification
  - what
- id: closed
  call: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  fn: whitelistUserWithRegKey(address,bool,bytes,string)(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  - false
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b'
  - note
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x9162df4b'
  says: a self-registration with a well-formed signature reverts at the registrar check (0x9162df4b is the error
    InvalidAdminType())
  for:
  - evidence-2
  - what
- id: super-no-add
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000001'
  - c
  - c
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  reverts_with: '0x9162df4b'
  says: the Super key cannot add a Registrar directly (0x9162df4b is the error InvalidAdminType())
  for:
  - what
- id: super
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the controller lists 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c as its Super key
  for:
  - action
- id: e-code
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: 'the Super key''s account has no code: an ECDSA key controls it'
  for:
  - action
- id: e-to-sc
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - SmartContract
  - '0x0000000000000000000000000000000000000001'
  - c
  - c
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the Super key can list an address as SmartContract (a simulated call)
  for:
  - action
  - justification
  - what
- id: sc-add
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000001'
  - c
  - c
  from: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  is: 'true'
  says: a listed SmartContract can add a Registrar (a simulated call from the token's own address)
  for:
  - action
  - justification
  - what
- id: tp-add
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - ThirdPartyRegistrar
  - '0x0000000000000000000000000000000000000001'
  - c
  - c
  from: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  is: 'true'
  says: a listed SmartContract can add a ThirdPartyRegistrar (a simulated call)
  for:
  - action
- id: sc-listed
  call: '0xe9022f74d23c41e38c229ee76908af7edf973e23'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x0c3f32ed3a01a8e621759e53dd99ded3fdc58eed2b4be7383666a02fd2a759c5'
  - '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  is: 'true'
  says: the controller lists the token as a SmartContract
  for:
  - action
- id: activated
  call: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  fn: isActivated()(bool)
  is: 'true'
  says: the token is activated at the block
  for:
  - notes
- id: project
  source: '0x7992b81a914f74cf8d35d6575d025185e57559b5'
  file: contracts/IssueToken.sol
  line: 14
  has: EquityMint Sovereign Model Token Contract System Component
  says: the verified source names the EquityMint platform
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7992b81a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): IssueToken''s signed self-registration recovers a registrar
    key with plain ecrecover (line 926) and requires it to be a Registrar or ThirdPartyRegistrar listed in its controller.
    The controller has no registrar type at the block, so the path is dormant, not closed: the Super key (live EOA)
    can list a SmartContract that adds a registrar, each step simulated. A Registrar could also whitelist directly;
    PQ-17 kept, as on the other IssueToken cards. Controller read from bytecode. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "a94efb61ab2fbf5a0826c1f5d429ec4769b9c4480194073aa6e18411703786ca"
related: []
---

## What happens

Self-registration needs an ECDSA signature that recovers to a registrar the controller lists. A registrar whose account takes real code recovers nothing; an EIP-7702 delegation still works. At the block the controller knows no registrar type, so the call reverts; the platform key can add one.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0x7992b81a914f74cf8d35d6575d025185e57559b5#code) recovers the signer with ecrecover and accepts only a registrar the controller lists.
- [The controller](https://etherscan.io/address/0xe9022f74d23c41e38c229ee76908af7edf973e23) rejects the registrar type at the block, so a signed self-registration reverts whatever the signature.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (IssueToken.sol line 862) rebuilds a message bound to the user, this token and isUS, recovers the signer with recoverSigner (line 892), which returns the ecrecover precompile's answer (line 926), and accepts it only if the immutable peerTreasuryController lists it as Registrar or ThirdPartyRegistrar (lines 896-902), else NotRegistrar. There is no ERC-1271 path. At block 26,438,999 the controller 0xE9022f74D23c41E38c229EE76908aF7edf973E23 does not know either type: isOfficialEntityFast for Registrar reverts InvalidAdminType, and a call to whitelistUserWithRegKey with a well-formed signature reverts the same way. The Super key 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c (no code) cannot add a Registrar directly (InvalidAdminType), but it can list any address as SmartContract (simulated call returns true), and a listed SmartContract can add a Registrar or ThirdPartyRegistrar (simulated calls from the token's own address return true), which registers the type. So the signed path is dormant, not closed. Once registrars exist, one whose account takes real code fails the comparison under EIP-8151 until the platform lists a replacement. The recovery uses Solidity's ecrecover, which forwards all gas, so nothing fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a registrar with code: the token's code holds neither isValidSignature selector.
- Ruled out: a closed path: the controller rejects the registrar type at the block, but its Super key can list a contract that adds a registrar, so the path can be opened.
- Ruled out: a fixed gas amount: recoverSigner uses Solidity's ecrecover (line 926), which forwards all gas.
- Ruled out: a direct path: addWhitelistedUsers (lines 764-773) lets a Registrar or listed contract whitelist users itself, but not a ThirdPartyRegistrar; the signed path is kept as the trusted-key notice, as on the other IssueToken cards.
- Ruled out: the inherited ERC-20 permit of this token is a separate notice and is not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
