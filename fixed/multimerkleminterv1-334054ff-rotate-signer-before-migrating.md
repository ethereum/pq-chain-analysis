---
id: multimerkleminterv1-334054ff-rotate-signer-before-migrating
format: 2
title: Art minter stops selling if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; each project's artist can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  name: MultiMerkleMinterV1
  code: verified
  code_url: https://etherscan.io/address/0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173#code
  copies: 2
  family: 4a978f0a4bbb159f026175b7c897ec2a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call updateSystemAddress with a new signer for each project before the current signer's account moves to
  real code.
evidence_level: source
checks:
- id: sigreq
  source: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 417
  - 420
  has: require(isValidSignature( _projectConfig.systemAddress, keccak256(abi.encodePacked(msg.sender, amount, _nonce)),
    sig), "Invalid Signature"
  says: purchaseMMM requires a signature by the project's stored systemAddress
  for:
  - evidence-1
  - what
- id: recover
  source: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 670
  - 673
  has: return signedHash.recover(signature) == _systemAddress;
  says: the signature is recovered with ECDSA and compared with the stored address; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 656
  - 659
  has: function updateSystemAddress(uint256 _projectId, address _address) external onlyArtist(_projectId) { ProjectConfig
    storage _projectConfig = projectConfig[_projectId]; _projectConfig.systemAddress = _address;
  says: the project's artist replaces the project's signer
  for:
  - action
  - evidence-1
  - justification
- id: comment
  source: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 667
  - 669
  has: Artist Owner should call `updateSystemAddress` with
  says: the source tells the artist to set the address of the backend's signing key
  for:
  - action
- id: corename
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: name()(string)
  is: Tender Flex
  says: the core art contract this minter serves is named Tender Flex
  for:
  - what
- id: core
  call: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  fn: genArt721CoreAddress()(address)
  is: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  says: the minter's core contract
  for:
  - notes
- id: minter1
  call: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  fn: getMinterForProject(uint256)(address)
  args:
  - 1
  is: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  says: the minter filter names this minter for project 1
  for:
  - what
- id: minter2
  call: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  fn: getMinterForProject(uint256)(address)
  args:
  - 2
  is: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  says: the minter filter names this minter for project 2
  for:
  - what
- id: filter
  call: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  fn: minterFilterAddress()(address)
  is: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  says: the minter's filter
  for:
  - notes
- id: cfg1
  call: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  fn: projectConfig(uint256)(bool,bool,uint8,uint8,uint24,address)
  args:
  - 1
  is:
  - false
  - true
  - 1
  - 1
  - 0
  - '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  says: project 1's signer is 0xbba1…193b
  for:
  - evidence-2
- id: cfg2
  call: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  fn: projectConfig(uint256)(bool,bool,uint8,uint8,uint24,address)
  args:
  - 2
  is:
  - false
  - true
  - 4
  - 4
  - 250
  - '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  says: project 2's signer is 0xbba1…193b, in its fourth stage
  for:
  - evidence-2
- id: signercode
  code: '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  is: 0
  says: the signer has never sent a transaction; it signs off-chain
  for:
  - notes
- id: state1
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectStateData(uint256)(uint256,uint256,bool,bool,uint256,bool)
  args:
  - 1
  is:
  - 155
  - 155
  - true
  - false
  - 1688043671
  - true
  says: project 1 has 155 of 155 invocations minted
  for:
  - what
- id: state2
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectStateData(uint256)(uint256,uint256,bool,bool,uint256,bool)
  args:
  - 2
  is:
  - 199
  - 250
  - true
  - true
  - 0
  - false
  says: project 2 has 199 of 250 minted and is paused
  for:
  - what
- id: artist1
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectIdToArtistAddress(uint256)(address)
  args:
  - 1
  is: '0xe96cd5faf715b820cfbb0f6a4ff586aab0a95140'
  says: project 1's artist, who can replace its signer
  for:
  - justification
- id: artist2
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectIdToArtistAddress(uint256)(address)
  args:
  - 2
  is: '0xb28f0c2643c9fcf181a37f0358ce779f00eee687'
  says: project 2's artist, who can replace its signer
  for:
  - justification
- id: artist1nonce
  nonce: '0xe96cd5faf715b820cfbb0f6a4ff586aab0a95140'
  is: 116
  says: project 1's artist has sent transactions
  for:
  - justification
- id: artist2nonce
  nonce: '0xb28f0c2643c9fcf181a37f0358ce779f00eee687'
  is: 78
  says: project 2's artist has sent transactions
  for:
  - justification
- id: onlyartist
  source: '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 133
  has: require(msg.sender == genArtCoreContract_Base.projectIdToArtistAddress(_projectId), "Only Artist");
  says: onlyArtist is the core contract's artist of the project
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173'
  is: 0
  says: the minter holds no ETH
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
- who: r-334054ff, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: MultiMerkleMinterV1 paid mints need one stored signer''s ECDSA signature; each
    project''s artist can updateSystemAddress. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c7db497df731d6e67d6404a415d965279cf321a3984f5885321301f0978c8b0a"
related: []
---

## What happens

This minter sells projects 1 and 2 of the Tender Flex art contract; each paid mint needs an ECDSA signature from the project's stored signer. Project 1 is minted out and project 2 is paused. If the signer's account takes real code, paid mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [purchaseMMM](https://etherscan.io/address/0x334054fffeb4e0cbd93ea3f0d4e04cbc97f3a173#code) requires an ECDSA signature by the project's systemAddress, which the artist replaces with updateSystemAddress.
- Both projects use the signer [0xbba1…193b](https://etherscan.io/address/0xbBA167Ca4334F0B3A6Eaff346c2a2E23Df0a193B), an account with no code.

## Reviewer notes

### Mechanism

purchaseMMM (lines 372-467) checks the local minted-out flag, the current stage, the price and an unused nonce, then requires isValidSignature(systemAddress, keccak256(sender, amount, nonce)) (lines 417-420). isValidSignature (lines 662-674) requires a non-zero systemAddress and compares ECDSA.recover of the eth-signed hash with it; there is no ERC-1271 path. The buyer must be on the stage's Merkle allowlist when a root is set. Mints go through the minter filter to the core contract, and the ETH is split onward, so the minter keeps none. updateSystemAddress (lines 656-659) is onlyArtist: the core contract's projectIdToArtistAddress. At the block, projectConfig(1) and projectConfig(2) both name signer 0xbba1…193b (no code, nonce 0: it signs off-chain only); projectConfig(0) has no signer. The minter filter names this minter for projects 1 and 2. The core's projectStateData shows project 1 at 155 of 155 invocations and project 2 at 199 of 250, paused. The artists 0xe96c…5140 (nonce 116) and 0xb28f…e687 (nonce 78) are accounts with no code that have sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares ECDSA.recover with the stored address (lines 662-674).
- Ruled out: a direct buyer path without a signature: purchase and purchaseTo all revert with ActionNotSupported (lines 683-706); teamMint (lines 469-493) lets the artist mint without a signature, but it is not a sale to buyers.
- Ruled out: a path closed for good: project 2 is paused at the core, not ended (199 of 250 minted), and its artist is a live account; whether and how the artist can lift the pause is a control of the core contract, not read here.
- Ruled out: a rated issue: the recovery uses the library's ecrecover with all gas forwarded, and the signature is checked at purchase time only, so nothing breaks unless the signer's account takes real code.
- Ruled out: other copies: the study's family counts 2 addresses for this code; the other copy was not named in the dossier and is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
