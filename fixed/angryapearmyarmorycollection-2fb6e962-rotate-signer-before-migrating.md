---
id: angryapearmyarmorycollection-2fb6e962-rotate-signer-before-migrating
format: 2
title: Angry Ape Army armory mints stop if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: nothing breaks until the signer''s own account takes real code, and the owner
  can replace the key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  name: AngryApeArmyArmoryCollection
  code: verified
  code_url: https://etherscan.io/address/0x2fb6e962283c3ffc048183913bcbf4626ac1a352#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ab71c2025442b694c8585ace2fc06d877469d30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace the signer address before that signer's account takes real code; giveaway still mints items without
  a signature.
evidence_level: source
checks:
- id: mintsig
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/AngryApeArmyArmoryCollection.sol
  lines:
  - 142
  - 143
  has: whenSaleIsActive("Mint") onlySignedTx(
  says: the mint runs only while the Mint sale is active and requires a signed authorization
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/signature/Signature.sol
  lines:
  - 34
  - 37
  has: if (signatureAddress != _signer) revert SignatureFailed(signatureAddress, _signer);
  says: each mint signature is recovered with ECDSA and compared with the stored signer; anything else reverts
  for:
  - evidence-1
  - justification
  - what
- id: evo
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/AngryApeArmyArmoryCollection.sol
  lines:
  - 158
  - 162
  has: if (_evoContract.ownerOf(evoTokenIds_[i]) != _msgSender()) revert NotOwnerOfToken(evoTokenIds_[i]);
  says: a minting caller can only burn Evo tokens it owns, so the mint path is for users' own assets
  for:
  - what
- id: setsigner
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/AngryApeArmyArmoryCollection.sol
  lines:
  - 266
  - 271
  has: function setSignerAddress(address signerAddress_) public onlyAdminOrModerator
  says: the stored signer is replaced by the owner, a default admin or a moderator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: giveaway
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/AngryApeArmyArmoryCollection.sol
  lines:
  - 167
  - 171
  has: public onlyAdmin maxGiveawayLimit(tokenIds_, quantities_) {
  says: the owner can mint items to any address directly, with no signature and no sale state
  for:
  - action
- id: unpause
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/AngryApeArmyArmoryCollection.sol
  lines:
  - 187
  - 189
  has: function unpauseMint() external onlyAdminOrModerator
  says: a paused sale can be unpaused by the owner, a default admin or a moderator
  for:
  - evidence-3
  - what
- id: setactive
  source: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  file: contracts/sale/SaleState.sol
  lines:
  - 71
  - 76
  has: _sale.state = State.ACTIVE;
  says: unpausing sets the sale state back to active
  for:
  - evidence-3
  - what
- id: signer
  call: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  fn: signerAddress()(address)
  is: '0x4efb67498393531bd60dcc5b0c7056b59cfa3ec4'
  says: the signer address stored in the contract at the block
  for:
  - what
- id: signercode
  code: '0x4efb67498393531bd60dcc5b0c7056b59cfa3ec4'
  is: empty
  says: the signer account holds no code today
  for:
  - what
- id: signernonce
  nonce: '0x4efb67498393531bd60dcc5b0c7056b59cfa3ec4'
  is: 0
  says: the signer has never sent a transaction; it is a pure signing key, presumed live
  for:
  - notes
- id: owner
  call: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  fn: owner()(address)
  is: '0x6ab71c2025442b694c8585ace2fc06d877469d30'
  says: the contract's owner at the block, the key that can replace the signer
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x6ab71c2025442b694c8585ace2fc06d877469d30'
  min: 1
  says: the owner account has sent transactions, so the rotation path is not stuck with a dead key
  for:
  - what
- id: salestate
  call: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  fn: getSaleState()(uint8)
  is: '2'
  says: the sale is paused at the block
  for:
  - evidence-3
  - what
- id: noproxy
  storage: '0x2fb6e962283c3ffc048183913bcbf4626ac1a352'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no implementation slot is set: the code at the address is the whole contract, not upgradeable through a
    proxy'
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fb6e962, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Angry Ape Army armory collection (verified source): the armory mint recovers its signature with
    plain ECDSA against one stored signer key (an EOA that never sent a transaction), so if that account takes real
    code every mint reverts until the owner replaces the key with setSignerAddress; an EIP-7702 delegation keeps
    verifying. The signed path is dormant, not closed, at the block - the sale is paused (state 2) and the live
    owner (EOA, 185 txs) can reactivate it with unpauseMint/startMint, so the notice stands. PQ-17, INFORMATIONAL
    (the row was LOW): the migration-notice shape. Nothing is locked either way: the owner-side giveaway mints with
    no signature and no sale-state check, and the card''s action names both the rotation and that fallback. project
    left unset: the team''s own docs were unverifiable when the author worked (credit-limited web read) and the
    chain does not name the operator; the last two traced selectors are not the mint selector, consistent with no
    signed use since the September 2022 mint. Refuter agreed with no objections (its own re-reads of the signer,
    sale state, owner, selector absence, giveaway and balances); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by checks: mint needs a sig recovering to the stored signer (Signature.sol:34-37), signer has no code/nonce 0, sale PAUSED(2) yet reopenable by live owner."
  claims: "96026a1afdc48d5e5eef4068a7710b46af56dd4e48147269622d7e22327b762b"
related: []
---

## What happens

Users mint items by burning their own Evo NFTs; the mint needs a signature from one stored signer. The sale is paused at the block; the owner can reopen it, so the path is dormant, not closed. If that signer's account takes real code, the mint reverts for every caller until the key is replaced.

## Evidence

- The [mint function](https://etherscan.io/address/0x2fb6e962283c3ffc048183913bcbf4626ac1a352#code) runs only while the Mint sale is active and only with a signature that recovers to the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x2fb6e962283c3ffc048183913bcbf4626ac1a352#code) replaces that signer; the contract's owner or a moderator can call it.
- The [sale state](https://etherscan.io/address/0x2fb6e962283c3ffc048183913bcbf4626ac1a352#code) reads paused at the block, and a paused sale can be made active again.

## Reviewer notes

### Mechanism

Mint (contracts/AngryApeArmyArmoryCollection.sol, lines 134-165) hashes the caller, a salt, the token ids and quantities and the Evo token ids, and passes the hash with the caller's signature to onlySignedTx (contracts/signature/Signature.sol, lines 28-41): the modifier reverts on a reused hash and otherwise recovers the signature and requires it to equal the stored _signer. At block 26,438,999 that signer is 0x4efb67498393531bd60dcc5b0c7056b59cfa3ec4, an account with no code and transaction count 0 (presumed live); the study's trace tables record 388 recoveries of that same address during the September 2022 mint. Under EIP-8151, once that account holds real code the recovery returns nothing; OpenZeppelin ECDSA 4.5's recover then reverts ("ECDSA: invalid signature") and every mint fails, while an EIP-7702 delegation would still recover. The only writer of _signer beside the constructor is setSignerAddress (lines 266-271), open to the owner, a DEFAULT_ADMIN_ROLE holder or a MODERATOR_ROLE holder; the owner at the block is 0x6ab71c2025442b694c8585ace2fc06d877469d30, an account with no code and 185 transactions. The mint also requires the sale state ACTIVE with saleType "Mint"; the state is PAUSED (2) at the block, and unpauseMint or startMint can set it active again, so the signed path is dormant, not closed. A finished sale could never be reopened (both setters revert then), but it has not finished. Users are never recovered themselves: only the signer's account matters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the verified source contains no isValidSignature; the only signature check is the recover-and-compare modifier, which takes raw (v, r, s) only.
- Ruled out: A closed path: the sale is paused (state 2), not finished; a finished sale could never be reopened (both sale setters revert), so this dormancy is reversible by the owner or a moderator.
- Ruled out: An exit beside the signed path: giveaway (lines 167-178) mints items to any address from the owner, with no signature and no sale-state requirement, so items are not unobtainable even with a failed signer.
- Ruled out: A fixed or upgrade-only key: the signer is storage set at construction and replaceable by the owner or a moderator, so this is a rotation notice, not a lock.
- Ruled out: Replay or trace evidence: the study's tables list no replay for this code family and no recovery in its two-week window; its last recorded recoveries are the September 2022 mints, so no real transaction is cited.
- Ruled out: Copies: the code family holds this one address only, and the dossier lists no proxy pointing at it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
