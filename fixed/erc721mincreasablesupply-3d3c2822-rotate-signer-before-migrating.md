---
id: erc721mincreasablesupply-3d3c2822-rotate-signer-before-migrating
format: 2
title: NFT mint cosigner must rotate or answer ERC-1271 before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the cosigner moves to real code without ERC-1271; the owner can replace the cosigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  name: ERC721MIncreasableSupply
  code: verified
  code_url: https://etherscan.io/address/0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80#code
  copies: 3
  family: 0f1ee6ce25a383279a570bd28142a15c
  upgradeable: 'no'
  admin: '0x52acc796b430fe6632dcb6b3cf6148db62ed7c36'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the cosigner with setCosigner, or give its new code ERC-1271, before the cosigner account moves
  to real code.
evidence_level: source
checks:
- id: mint-cosign
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  lines:
  - 421
  - 422
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: a mint with a cosigner set must carry a valid cosign signature
  for:
  - what
- id: cosign-check
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  lines:
  - 585
  - 591
  has: SignatureChecker.isValidSignatureNow(
  says: the cosign is checked against _cosigner with SignatureChecker
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: ECDSA.tryRecover(hash, signature);
  says: ECDSA recovery is tried first and accepted when it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback-1271
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector, hash, signature
  says: only when ECDSA fails, the signer is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-version
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.8.0
  says: the library is OpenZeppelin 4.8.0, which tries ECDSA before ERC-1271
  for:
  - evidence-1
- id: setter
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  lines:
  - 124
  - 127
  has: function setCosigner(address cosigner) external onlyOwner
  says: the owner can replace the cosigner
  for:
  - action
  - evidence-2
  - justification
- id: cosigner
  call: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  fn: getCosigner()(address)
  is: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  says: a cosigner is set
  for:
  - what
- id: cosigner-eoa
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the cosigner has no code yet
  for:
  - notes
- id: owner
  call: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  fn: owner()(address)
  is: '0x52acc796b430fe6632dcb6b3cf6148db62ed7c36'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  nonce: '0x52acc796b430fe6632dcb6b3cf6148db62ed7c36'
  min: 18
  says: the owner account has sent transactions and is live
  for:
  - justification
- id: mintable
  call: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  fn: getMintable()(bool)
  is: false
  says: minting is switched off
  for:
  - what
- id: stages
  call: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  fn: getNumberStages()(uint256)
  is: 0
  says: no mint stage is set
  for:
  - what
- id: supply
  call: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: gate
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  line: 87
  has: if (!_mintable) revert NotMintable();
  says: mints revert while minting is off
  for:
  - what
- id: set-mintable
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  lines:
  - 182
  - 237
  has: function setMintable(bool mintable) external onlyOwner
  says: the owner can set stages and switch minting on
  for:
  - what
- id: withdraw
  source: '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  file: contracts/ERC721M.sol
  lines:
  - 486
  - 488
  has: 'msg.sender.call{value: value}'
  says: withdraw, owner only, sends the whole ETH balance to the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d3c2822, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ERC721M cosigner on public mints (ECDSA then ERC-1271); dormant, live owner
    can reopen and setCosigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT mint cosigner must rotate or answer ERC-1271 before moving to real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card co"
  claims: "ea321607ddf5a18b18237dd43ea13d99b91de6033826ab2f3493f740a9510c49"
related: []
---

## What happens

Public mints of this NFT need a signature from a stored cosigner, checked with ECDSA first and ERC-1271 only after. If the cosigner moves to real code that lacks ERC-1271, mints fail; an EIP-7702 delegation keeps working. Minting is off, with no stages and no tokens; the owner can reopen it.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80#code) checks the cosigner's signature with SignatureChecker, which tries ECDSA before ERC-1271.
- [setCosigner](https://etherscan.io/address/0x3d3c28227ddb59c3218adb59d0ffab09ab3bdf80#code) lets the owner replace the cosigner.

## Reviewer notes

### Mechanism

mint and crossmint call _mintInternal (ERC721M.sol 411-467), guarded by canMint (_mintable, line 87) and hasSupply. When _cosigner is set (it is, at the block) it calls assertValidCosign (585-591), which uses OpenZeppelin 4.8.0 SignatureChecker.isValidSignatureNow: ECDSA.tryRecover first (line 30); if that fails or does not match, a staticcall to the cosigner's isValidSignature with the full signature (35-40). Under EIP-8151 a cosigner whose account has real code recovers nothing, so the mint passes only if that code answers ERC-1271. setCosigner (124-127, onlyOwner) replaces the key, or setting it to zero turns cosigning off (line 421). Owner is a code-less account with 18 transactions. At the block: getMintable false, no stages (getActiveStageFromTimestamp would revert), totalSupply 0, max supply 123, crossmint address unset; the owner can reopen with setMintable and setStages, so the path is dormant, not closed. The contract holds 0 ETH; withdraw sends the whole balance to the owner only (486-488).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: tryRecover calls ecrecover as a plain call with all remaining gas (ECDSA.sol line 152); the dossier lists no replays.
- Ruled out: not-affected through ERC-1271: SignatureChecker 4.8.0 tries ECDSA first and asks ERC-1271 only as a fallback, so a cosigner whose new real code lacks isValidSignature loses the path; the fallback is why this is a notice and not a break.
- Ruled out: cosigner already a contract: the cosigner has no code and nonce 0 at the block.
- Ruled out: unset key: getCosigner returns a non-zero address.
- Ruled out: copies: the row counts 3 addresses with this code; this card covers this address only.
- Ruled out: a direct path: ownerMint (ERC721M.sol 475-481) mints without a signature but only for the owner; public buyers have no unsigned mint while a cosigner is set. Setting the cosigner to zero turns cosigning off (line 421).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
