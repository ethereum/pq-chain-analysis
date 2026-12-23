---
id: issuetoken-2bd019a5-rotate-signer-before-migrating
format: 2
title: IssueToken's signed registrations fail once a registrar takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a registrar moves its account to real code; the project can list a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0xc484bb9549ee397296f9c5600a48b00c61507457#code
  proxy_of: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  copies: 2
  family: ce320b18e08d7a3502c5a48cf00d3987
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Register a new registrar key on the controller before that registrar's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  file: contracts/IssueToken.sol
  line: 1517
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner recovers the registrar's signature with ecrecover
  for:
  - evidence-1
  - what
- id: registrar
  source: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  file: contracts/IssueToken.sol
  lines:
  - 1455
  - 1461
  has: KECCAK_REGISTRAR, recoveredSigner,
  says: the recovered address must be a registrar or third-party registrar the controller lists
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  source: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  file: contracts/IssueToken.sol
  line: 536
  has: return IController(peerTreasuryController).isOfficialDoubleEntityFast(t1, a1, t2, a2, isAnd);
  says: the registrar set is read from the controller the token names
  for:
  - what
- id: no-1271
  selector: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation holds no ERC-1271 selector for a signer with code
  for:
  - what
- id: none
  call: '0xfa00f5a1b84e9388a7ba249a87933ad6ab1d5cae'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 0
  says: the controller lists no Registrar at the block
  for:
  - evidence-2
  - what
- id: none-tpr
  call: '0xfa00f5a1b84e9388a7ba249a87933ad6ab1d5cae'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0x74cd39905d2efe2e1cc1dfdfc02faa5db16811d565373f777c75f1d45ff1e739'
  is: 0
  says: the controller lists no ThirdPartyRegistrar at the block
  for:
  - evidence-2
  - what
- id: tokenadmin
  call: '0xfa00f5a1b84e9388a7ba249a87933ad6ab1d5cae'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd01c1f89706a0671c5c44ffc5d689adc3a21bfa657c0a0afa7ee1daea6936cb3'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c is the token's TokenAdmin in the controller
  for:
  - action
  - evidence-2
  - what
- id: adds
  call: '0xfa00f5a1b84e9388a7ba249a87933ad6ab1d5cae'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000002'
  - probe
  - probe
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: the TokenAdmin can register a new registrar at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlysuper
  call: '0xfa00f5a1b84e9388a7ba249a87933ad6ab1d5cae'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000002'
  - probe
  - probe
  from: '0x5fd1abd3c8f8959dda65fbad5579f3b4ec413971'
  reverts_with: '0x1209d2d2'
  says: another address cannot register a registrar (OnlySuper)
  for:
  - justification
- id: reverts
  call: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  fn: whitelistUserWithRegKey(address,bool,bytes,string,uint64)(address)
  args:
  - '0x5fd1abd3c8f8959dda65fbad5579f3b4ec413971'
  - false
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  - note
  - 2000000000
  from: '0x5fd1abd3c8f8959dda65fbad5579f3b4ec413971'
  reverts_with: '0x27fd0962'
  says: a signature that recovers to no listed registrar reverts the registration
  for:
  - notes
- id: activated
  call: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  fn: isActivated()(bool)
  is: true
  says: the token is activated at the block
  for:
  - evidence-3
- id: gating
  call: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  fn: gatingActive()(bool)
  is: true
  says: gating is on, so a receiver must be whitelisted
  for:
  - evidence-3
- id: whitelist-empty
  call: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  fn: getWhitelistedUserCount()(uint256)
  is: 0
  says: no user has been registered yet
  for:
  - evidence-3
