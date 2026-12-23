---
id: fz1x0-38d2e875-own-signature-only-exit
format: 2
title: FlowZed holders whose accounts take real code can no longer approve a print
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the holder's ECDSA signature is its only
  way to approve a print.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  name: FZ1x0
  code: verified
  code_url: https://etherscan.io/address/0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7#code
  copies: 1
  admin: '0x96a9f9fb2dc9dbb7bc2f729ce9bc0ae1816a829f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve any print before their account takes real code, or to move the token to an account
  without real code first.
evidence_level: source
checks:
- id: recover
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  lines:
  - 168
  - 169
  has: require(signer == ownerOf(tokenId), "Invalid signature");
  says: the signature must recover to the token's current holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: printer
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  lines:
  - 95
  - 103
  has: msg.sender == _printer,
  says: print can be called only by the admin, the owner or the printer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  lines:
  - 170
  - 173
  has: _colourOf[tokenId] = _colour;
  says: a valid call marks the token printed and stores its size and colour
  for:
  - what
- id: ecrecover
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and has no ERC-1271 branch
  for:
  - what
- id: name
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: name()(string)
  is: 'FlowZed 1.0: The Merkle Tree'
  says: the token's on-chain name
  for:
  - what
- id: supply
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: totalSupply()(uint256)
  is: '16'
  says: 16 tokens exist at the block
  for:
  - what
- id: printed1
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 1
  is: 'true'
  says: token 1 has been printed through the signed path
  for:
  - what
- id: pubsupply
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: publicSupply()(uint256)
  is: '1'
  says: only one token was minted publicly (token 1); the other 15 are promo ids above 5000
  for:
  - what
- id: printed-1
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 1
  is: 'true'
  says: token 1 exists and is already printed
  for:
  - what
- id: printed-5002
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5002
  is: 'true'
  says: token 5002 exists and is already printed
  for:
  - what
- id: printed-5003
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5003
  is: 'true'
  says: token 5003 exists and is already printed
  for:
  - what
- id: printed-5005
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5005
  is: 'true'
  says: token 5005 exists and is already printed
  for:
  - what
- id: printed-5006
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5006
  is: 'true'
  says: token 5006 exists and is already printed
  for:
  - what
- id: printed-5012
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5012
  is: 'true'
  says: token 5012 exists and is already printed
  for:
  - what
- id: printed-5013
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5013
  is: 'true'
  says: token 5013 exists and is already printed
  for:
  - what
- id: printed-5019
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5019
  is: 'true'
  says: token 5019 exists and is already printed
  for:
  - what
- id: printed-5021
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5021
  is: 'true'
  says: token 5021 exists and is already printed
  for:
  - what
- id: printed-5022
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5022
  is: 'true'
  says: token 5022 exists and is already printed
  for:
  - what
- id: printed-5025
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5025
  is: 'true'
  says: token 5025 exists and is already printed
  for:
  - what
- id: printed-5028
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5028
  is: 'true'
  says: token 5028 exists and is already printed
  for:
  - what
- id: printed-5030
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5030
  is: 'true'
  says: token 5030 exists and is already printed
  for:
  - what
- id: printed-5036
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5036
  is: 'true'
  says: token 5036 exists and is already printed
  for:
  - what
- id: printed-5039
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5039
  is: 'true'
  says: token 5039 exists and is already printed
  for:
  - what
- id: printed-5043
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _printed(uint256)(bool)
  args:
  - 5043
  is: 'true'
  says: token 5043 exists and is already printed
  for:
  - what
- id: not-printed-guard
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  line: 165
  has: require(!_printed[tokenId], "Token already printed");
  says: print refuses a token already printed
  for:
  - what
- id: edition-allowed-1
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _editionAllowed(uint256)(bool)
  args:
  - 1
  is: 'false'
  says: no new edition is allowed for token 1
  for:
  - notes
- id: enable-edition
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  lines:
  - 182
  - 187
  has: _editionAllowed[tokenId] = allowed;
  says: the admin or owner can allow a new edition
  for:
  - what
