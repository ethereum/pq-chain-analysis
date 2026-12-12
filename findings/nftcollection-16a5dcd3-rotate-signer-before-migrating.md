---
id: nftcollection-16a5dcd3-rotate-signer-before-migrating
format: 2
title: RankingSystem rank updates stop if its authority's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the authority's account takes real code; the owner can then add a new authority key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  name: NftCollection
  code: verified
  code_url: https://etherscan.io/address/0xed18ca524bf2edc9582f3332a65e67ea18446288#code
  proxy_of: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  copies: 2
  family: 971cc734d35432bb1db0508b76078440
  upgradeable: 'yes'
  admin: '0x6172184470ac600f5331749f0f7b149a98ad8423'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new authority key with addAuthority before the current authority's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: onlyauth
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/NftCollection.sol
  line: 87
  has: function updateRankAuthority(UpdateRankParams calldata params) external onlyAuthority whenNotPaused nonReentrant
    {
  says: updateRankAuthority can be called only by an authority, and not while paused
  for:
  - what
  - whose
- id: recover
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/NftCollection.sol
  line: 253
  has: return ECDSA.recover(messageHash, signature);
  says: the signer of the typed message is recovered with OpenZeppelin's ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: isauth
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/NftCollection.sol
  line: 269
  has: if (!_isAuthority(recoveredSigner)) revert InvalidSignature();
  says: the recovered signer must be a stored authority, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: update
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/NftCollection.sol
  line: 91
  has: _updateNFT(params.user, tokenId, params.rank, params.tier, params.tokenURI);
  says: an accepted call sets the holder's rank, tier and token URI
  for:
  - what
- id: zerorevert
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: the library reverts with ECDSAInvalidSignature when the recovery returns zero
  for:
  - evidence-1
  - what
- id: add
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/Whitelisting.sol
  lines:
  - 67
  - 69
  has: function addAuthority(address user) external onlyOwner {
  says: the owner can add an authority key
  for:
  - action
  - justification
  - what
- id: remove
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/Whitelisting.sol
  lines:
  - 77
  - 92
  has: function removeAuthority(address user) external onlyOwner {
  says: the owner can remove an authority key
  for:
  - action
- id: owner
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  fn: owner()(address)
  is: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  says: the owner is 0x366a...6170
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  is: 7
  says: the owner has sent 7 transactions
  for:
  - what
- id: ownerlast
  nonce: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  is: 7
  at: 22182857
  says: the owner had sent all 7 of its transactions by block 22,182,857
  for:
  - what
- id: ownerprev
  nonce: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  is: 6
  at: 22182856
  says: the owner had sent 6 transactions at block 22,182,856
  for:
  - notes
- id: authlen
  storage: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the authority list holds one key
  for:
  - what
- id: authkey
  storage: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  is: '0x000000000000000000000000d8dbdce952bc0d26ae6a683adb765acea5d643b9'
  says: the one authority key is 0xd8db...43b9
  for:
  - justification
  - what
  - whose
- id: authcode
  code: '0xd8dbdce952bc0d26ae6a683adb765acea5d643b9'
  is: empty
  says: the authority account has no code
  for:
  - action
  - justification
- id: authnonce
  nonce: '0xd8dbdce952bc0d26ae6a683adb765acea5d643b9'
  is: 4
  says: the authority has sent 4 transactions
  for:
  - evidence-2
  - what
- id: authlast
  nonce: '0xd8dbdce952bc0d26ae6a683adb765acea5d643b9'
  is: 4
  at: 22182869
  says: the authority had sent all 4 of its transactions by block 22,182,869
  for:
  - evidence-2
  - what
- id: authprev
  nonce: '0xd8dbdce952bc0d26ae6a683adb765acea5d643b9'
  is: 3
  at: 22182868
  says: the authority had sent 3 transactions at block 22,182,868
  for:
  - evidence-2
  - what
- id: auththen
  storage: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  is: '0x000000000000000000000000d8dbdce952bc0d26ae6a683adb765acea5d643b9'
  at: 22182869
  says: 0xd8db...43b9 was already the authority at block 22,182,869
  for:
  - notes
- id: paused
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: lasttx
  tx: '0xbd87b3efddd37a85541ca4c69a15a7ff2897faa5effa57ef175b6702b38ad023'
  to: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  ok: true
  says: the authority's rank update was sent to this proxy and succeeded
  for:
  - evidence-2
  - what
- id: rank
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  fn: getRank(address)(uint8)
  args:
  - '0xe240e5b52a5fc7afaaf54badf542dcc039db879d'
  is: 35
  says: the holder's rank is 35, a value only an authority update sets
  for:
  - notes
- id: holder
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xe240e5b52a5fc7afaaf54badf542dcc039db879d'
  says: token 1 is held by 0xe240...879d
  for:
  - notes
- id: tokens
  storage: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  slot: 6
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one token has been minted
  for:
  - what
- id: simok
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  data: '0x0c6089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000e240e5b52a5fc7afaaf54badf542dcc039db879d00000000000000000000000000000000000000000000000000000000000000413a332dd43dc725b9926328f40489083b1a9670b5fcd608b8b5e164d80a8fb6183910b02513df42439e25239f6b9715b540c4c249aebfd2c94e9edd4e434a1d411b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b697066733a2f2f74657374000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x16a5dcd34b4f69c70181c721dd916a5183224ba0':
      stateDiff:
        '0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a rank update signed by a test key made an authority succeeds
  for:
  - what
- id: simzero
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  data: '0x0c6089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000e240e5b52a5fc7afaaf54badf542dcc039db879d0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b697066733a2f2f74657374000000000000000000000000000000000000000000'
  from: '0xd8dbdce952bc0d26ae6a683adb765acea5d643b9'
  reverts_with: '0xf645eedf'
  says: a signature that recovers zero, as EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature
  for:
  - evidence-1
  - what
- id: simadd
  call: '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  fn: addAuthority(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x366aa1690f10e86b55a3ec7bee1cfc12efe66170'
  is: []
  says: the owner can add a new authority key at the block
  for:
  - action
  - justification
- id: gas
  bytecode: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  has: 9060015afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas, no fixed amount
  for:
  - notes
- id: mintsig
  source: '0xed18ca524bf2edc9582f3332a65e67ea18446288'
  file: contracts/NftCollection.sol
  line: 261
  has: if (recoveredSigner != msg.sender) revert InvalidSignature();
  says: minting with setRank needs the caller's own signature
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16a5dcd34b4f69c70181c721dd916a5183224ba0'
  is: 0
  says: the proxy holds 0 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-16a5dcd3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NftCollection proxy (''RankingSystem'' on chain): rank updates need an ECDSA signature from a
    stored authority key (one authority, no code); a zero recovery reverts ECDSAInvalidSignature until the owner
    (EOA) adds a new key. Live: not paused. Idle since block 22,182,869 (update and token counters unchanged). Holds
    0 ETH (whose = operator). LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed after simulating signed updates.
    No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live rank updates require the sole authority's ECDSA signature, zero recovery reverts, and the owner can rotate the key; no duplicate is listed."
  claims: "70593e0271fc928c53217e2ded1d3211afb54fb305290eb00807aff214b29c33"
related: []
---

## What happens

RankingSystem's authority sets a holder's soulbound NFT rank by a call that must carry an ECDSA signature from a stored authority key. If its one authority's account takes real code, updates revert until the owner adds a new key. It was last used at block 22,182,869.

## Evidence

- [updateRankAuthority](https://etherscan.io/address/0xed18ca524bf2edc9582f3332a65e67ea18446288#code) recovers the signer with ECDSA and reverts unless it is a stored authority; a zero recovery reverts.
- [The authority's last transaction](https://etherscan.io/tx/0xbd87b3efddd37a85541ca4c69a15a7ff2897faa5effa57ef175b6702b38ad023), at block 22,182,869, is a rank update to this contract.

## Reviewer notes

### Mechanism

The proxy runs NftCollection (named RankingSystem on chain), soulbound rank NFTs. updateRankAuthority (line 87) is callable only by an authority and when not paused; it builds an EIP-712 hash of the update, recovers the signer with OpenZeppelin ECDSA.recover (line 253) and requires the signer to be a stored authority (line 269), then sets the holder's rank, tier and URI (line 91). A recovery of zero, which EIP-8151 returns for a signer with real code, makes the library revert with ECDSAInvalidSignature (ECDSA line 173), as a simulated call from the authority with a zero signature shows; a signature from a test key made an authority passes. At the block the authority list holds one key, 0xd8db...43b9, an account with no code that has sent 4 transactions, the last at block 22,182,869 (a rank update). The owner, 0x366a...6170, has no code, last sent at block 22,182,857, and can add or remove authorities (Whitelisting lines 67-92); a simulated addAuthority from it succeeds. The contract is not paused, so the path is live but idle since block 22,182,869: one token has been minted, and its holder's rank 35 was set by authority updates.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an authority with real code: the update check only compares the ECDSA recovery with the stored list (lines 251-270).
- Ruled out: a fixed gas budget for the recovery: the compiled recovery is a STATICCALL to address 1 given all remaining gas, so nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: a closed path: the contract is not paused, its authority key is set and has no code, and the owner that manages the list is an account with no code.
- Ruled out: the mint path is a separate notice: setRank needs the caller's own ECDSA signature (line 261), so a user whose account takes real code cannot mint; it is not folded into this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
