---
id: pirates-fbc512a7-rotate-signer-before-migrating
format: 2
title: Pirates mint signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mint keys from a signer whose account takes real code stop counting; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  name: Pirates
  code: verified
  code_url: https://etherscan.io/address/0xfbc512a7ffe389f7801bbce21a5d6b287849b9be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6e3303d4e75881cdbd75e10e0b6a66fb0467c4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace a signer key with setWhiteListSigner or setWaitListSigner before that signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  file: contracts/Pirates.sol
  line: 145
  has: ).recover(signature);
  says: the mint key is recovered with ECDSA and compared with the signer address passed in
  for:
  - evidence-1
  - justification
  - what
- id: usew
  source: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  file: contracts/Pirates.sol
  line: 45
  has: checkSignature(whiteListSigner, msg.sender, mintKey)
  says: the whitelist mint checks the key against the stored whitelist signer
  for:
  - evidence-1
  - what
- id: usewait
  source: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  file: contracts/Pirates.sol
  line: 58
  has: checkSignature(waitListSigner, msg.sender, mintKey)
  says: the waitlist mint checks the key against the stored waitlist signer
  for:
  - evidence-1
  - what
- id: setw
  source: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  file: contracts/Pirates.sol
  lines:
  - 96
  - 98
  has: function setWhiteListSigner(address _signer) external onlyOwner
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setwait
  source: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  file: contracts/Pirates.sol
  lines:
  - 100
  - 102
  has: function setWaitListSigner(address _signer) external onlyOwner
  says: the owner can replace the waitlist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  fn: owner()(address)
  is: '0xf6e3303d4e75881cdbd75e10e0b6a66fb0467c4c'
  says: the owner at the block is this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf6e3303d4e75881cdbd75e10e0b6a66fb0467c4c'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: wsigner
  call: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  fn: whiteListSigner()(address)
  is: '0x791ba539f6485bde9e52820e454c83399d45a34b'
  says: the stored whitelist signer
  for:
  - what
- id: waitsigner
  call: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  fn: waitListSigner()(address)
  is: '0x228466112692dc27d7c7c7c62c65f7097b5323cc'
  says: the stored waitlist signer
  for:
  - what
- id: wsignercode
  code: '0x791ba539f6485bde9e52820e454c83399d45a34b'
  is: empty
  says: the whitelist signer is an account without code
  for:
  - what
- id: waitsignercode
  code: '0x228466112692dc27d7c7c7c62c65f7097b5323cc'
  is: empty
  says: the waitlist signer is an account without code
  for:
  - what
- id: paused
  call: '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  fn: mintPause()(uint256)
  is: '1'
  says: minting is paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfbc512a7ffe389f7801bbce21a5d6b287849b9be'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fbc512a7, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pirates mint signers must rotate their keys before moving to real code. Pirates checks mint keys
    against two signer addresses stored in the contract, using ECDSA. A signer whose account takes real code stops
    counting; an EIP-7702 delegation keeps working. Minting is paused now; the owner can replace either key. Have
    the owner replace a signer key with setWhiteListSigner or setWaitListSigner before that signer''s account INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

Pirates checks mint keys against two signer addresses stored in the contract, using ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Minting is paused now; the owner can replace either key.

## Evidence

- [checkSignature](https://etherscan.io/address/0xfbc512a7ffe389f7801bbce21a5d6b287849b9be#code) compares the stored signer with the address recovered from the mint key.
- [setWhiteListSigner and setWaitListSigner](https://etherscan.io/address/0xfbc512a7ffe389f7801bbce21a5d6b287849b9be#code) let the owner replace each key.

## Reviewer notes

### Mechanism

whiteListMint (line 45) and waitListMint (line 58) pass the stored whiteListSigner or waitListSigner to checkSignature, which returns true only when it equals the address recovered by OpenZeppelin ECDSA from the caller's mint key (lines 138-146). There is no ERC-1271 path. setWhiteListSigner and setWaitListSigner (onlyOwner, lines 96-102) replace the stored keys. At the block both signers are accounts without code, the owner is an account without code, mintPause is 1 and mintPhase is 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: checkSignature has none (lines 138-146).
- Ruled out: a direct path that avoids the signature: publicMint (lines 64-69) needs no signature but only works in phase 3, and ownerMint (lines 72-75) is owner-only; both are alternatives, not a reason to drop the notice.
- Ruled out: a rated issue: the ECDSA recovery uses OpenZeppelin's library with no fixed gas amount, and the contract holds no ETH.
- Ruled out: the dossier's one call in 90 days (tx 0x0936a633...) goes to another contract (0xdb9b1e94...) with an EIP-7702 authorization and no call to this address in its listed fields; not cited.
- Ruled out: no copies of this code were found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