- id: reset-printed
  source: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  file: src/flowzed1x0.sol
  lines:
  - 195
  - 206
  has: _printed[tokenId] = false;
  says: the holder, by a direct call, starts a new edition that clears the printed flag
  for:
  - what
- id: admin
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _admin()(address)
  is: '0x3Cb0d132c7752E6ddbEB4a2a1Bb9B43DA1d90DF5'
  says: the admin is set
  for:
  - what
- id: admin-live
  nonce: '0x3cb0d132c7752e6ddbeb4a2a1bb9b43da1d90df5'
  min: 27
  says: the admin key has sent transactions
  for:
  - what
- id: max-current
  call: '0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7'
  fn: _maxCurrentSupply()(uint256)
  is: '60'
  says: the current phase allows minting up to 60, so new unprinted tokens can still be minted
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
- who: r-38d2e875, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: all 16 existing tokens are already printed, not only token 1; the card should say so;
    dormancy: the card must say the print path is dormant at the block (every token printed, no edition allowed),
    and that it reopens only if the live admin or owner allows a new edition or new tokens are minted (the card
    was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FlowZed 1x0 (FZ1x0) records a token''s print only with the holder''s own ECDSA signature, submitted
    by the printer, admin or owner, with no ERC-1271 path. Moved from rotate-signer to own-signature-only-exit (PQ-16,
    INFORMATIONAL, re-rated from LOW): the recovered address is compared with ownerOf, not a stored key; a holder
    can move the token to an account without code, so nothing is locked. Correction for the refuter''s objection:
    all 16 tokens are already printed, so the card now states that printing is dormant until the live admin allows
    a new edition or new tokens are minted (phase cap 60). The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: print needs the holder's own ECDSA signature (ownerOf), no ERC-1271; all 16 tokens printed so dormant, live admin can reopen. PQ-16 INFORMATIONAL fits."
  claims: "c0fa2ad3fa35d1afcc09cd1e59c05a1813746cc9a9442b44a2a577695fe21a7e"
related: []
---

## What happens

This NFT records a print when the printer, admin or owner submits the holder's ECDSA signature. A holder whose account takes real code can no longer approve one; EIP-7702 delegation still works. Dormant: all 16 tokens are printed until the admin allows a new edition or new tokens are minted.

## Evidence

- [print](https://etherscan.io/address/0x38d2e875ca963d87801c8fa5f6e3b4edd21cabe7#code) is open only to the printer, admin or owner, and requires the signature to recover to the token's holder.

## Reviewer notes

### Mechanism

print (flowzed1x0.sol, lines 157-174) is guarded by onlyPrinter (lines 95-103: _admin, owner() or _printer). It recovers the signer of a caller-supplied messageHash with OpenZeppelin ECDSA.recover (ECDSA.sol line 142, the ecrecover precompile, no ERC-1271 branch) and requires it to equal ownerOf(tokenId) (lines 168-169), then sets _printed, _sizeOf and _colourOf and emits Printed. The holder cannot call print itself, and no other function sets _printed to true; invalidateCurrentEdition (lines 195-214) only resets it. At the block the printer is 0x6133bda13da68ad4eaeb119d9cbc8e8e17c1297b, the admin 0x3cb0d132c7752e6ddbeb4a2a1bb9b43da1d90df5 and the owner 0x96a9f9fb2dc9dbb7bc2f729ce9bc0ae1816a829f, all without code; 16 tokens exist; tokens 1 and 5002 are printed. The recovered address is the holder named by tokenId, not a stored key, so the row's old root issue (rotating a stored signer) does not fit; a holder can still transfer the token to an account without real code and sign from there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key: the recovered address is compared with ownerOf(tokenId), not with _admin, _printer or owner() (line 169).
- Ruled out: an ERC-1271 path: OpenZeppelin ECDSA.recover calls ecrecover only (ECDSA.sol line 142); print has no code-size branch.
- Ruled out: a direct path: print is onlyPrinter (line 163), so a holder cannot record a print by calling it, and the admin or owner cannot print without the holder's signature.
- Ruled out: a fixed gas amount: the recovery goes through the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a proxy or copies: the dossier lists no copies and no proxy; the code is used at this address (16 tokens minted).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
