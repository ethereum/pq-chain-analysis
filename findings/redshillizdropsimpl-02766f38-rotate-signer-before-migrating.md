---
id: redshillizdropsimpl-02766f38-rotate-signer-before-migrating
format: 2
title: PFP art drop mint stops if its designated signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the designated signer's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  name: RedShillizDropsImpl
  code: verified
  code_url: https://etherscan.io/address/0x02766f38633eee67cfdc56625f33bb18662631e0#code
  copies: 36
  family: 27a11ed6af816121f9b4d8acea6f3919
  upgradeable: 'no'
  admin: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before its account takes real code or a sale opens.
evidence_level: source
checks:
- id: name
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: name()(string)
  is: PFP art
  says: the collection's name at the block
  for:
  - what
- id: mint
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 215
  has: ) external payable whenNotPaused validateCall(mintInfo) {
  says: mintTokens runs the signed-pass checks of validateCall
  for:
  - evidence-1
  - what
- id: caller
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 69
  has: if (msg.sender != signedData.userAddress) {
  says: the caller must be the buyer named in the pass
  for:
  - what
- id: gate
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 75
  has: if (getSigner(signedData) != designatedSigner) {
  says: the recovered address must equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedshillizMinterWhitelist.sol
  line: 64
  has: return ECDSAUpgradeable.recover(digest, _signer.signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/Signature/ECDSAUpgradeable.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/Signature/ECDSAUpgradeable.sol
  lines:
  - 158
  - 159
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  for:
  - what
- id: revert
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/Signature/ECDSAUpgradeable.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  for:
  - what
- id: signer
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: designatedSigner()(address)
  is: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: setter
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  lines:
  - 241
  - 242
  has: designatedSigner = _designatedSigner;
  says: setDesignatedSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: owner()(address)
  is: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: 368
  says: the owner is an account that has sent 368 transactions
  for:
  - action
  - justification
  - what
- id: groupid
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: groupId()(uint8)
  is: '0'
  says: no sale condition has been created
  for:
  - what
- id: sale1
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: getSaleConditionDetails(uint8)((bool,uint16,uint16,uint32,uint32,uint256,address))
  args:
  - 1
  is:
  - false
  - 0
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: sale condition 1 is empty, its end time 0
  for:
  - what
- id: maxsupply
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: supplySettings()(uint32,uint32,uint32)
  is:
  - 0
  - 0
  - 0
  says: maxSupply is 0
  for:
  - what
- id: supply
  call: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted
  for:
  - what
- id: supplyguard
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 87
  has: totalSupply() + signedData.tokenAmount > supplySettings.maxSupply
  says: a mint above maxSupply reverts
  for:
  - what
- id: window
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 116
  has: if (block.timestamp > saleConditions[signedData.groupId].saleEndTime) {
  says: a mint after the sale condition's end time reverts
  for:
  - what
- id: create
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  lines:
  - 145
  - 147
  has: msg.sender == owner(),
  says: only the owner can create sale conditions
  for:
  - what
- id: setmax
  source: '0x02766f38633eee67cfdc56625f33bb18662631e0'
  file: contracts/utils/RedShillizDropsImpl.sol
  line: 131
  has: function setMaxSupply(uint32 _maxSupply, uint32 _ownerSupply) external onlyOwner() {
  says: the owner can set the max supply
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02766f38633eee67cfdc56625f33bb18662631e0'
  is: '0'
  says: the contract holds no ETH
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
- who: r-02766f38, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedShillizDropsImpl 0x02766f38 (name ''PFP art'', standalone, not a proxy; created in tx 0x2b3d...9139
    by the owner through 0x97c8...d2a2). mintTokens accepts an EIP-712 pass only if ECDSAUpgradeable.recover returns
    the stored designatedSigner 0x3f29...ac59 (no code, nonce 0). Under EIP-8151 a zero recovery reverts with ''ECDSA:
    invalid signature'', so every mint fails. setDesignatedSigner (onlyOwner) replaces the key; owner 0x8c1e...5cf5
    has no code and nonce 368. Dormant at block 26438999: groupId 0, sale condition 1 empty, maxSupply 0, totalSupply
    0, no ETH held; the owner can open a sale with createSaleConditions and setMaxSupply. No ERC-1271 path. Rated
    INFORMATIONAL, PQ-17 rotate-signer-before-migrating, confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only designated-signer minting, a dormant sale the live owner can open, and owner-controlled signer rotation; no duplicate is listed."
  claims: "9e2794f9f7d7efc730e6a0768c7e227edd78601750dc841cfcf23a7bb89b8413"
related: []
---

## What happens

This PFP art drop lets a buyer mint only with a pass signed by one stored signer key. No sale is set up and nothing is minted at this block; the owner can open a sale. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [mintTokens](https://etherscan.io/address/0x02766f38633eee67cfdc56625f33bb18662631e0#code) mints only if ECDSA recovers the stored signer; the owner can replace it with setDesignatedSigner.

## Reviewer notes

### Mechanism

mintTokens (RedShillizDropsImpl.sol 213-223) runs validateCall (68-120): the caller must be the userAddress in the pass, and getSigner (RedshillizMinterWhitelist.sol 34-65) recovers the EIP-712 pass with ECDSAUpgradeable.recover (ecrecover, ECDSAUpgradeable.sol 157), which reverts with 'ECDSA: invalid signature' when ecrecover returns zero (158-159, 26). The recovered address must equal designatedSigner, 0x3f29...ac59 at the block, an account with no code and nonce 0. Under EIP-8151 a signer with real code recovers to zero, so every mint reverts. setDesignatedSigner (241-243, onlyOwner) replaces the key; the owner 0x8c1e...5cf5 has no code and has sent 368 transactions. At the block groupId is 0 (no sale condition created), sale condition 1 is empty, maxSupply is 0 and totalSupply is 0, so any mint reverts today; the owner can open a sale with createSaleConditions (owner-only) and setMaxSupply (onlyOwner). The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner has none (RedshillizMinterWhitelist.sol 62-65), only ECDSA recovery.
- Ruled out: unused implementation: despite its name, this address is initialized with its own name 'PFP art', owner and designated signer, and is not a proxy; it is a standalone collection.
- Ruled out: path closed for good: no sale exists and maxSupply is 0 at the block, but the owner, an account that has sent transactions, can create a sale condition and set the supply, so the path is dormant, not closed.
- Ruled out: a direct path for the signer: the signer's pass is the only gate of mintTokens; the owner's airdrop mints free from the owner's supply and is another act.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 35 more addresses running this code, but the dossier lists no copies; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