- id: direct-fn
  source: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  file: contracts/IssueToken.sol
  line: 1237
  has: function addWhitelistedUsers(WhitelistEntry[] calldata entries) external {
  says: addWhitelistedUsers adds users without any signature
  for:
  - notes
- id: direct-gate
  source: '0xc484bb9549ee397296f9c5600a48b00c61507457'
  file: contracts/IssueToken.sol
  lines:
  - 1248
  - 1253
  has: KECCAK_SMART_CONTRACT, msg.sender,
  says: the caller must be a listed registrar or a registered SmartContract
  for:
  - notes
- id: clone
  code: '0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc'
  is: contract
  bytes: 45
  says: this address runs a 45-byte clone proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2bd019a5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The IssueToken''s whitelistUserWithRegKey compares the recovered registrar address with the token''s
    treasury controller''s stored Registrar and ThirdPartyRegistrar sets, and the controller lists none of either
    at the block, so the signed path is dormant rather than live. It is not closed for good: addOfficialEntity(''Registrar'',
    ...) from the TokenAdmin 0xEAD140... succeeds while any other caller reverts OnlySuper. INFORMATIONAL, PQ-17:
    nothing fails unless a registrar''s account takes real code, and a registrar can be registered first. A Registrar-type
    holder can also whitelist by addWhitelistedUsers, which the card names. Refuter agreed, re-running the controller''s
    counts and a real signature.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistUserWithRegKey recovers the registrar's signature and reverts unless the address is a registrar the treasury controller lists; the controller lists none at the block and its TokenAdmin can add one, so the path is dormant rather than closed. PQ-17 and INFORMATIONAL fit. The card states the dormancy and the second unsigned path."
  claims: "8e439ae51218804c6ccee37a94aee875982b71b883b99e61d0a09b1f03f84c9d"
related: []
---

## What happens

The token's signed registration recovers a registrar's signature and requires a key its controller lists. A registrar whose account takes real code recovers nothing, so its signatures fail until a key is replaced. At the block no registrar is listed; the TokenAdmin can add one.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0xc484bb9549ee397296f9c5600a48b00c61507457#code) recovers the signature with ecrecover and reverts unless the address is a listed registrar.
- The [controller](https://etherscan.io/address/0xFA00F5a1B84E9388A7ba249a87933ad6ab1D5Cae) lists no registrar at the block; its TokenAdmin can add one.
- The [token](https://etherscan.io/address/0x2bd019a57a39e2604e9ce624e74af8d5a5e1e9bc) is activated and gating is on; no user has been registered yet, so the signed path has not been used.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (IssueToken.sol:1417) rebuilds the registrar's message from the user, this token, the US flag, an expiry and the note hash, then calls recoverSigner (1503-1518), a raw ecrecover with a 65-byte length check and no code-size branch. The recovered address must be a Registrar or ThirdPartyRegistrar in the controller the token names (1455-1461, through _ctrlDouble at line 536). Under EIP-8151 an account with real code recovers nothing, so the controller call reverts and the registration fails. The registrar set lives in the controller 0xFA00F5a1B84E9388A7ba249a87933ad6ab1D5Cae, not in the token: at the block it lists no Registrar and no ThirdPartyRegistrar, and its TokenAdmin 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c can add one (a call from that address returns true, from another address it reverts OnlySuper). addWhitelistedUsers (1237-1253) is a second, unsigned path for a listed registrar or a registered SmartContract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: recoverSigner is a raw ecrecover (lines 1503-1518) and the implementation holds no isValidSignature selector, so a signer with code is not asked another way.
- Ruled out: A direct path for the registrar itself: addWhitelistedUsers (1237-1253) needs a listed registrar or a registered SmartContract as the caller, and an account with real code cannot send transactions, so it does not replace the registrar's key.
- Ruled out: Unused implementation: this address is a 45-byte clone of 0xc484bb9549ee397296f9c5600a48b00c61507457, initialized and activated, with 4 calls in the 90 days to the block.
- Ruled out: Another recovery on this token: permit recovers the owner's own key and approve does the same without a signature, which is a different issue.
- Ruled out: A fixed gas amount: recoverSigner calls ecrecover directly with no gas cap (line 1517), and the dossier's scanner read no fixed gas amount for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
