---
id: discordboundtokens-948918e6-rotate-signer-before-migrating
format: 2
title: Discordbound mint stops if its authorizer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer's account takes real code; the owner can set a new authorizer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  name: DiscordboundTokens
  code: verified
  code_url: https://etherscan.io/address/0x948918e6b1073a4450859c2dd2e224497f0be8e0#code
  copies: 7
  family: b5f4d44a14d1b69176243d815c6bbbe0
  upgradeable: 'no'
  admin: '0x07bbf10ad655dd0c24169b4e816a40b226a8262c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new authorizer with setAuthorizerAddress before the current authorizer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/Mixins/ERC1155AuthorizerV1.sol
  line: 42
  has: ECDSA.recover(message, signature_) == authorizerAddress
  says: the signature is recovered with ECDSA and must equal the stored authorizer
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/Mixins/ERC1155AuthorizerV1.sol
  line: 38
  has: keccak256(abi.encodePacked(sender, nonce_, tokenId_))
  says: the signed message is the minting wallet, a nonce and the token id
  for:
  - evidence-1
  - what
- id: mint
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/ERC1155V1/DiscordBoundTokens.sol
  lines:
  - 62
  - 67
  has: requireRecovery(msg.sender, nonce_, id_, signature_);
  says: qualifiedMint checks the authorizer's signature before minting to the caller
  for:
  - what
- id: setter
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/Mixins/ERC1155AuthorizerV1.sol
  lines:
  - 57
  - 59
  has: function setAuthorizerAddress(address address_) external onlyOwner {
  says: the owner can replace the authorizer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  fn: owner()(address)
  is: '0x07bbf10ad655dd0c24169b4e816a40b226a8262c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x07bbf10ad655dd0c24169b4e816a40b226a8262c'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x07bbf10ad655dd0c24169b4e816a40b226a8262c'
  is: 30
  says: the owner has sent 30 transactions
  for:
  - justification
- id: auth
  call: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  fn: authorizer()(address)
  is: '0x7f8c1a5a5267b69dd60cfd96e38e8748952a6637'
  says: the authorizer key at the block
  for:
  - action
- id: authcode
  code: '0x7f8c1a5a5267b69dd60cfd96e38e8748952a6637'
  is: empty
  says: the authorizer is an account with no code
  for:
  - action
- id: sale
  call: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  fn: saleIsActive()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: activate
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/Mixins/ActivatableV1.sol
  lines:
  - 32
  - 34
  has: function setSaleIsActive(bool saleIsActive_) external onlyOwner {
  says: the owner can switch minting on again
  for:
  - what
- id: ownermint
  source: '0x948918e6b1073a4450859c2dd2e224497f0be8e0'
  file: contracts/ERC1155V1/DiscordBoundTokens.sol
  lines:
  - 73
  - 79
  has: function ownerMint(
  says: the owner can mint to any address without a signature
  for:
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
- who: r-948918e6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: DiscordboundTokens qualifiedMint checks one stored authorizer key with plain
    ECDSA (no ERC-1271); the owner can replace it with setAuthorizerAddress. Minting is off at the block; the owner
    can switch it on. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: qualifiedMint requires ECDSA.recover == authorizerAddress (ERC1155AuthorizerV1.sol:42), owner-only setAuthorizerAddress replaces it; saleIsActive false, owner live EOA"
  claims: "708324aed86961b847829cee33704dfc05d9c8cd3bee6b7ca909b9505ad9fd52"
related: []
---

## What happens

This soulbound token mints to a wallet only with the authorizer key's ECDSA signature over the wallet, a nonce and the token id. Minting is off at the block; the owner can switch it on again. If the authorizer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [requireRecovery](https://etherscan.io/address/0x948918e6b1073a4450859c2dd2e224497f0be8e0#code) recovers the signature with ECDSA and requires it to equal the stored authorizer.
- The [owner](https://etherscan.io/address/0x07bbf10ad655dd0c24169b4e816a40b226a8262c) can replace the authorizer with setAuthorizerAddress and can mint directly with ownerMint.

## Reviewer notes

### Mechanism

qualifiedMint (DiscordBoundTokens.sol, lines 48-68) runs only while saleIsActive is true, checks the nonce and the one-per-wallet limit, then calls requireRecovery (ERC1155AuthorizerV1.sol, lines 32-45), which hashes msg.sender, the nonce and the token id, wraps it as an eth_sign message and requires OpenZeppelin ECDSA.recover to return the stored authorizerAddress. setAuthorizerAddress (lines 57-59, onlyOwner) replaces that key. setSaleIsActive (ActivatableV1.sol, lines 32-34, onlyOwner) switches minting on and off; it is off at the block. ownerMint (lines 73-79, onlyOwner) mints to any address without a signature. The owner at the block is an account with no code and 30 sent transactions. The authorizer is an account with no code that has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for an authorizer with real code: requireRecovery calls only ECDSA.recover (ERC1155AuthorizerV1.sol, lines 41-44).
- Ruled out: a path closed for good: saleIsActive is false at the block, but the owner, an account with no code and 30 sent transactions, can call setSaleIsActive.
- Ruled out: a direct path: ownerMint lets the owner mint to any address without a signature; users have no unsigned mint.
- Ruled out: a gas amount fixed in the code: the recovery is OpenZeppelin's ecrecover call, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
