---
id: flashmillionaireregistry-a5725d97-rotate-signer-before-migrating
format: 2
title: FlashMillionaire NFT approval key must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the approval key moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5725d976cd13af882bc4e7f415b70f9eab079c4'
  name: FlashMillionaireRegistry
  code: verified
  code_url: https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code
  proxy_of: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf3cc510b21e7840319dcee52d411a7dc0136c6d1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new approval key with setApprovalAddress before moving the current key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  file: contracts/FlashMillionaireRegistry.sol
  line: 207
  has: recoverSigner(hash, signature) == approvalAddress,
  says: the recovered signer must equal the stored approval address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  file: contracts/FlashMillionaireRegistry.sol
  line: 250
  has: return ecrecover(_uriHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: issue
  source: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  file: contracts/FlashMillionaireRegistry.sol
  lines:
  - 151
  - 162
  has: _mint(msg.sender, millionaireId);
  says: issueToken mints the token after the signature check
  for:
  - what
- id: setter
  source: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  file: contracts/FlashMillionaireRegistry.sol
  lines:
  - 279
  - 281
  has: approvalAddress = newApprovalAddress;
  says: setApprovalAddress replaces the approval address, admin only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x1a008c38ce995af954b32c57a6482d672a2eb93a'
  file: contracts/FlashMillionaireRegistry.sol
  line: 339
  has: require(msg.sender == admin,
  says: onlyAdmin requires the caller to be the stored admin
  for:
  - evidence-2
  - what
- id: admin
  call: '0xa5725d976cd13af882bc4e7f415b70f9eab079c4'
  fn: admin()(address)
  is: '0x0f2459046323955ea7a72d9460271dee59ef5e54'
  says: the contract's admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  call: '0xa5725d976cd13af882bc4e7f415b70f9eab079c4'
  fn: approvalAddress()(address)
  is: '0x0f2459046323955ea7a72d9460271dee59ef5e54'
  says: the approval key at the block is the same address as the admin
  for:
  - action
  - what
- id: keycode
  code: '0x0f2459046323955ea7a72d9460271dee59ef5e54'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: keynonce
  nonce: '0x0f2459046323955ea7a72d9460271dee59ef5e54'
  is: 13
  says: the key's account has sent transactions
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
- who: r-a5725d97, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the approval key moves its account to code, and the admin
    can replace it with setApprovalAddress; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatureMatch (line 207) requires ecrecover to equal approvalAddress, which setApprovalAddress (line 279, onlyAdmin) replaces; admin and key read as the same live EOA at the block"
  claims: "abad5c1b40983b5fe0acd45439032391f7cde5b5d0fa1c41415a1e8a0f3ac56c"
related: []
---

## What happens

This NFT contract mints a token, or changes its link, only with an ECDSA signature from a stored approval key. If that key's account takes real code, new signatures stop counting; an EIP-7702 delegation keeps working. The admin, the same address as the key, can set a new approval key.

## Evidence

- [checkSignatureMatch](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) recovers the signer with ecrecover and requires it to equal the stored approval address.
- [setApprovalAddress](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) lets the admin replace the approval address.

## Reviewer notes

### Mechanism

issueToken (lines 151-163) and setTokenUri (166-182) call checkSignatureMatch (184-210), which hashes the token id, the caller and the URI, recovers the signer with ecrecover (recoverSigner, line 250) and requires it to equal approvalAddress (line 207). setApprovalAddress (line 279) replaces approvalAddress, guarded by onlyAdmin (line 339). At the block, read through the proxy, approvalAddress and admin are both 0x0f2459046323955ea7a72d9460271dee59ef5e54, an account with no code and nonce 13. Under EIP-8151, if that account takes real code, ecrecover returns nothing for it and the comparison fails; the admin can still call setApprovalAddress directly from that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: checkSignatureMatch has none (lines 184-210).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas (line 250).
- Ruled out: an unset or dead key: approvalAddress and admin are a live account with nonce 13 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
