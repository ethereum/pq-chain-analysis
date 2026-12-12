---
id: shapeninjas-04c38d65-rotate-signer-before-migrating
format: 2
title: Presale mint stops if the presale signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the presale signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  name: SHAPENINJAS
  code: verified
  code_url: https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code
  copies: 2
  family: 4ad3887b2de0efeb7713ebb4a507c572
  upgradeable: 'no'
  admin: '0x7bc4fa0afe2349ab117eecc5b933508c78290385'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before its account takes real code or the presale
  reopens.
evidence_level: source
checks:
- id: verify
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: SHAPENINJAS.sol
  lines:
  - 382
  - 384
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the pass is valid only if the recovered address equals presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: mintgate
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: SHAPENINJAS.sol
  line: 426
  has: verifySignerAddress(messageHash, signature)
  says: presaleMint requires the signer's pass
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setter
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: SHAPENINJAS.sol
  line: 371
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress replaces the presale signer
  for:
  - action
  - evidence-1
  - justification
- id: setterowner
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: SHAPENINJAS.sol
  lines:
  - 366
  - 368
  has: onlyOwner
  says: only the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  fn: owner()(address)
  is: '0x7bc4fa0afe2349ab117eecc5b933508c78290385'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x7bc4fa0afe2349ab117eecc5b933508c78290385'
  is: 15
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  slot: '0xe'
  is: '0x0000000000000000000000008b462020ef534ed9b23b71b6e8ac66830ebe8dec'
  says: the stored presale signer is set
  for:
  - what
- id: signercode
  code: '0x8b462020ef534ed9b23b71b6e8ac66830ebe8dec'
  is: empty
  says: the presale signer has no code at the block
  for:
  - notes
- id: presale
  call: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - what
- id: presaleset
  source: '0x04c38d6520617cc609e72baf7c26b2b3e8e141c5'
  file: SHAPENINJAS.sol
  line: 313
  has: function setPresaleState(bool _saleActiveState) external onlyOwner {
  says: the owner can switch the presale on again
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-04c38d65, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShapeNinjas NFT: presale mints need a pass that ECDSA recovers to one stored signer, with no
    ERC-1271 path; the owner (a live EOA) replaces it with setPresaleSignerAddress. Presale is off at the block
    but can be turned back on, so the card states it as dormant; the public mint needs no signature. A migration
    notice (PQ-17, INFORMATIONAL, was LOW). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules, and the signed path's state at the block is stated."
  claims: "1a5b69f34e9caad278bd17ba865939e3059281354ae628906c5735eb53e41ad1"
related: []
---

## What happens

SHAPE NINJAS lets allowlisted buyers mint in a presale only with a pass signed by one stored presale signer key. The presale is off at this block, and the owner can reopen it. If the signer's account takes real code, passes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code) accepts a pass only if ECDSA recovers the stored signer; the owner can replace it with setPresaleSignerAddress.

## Reviewer notes

### Mechanism

presaleMint (SHAPENINJAS.sol 390-437) requires isPresaleActive, then verifySignerAddress (377-385), which recovers the signature over the eth-signed hash of keccak(msg.sender, maximumAllowedMints) with OpenZeppelin ECDSA (ecrecover, ECDSA.sol 157) and compares it with presaleSignerAddress (storage slot 14, 0x8b46...8dec, an account with no code and nonce 0, presumed live). setPresaleSignerAddress (366-372, onlyOwner) replaces it; the owner 0x7bc4...0385 has sent 15 transactions. At the block the presale is off (setPresaleState, onlyOwner, can reopen it), the public sale is on and needs no signature, 134 of 1,500 tokens are minted, and the contract holds no ETH. The buyers who would rely on the signed path are allowlisted presale minters.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress has none (lines 377-385), only ECDSA recovery.
- Ruled out: path closed for good: the presale is off at the block, but the owner (a live account) can reopen it with setPresaleState, so it is dormant, not closed.
- Ruled out: a direct path for the signer: the signer's pass is the only gate of presaleMint; the public sale (mint) and the owner's gift are other acts, not the signer approving a buyer.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 2 copies, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
