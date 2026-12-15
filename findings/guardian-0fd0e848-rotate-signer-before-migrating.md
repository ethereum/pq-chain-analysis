---
id: guardian-0fd0e848-rotate-signer-before-migrating
format: 2
title: Mint signing keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are accepted only from two stored keys; an admin-role holder can replace each one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  name: Guardian
  code: verified
  code_url: https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each mint signer key with its update function before that key's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  file: Guardian.sol
  line: 1311
  has: contract Guardian is AccessControl {
  says: the contract is named Guardian
  for:
  - name
- id: rrec
  source: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  file: Guardian.sol
  line: 1399
  has: _msgHash.recover(_signature) == reservedMintSigner,
  says: reservedMint requires the ECDSA recovery to equal the stored reserved signer
  for:
  - evidence-2
  - justification
  - what
- id: wrec
  source: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  file: Guardian.sol
  line: 1448
  has: _msgHash.recover(_signature) == whitelistMintSigner,
  says: whitelistMint requires the ECDSA recovery to equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: rset
  source: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  file: Guardian.sol
  lines:
  - 1472
  - 1480
  has: function updateReservedMintSigner(address _signer) public {
  says: updateReservedMintSigner requires the admin role and replaces the reserved signer
  for:
  - action
  - justification
  - what
- id: wset
  source: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  file: Guardian.sol
  lines:
  - 1485
  - 1493
  has: function updateWhitelistMintSigner(address _signer) public {
  says: updateWhitelistMintSigner requires the admin role and replaces the whitelist signer
  for:
  - action
  - justification
  - what
- id: rsig
  call: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  fn: getReservedMintSignerAddress()(address)
  is: '0x43bc83F8dbB2967b2a420541dC61977Ae5C09831'
  says: the reserved signer
  for:
  - notes
- id: wsig
  call: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  fn: getWhitelistMintSignerAddress()(address)
  is: '0x329B50515c84cf91C60a982C4e6c0495CACc7b90'
  says: the whitelist signer
  for:
  - notes
- id: rcode
  code: '0x43bc83f8dbb2967b2a420541dc61977ae5c09831'
  is: empty
  says: the reserved signer account has no code
  for:
  - what
- id: wcode
  code: '0x329b50515c84cf91c60a982c4e6c0495cacc7b90'
  is: empty
  says: the whitelist signer account has no code
  for:
  - what
- id: rnon
  nonce: '0x43bc83f8dbb2967b2a420541dc61977ae5c09831'
  is: 0
  says: the reserved signer account has sent no transaction
  for:
  - what
- id: wnon
  nonce: '0x329b50515c84cf91c60a982c4e6c0495cacc7b90'
  is: 0
  says: the whitelist signer account has sent no transaction
  for:
  - what
- id: sale
  call: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  fn: getIsWhitelistSaleActive()(bool)
  is: 'true'
  says: the whitelist sale flag reads true
  for:
  - what
- id: wmin
  call: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  fn: getWhitelistMintedSupply()(uint256)
  is: '164'
  says: the whitelist minted count
  for:
  - notes
- id: wcap
  call: '0x0fd0e84885558810aa0fd70f41a151df89e9e46f'
  fn: getTotalWhitelistSupply()(uint256)
  is: '989'
  says: the whitelist supply cap
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0fd0e848, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are accepted only from two stored keys; an admin-role holder
    can replace each one.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whole functions read: reservedMint/whitelistMint require recover()==stored signer (Guardian.sol:1399,1448); update setters guarded by hasRole(ADMIN_ROLE) (1472-1493); signers have no code, nonce 0."
  claims: "8475b3533df1c3fc781243349f5fe726b518f6fe3ed0fe0b1aa2139eed8d606e"
related: []
---

## What happens

Each mint function recovers its signature with ECDSA and requires the stored reserved or whitelist signer. Both signers read as accounts with no code and no sent transactions; the whitelist sale flag reads true. An admin-role holder can replace either key.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored whitelist signer.
- [reservedMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored reserved signer.

## Reviewer notes

### Mechanism

rrec and wrec: each mint function recovers with ECDSA and compares to a stored signer. rset and wset: the update functions require the admin role. rsig and wsig read the current signers; rcode, wcode, rnon and wnon read those accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: sale: the whitelist sale flag reads true, so the whitelist path is not switched off by that flag; wmin and wcap read its minted count and cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
