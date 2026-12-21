---
id: eeseeoffchain-44a46eda-rotate-signer-before-migrating
format: 2
title: Eesee's lot signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the admin multisig can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44a46edae0daa438058ee8519755a1394015f7f9'
  name: EeseeOffchain
  project: eesee
  code: verified
  code_url: https://etherscan.io/address/0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26#code
  proxy_of: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  copies: 2
  family: 31ce5ab3a2f05a742c1b676059610787
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/marketplace/EeseeOffchain.sol
  line: 231
  has: address signer = ECDSAUpgradeable.recover(_hashTypedDataV4(structHash), signatureData.signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isrole
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/marketplace/EeseeOffchain.sol
  lines:
  - 232
  - 347
  has: return _hasRole(SIGNER_ROLE, _addr);
  says: the recovered address must hold SIGNER_ROLE, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: createlot
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/marketplace/EeseeOffchain.sol
  lines:
  - 114
  - 125
  has: _checkSignature(
  says: createLot checks the signature
  for:
  - what
- id: buytickets
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/marketplace/EeseeOffchain.sol
  lines:
  - 139
  - 155
  has: _checkSignature(
  says: buyTickets checks the signature
  for:
  - what
- id: claimasset
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/marketplace/EeseeOffchain.sol
  lines:
  - 170
  - 183
  has: _checkSignature(
  says: claimAsset checks the signature
  for:
  - what
- id: team
  source: '0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26'
  file: contracts/abstract/roles/EeseeRoleHandler.sol
  line: 8
  has: Access manager for Eesee contract ecosystem.
  says: the verified source names Eesee's contract ecosystem
  for:
  - project
- id: am
  call: '0x44a46edae0daa438058ee8519755a1394015f7f9'
  fn: accessManager()(address)
  args: []
  is: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  says: the roles are read from this access manager
  for:
  - evidence-2
  - what
- id: held
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  is: 'true'
  says: 0x090c...575c holds SIGNER_ROLE at the block
  for:
  - evidence-2
  - what
- id: signereoa
  code: '0x090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-2
- id: safeadmin
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x76fa5489f68eaa7596c875893ecfbe2d7d36f249'
  is: 'true'
  says: the Safe 0x76fa...f249 holds ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: safethr
  call: '0x76fa5489f68eaa7596c875893ecfbe2d7d36f249'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the admin Safe needs two signatures
  for:
  - evidence-2
- id: safelive
  call: '0x76fa5489f68eaa7596c875893ecfbe2d7d36f249'
  fn: nonce()(uint256)
  args: []
  is: '236'
  says: the admin Safe has executed 236 transactions
  for:
  - action
- id: grant
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000001111111111111111111111111111111111111111'
  from: '0x76fa5489f68eaa7596c875893ecfbe2d7d36f249'
  is: 0x
  says: grantRole(SIGNER_ROLE, new key) succeeds from the admin Safe
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  from: '0x76fa5489f68eaa7596c875893ecfbe2d7d36f249'
  is: 0x
  says: revokeRole(SIGNER_ROLE, current key) succeeds from the admin Safe
  for:
  - action
  - evidence-2
  - justification
- id: grantother
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x06d919f2'
  says: grantRole reverts with CallerNotAdmin from anyone else
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-44a46eda, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: eesee offchain: users need a SIGNER_ROLE signature to create lots, buy tickets and claim; signer
    key has no code; 2-of-5 admin Safe can rotate the role. Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _checkSignature (EeseeOffchain.sol:231-232) recovers with ECDSA and needs SIGNER_ROLE; the signer is code-less and holds it, the 2-of-5 Safe admin can rotate it, and no ERC-1271 path, pause or timed exit exists."
  claims: "858af75ca4dc17542b3634393fc0c1d27422023b539c03c74bf56768858b4fd6"
related: []
---

## What happens

Users create lots, buy tickets and claim prizes here with an ECDSA signature from a key that holds the signer role. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x54ee2500c03f9d3b49fc38d52c8c6aa080097f26#code) recovers the signer with ECDSA and requires it to hold the signer role.
- [The access manager](https://etherscan.io/address/0xaf753cc76156ab0f2c9f316049cc3df267f78e1a) shows a key with no code holding the signer role; its admin, a 2-of-5 multisig, can grant and revoke it.

## Reviewer notes

### Mechanism

createLot, buyTickets and claimAsset (EeseeOffchain.sol, lines 114-196) call _checkSignature (lines 221-233): it marks the nonce used, returns early when the caller itself holds SIGNER_ROLE (line 228), else checks the deadline and recovers the EIP-712 hash with ECDSAUpgradeable.recover (line 231), then requires the recovered address to hold SIGNER_ROLE in the access manager (lines 232, 346-348). The access manager 0xaf75...8e1a is an immutable of the implementation, read through the proxy. At the block 0x090c...575c, an account with no code and nonce 55, holds SIGNER_ROLE; it was granted at block 19,620,297. The ADMIN_ROLE holder 0x76fa...f249 is a Safe 1.4.1 with threshold 2 of 5 owners and nonce 236; grantRole and revokeRole of SIGNER_ROLE succeed from it in a simulated call and revert with CallerNotAdmin from anyone else. The proxy is a UUPS proxy whose _authorizeUpgrade is onlyAdmin (line 362).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: _checkSignature uses only ECDSAUpgradeable.recover and a role lookup (lines 228-232).
- Ruled out: A direct path for the same act: a signer-role caller skips the signature (line 228), so the signer itself can still call claimAsset to send a prize to a recipient; but createLot and buyTickets pull assets from the caller (lines 125, 155), so users cannot act without the signature.
- Ruled out: A signature another party relies on (a rated finding): the signer can already void any unused signature without migrating, with revokeSignatures (lines 202-211), and signatures carry a deadline; migrating adds nothing, so this is a notice.
- Ruled out: Other signer-role holders: only the logs around the access manager's deployment and the proxy's deployment were read; other holders granted later are not ruled out, which does not change the notice.
- Ruled out: Holdings: the tool reads $0 in ETH and priced tokens; NFTs or unpriced tokens held in escrow for lots were not read, so the card makes no holdings claim.
- Ruled out: The study lists one direct copy of the proxy code from the same deployer; its address is not in the data this review can read, so it is not named here.
- Ruled out: A fixed gas amount: the recovery is OpenZeppelin's ECDSA.recover, a staticcall forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
