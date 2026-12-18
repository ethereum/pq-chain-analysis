---
id: whitelistedminter-d3ff3377-signed-shortcut-lost
format: 2
title: Minter keys lose relayed domain mints once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A minter key loses the relayed path only by moving its own account to real code; direct minting stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  name: WhitelistedMinter
  project: unstoppable-domains
  label: 'Unstoppable Domains: Whitelisted Minter'
  code: verified
  code_url: https://etherscan.io/address/0xd3ff3377b0ceade1303daf9db04068ef8a650757#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint by direct call from any whitelisted key whose account takes real code, or whitelist a new key for relayed
  mints first.
evidence_level: source
checks:
- id: relay
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  lines:
  - 2002
  - 2009
  has: function relay(bytes calldata data, bytes calldata signature) external returns(bytes memory) {
  says: relay is external with no caller check, recovers the signer and calls this contract with the signed data
  for:
  - evidence-1
  - what
- id: verify
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  lines:
  - 2037
  - 2043
  has: 'require(isWhitelisted(signer), ''WhitelistedMinter: SIGNER_IS_NOT_WHITELISTED'');'
  says: verifySigner recovers the signer with ECDSA and requires it to be whitelisted, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  line: 68
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: direct
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  lines:
  - 1904
  - 1908
  has: onlyWhitelisted
  says: mintSLD can be called directly by any whitelisted account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addwl
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  line: 188
  has: function addWhitelisted(address account) public onlyWhitelistAdmin {
  says: a whitelist admin can whitelist a new key
  for:
  - action
- id: onlyminter
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  line: 1371
  has: function mintSLD(address to, string memory label) public onlyMinter {
  says: the minting controller mints only for a minter
  for:
  - what
- id: notminter
  call: '0xb0ee56339c3253361730f50c08d3d7817ecd60ca'
  fn: isMinter(address)(bool)
  args:
  - '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  is: 'false'
  says: the minting controller does not count this contract as a minter at the block
  for:
  - evidence-2
  - what
- id: ctrlslot
  storage: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  slot: '0x2'
  is: '0x000000000000000000000000b0ee56339c3253361730f50c08d3d7817ecd60ca'
  says: this contract's minting controller is 0xb0ee56339c3253361730f50c08d3d7817ecd60ca
  for:
  - notes
- id: ctrl
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: isController(address)(bool)
  args:
  - '0xb0ee56339c3253361730f50c08d3d7817ecd60ca'
  is: 'true'
  says: the minting controller is still a controller of the registry
  for:
  - what
- id: tx2020
  tx: '0x6ded24bb72253e34c0f014533d747c5d5ed0cc19f53614fe2996d63f549274fd'
  to: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  ok: true
  says: a relayed mint through this contract succeeded in 2020
  for:
  - evidence-2
- id: name
  source: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  file: WhitelistedMinter.sol
  line: 1813
  has: string public constant NAME = 'Unstoppable Whitelisted Minter';
  says: the verified source names the contract Unstoppable Whitelisted Minter
  for:
  - project
- id: nolate
  logs: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  topic: '0x9490f91465d0d2c12728b9ad47d5f1dd2ac3ef39394796e54a48b94db0b33725'
  from: 20452000
  to: 20453999
  count: 0
  says: no relayed call succeeded in blocks 20,452,000 to 20,453,999
  for:
  - notes
- id: signerwl
  call: '0xd3ff3377b0ceade1303daf9db04068ef8a650757'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x2779d728aabbb3d9cff69035fe39e8683523fe58'
  is: 'true'
  says: 0x2779d728aabbb3d9cff69035fe39e8683523fe58 is whitelisted at the block
  for:
  - notes
- id: signercode
  code: '0x2779d728aabbb3d9cff69035fe39e8683523fe58'
  is: empty
  says: 0x2779d728aabbb3d9cff69035fe39e8683523fe58 has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3ff3377, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Unstoppable WhitelistedMinter relayed mint is ECDSA-only, a whitelisted
    key can mint directly; dormant (not a minter at the block) but Safe 0x6beca92600be24179ae70a430aef4ae632fdddc8
    can re-add it. Candidate. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c5a530606aa671ee444a7126ee516b70f5edbc3a761fb233688ab7794dc55444"
related: []
---

## What happens

This domain minter lets anyone relay a mint signed by a whitelisted key; that key can also mint directly. It is dormant: its minting controller no longer counts it as a minter, so every mint reverts. A key whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working.

## Evidence

- [relay](https://etherscan.io/address/0xd3ff3377b0ceade1303daf9db04068ef8a650757#code) recovers the signer with ECDSA and requires it to be whitelisted; mintSLD lets a whitelisted key mint directly.
- [A relayed mint](https://etherscan.io/tx/0x6ded24bb72253e34c0f014533d747c5d5ed0cc19f53614fe2996d63f549274fd) used the path in 2020; its minting controller no longer lists this contract as a minter.

## Reviewer notes

### Mechanism

relay (lines 2002-2022) is open to anyone: it hashes the call data, verifySigner (lines 2037-2043) recovers the signer with ECDSA over the hash and this address, requires it to be whitelisted, then calls one of nine mint functions on this contract itself, which is whitelisted from its constructor (line 1868). The same mint functions (lines 1904-1986) are open to any whitelisted caller directly. Each forwards to MintingController 0xb0ee56339c3253361730f50c08d3d7817ecd60ca, whose mint functions are onlyMinter (line 1371); at the block isMinter(this) is false, so every mint, relayed or direct, reverts. MintingController is still a controller of Registry 0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe, and a current minter could add this contract back with addMinter (line 284). The signer recovered most often in the study's tables, 0x2779d728aabbb3d9cff69035fe39e8683523fe58, is still whitelisted and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifySigner (lines 2037-2043) only recovers with ECDSA.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover through Solidity (line 68), and the scan records no gas constant.
- Ruled out: a signature relied on before an on-chain check: the relayed call is checked and used in the same call.
- Ruled out: a stored-signer notice: the whitelisted key can do the same mint by a direct call, so the relay is a shortcut.
- Ruled out: recent signed use: no Relayed event from this address in blocks 20,452,000 to 20,453,999, around the last recovery the study's table records; no call to it in the 90 days to the block.

### Questions

- Does any account still hold the minter role of MintingController 0xb0ee56339c3253361730f50c08d3d7817ecd60ca, able to add this contract back with addMinter? Its MinterAdded and MinterRemoved logs would show it. If none, the path is closed for good and this address is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
