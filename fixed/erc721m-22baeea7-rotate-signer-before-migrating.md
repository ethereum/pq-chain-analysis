---
id: erc721m-22baeea7-rotate-signer-before-migrating
format: 2
title: NFT sale's cosigner must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the cosigner's account takes real code, and the owner can replace the cosigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  name: ERC721M
  code: verified
  code_url: https://etherscan.io/address/0x22baeea76b66232a8b978f83700c3e3d8831d781#code
  copies: 13
  family: 70690eab81f7a2a6f8b37d5c52a0239f
  upgradeable: 'no'
  admin: '0x00a8a6d1a89bd12538b9dd329ca57518bb2eb555'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the cosigner with setCosigner before its account takes real code, unless that code answers ERC-1271.
evidence_level: source
checks:
- id: gate
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: contracts/ERC721M.sol
  lines:
  - 422
  - 423
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: every mint checks the cosign when a cosigner is set
  for:
  - what
- id: cosign
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: contracts/ERC721M.sol
  lines:
  - 586
  - 592
  has: SignatureChecker.isValidSignatureNow(
  says: assertValidCosign checks the signature against the stored _cosigner with SignatureChecker and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: sigchk-version
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.8.0)
  says: the signature checker is OpenZeppelin 4.8.0
  for:
  - evidence-1
- id: sigchk-ecdsa
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 32
  has: ECDSA.tryRecover(hash, signature)
  says: ECDSA recovery is tried first and accepted if it returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: sigchk-1271
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector
  says: otherwise the signer is asked through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: setter
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: contracts/ERC721M.sol
  lines:
  - 124
  - 127
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can replace the cosigner
  for:
  - action
  - evidence-2
  - justification
- id: update
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: contracts/ERC721M.sol
  lines:
  - 327
  - 335
  has: ) external onlyOwner {
  says: updateStage, owner only, changes a stage's times
  for:
  - what
- id: withdraw
  source: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  file: contracts/ERC721M.sol
  lines:
  - 487
  - 489
  has: '(bool success, ) = msg.sender.call{value: value}("");'
  says: the sale's ETH goes to the owner
  for:
  - whose
- id: cosigner
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  fn: getCosigner()(address)
  is: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  says: a cosigner is set
  for:
  - evidence-2
  - what
- id: cosigner-code
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the cosigner has no code at the block
  for:
  - evidence-2
  - what
- id: cosigner-nonce
  nonce: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: 0
  says: the cosigner has a nonce of 0
  for:
  - evidence-2
- id: owner
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  fn: owner()(address)
  is: '0x00a8a6d1a89bd12538b9dd329ca57518bb2eb555'
  says: the owner who can call setCosigner and updateStage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x00a8a6d1a89bd12538b9dd329ca57518bb2eb555'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: owner-nonce
  nonce: '0x00a8a6d1a89bd12538b9dd329ca57518bb2eb555'
  is: 34
  says: the owner has a nonce of 34
  for:
  - justification
- id: mintable
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  fn: getMintable()(bool)
  is: true
  says: minting is switched on
  for:
  - what
- id: stages
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  fn: getNumberStages()(uint256)
  is: 3
  says: the sale has three stages
  for:
  - what
- id: stage2
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  data: '0xa3759f600000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000027147114878000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006419feb0000000000000000000000000000000000000000000000000000000006420963000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the last stage (index 2) runs from 1679425200 to 1679857200 (2023-03-26)
  for:
  - what
- id: nostage
  call: '0x22baeea76b66232a8b978f83700c3e3d8831d781'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1794969479
  reverts_with: '0xe82a5329'
  says: at the block's timestamp no stage is active (InvalidStage)
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22baeea76b66232a8b978f83700c3e3d8831d781'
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
- who: r-22baeea7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC721M cosigner: OZ 4.8 SignatureChecker ECDSA first, owner can setCosigner; PQ-17 INFORMATIONAL,
    dormant. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cosigner is checked by OZ 4.8 SignatureChecker, ECDSA first; the live owner can setCosigner and the sale is dormant. PQ-17 INFORMATIONAL."
  claims: "4ce00afe0c50e57de41c7de93ef62c5e747a3704892146ad68bd4bbd5001a105"
related: []
---

## What happens

This NFT sale mints only with a signature of its stored cosigner, checked with ECDSA first and then ERC-1271. If the cosigner's account takes real code that does not answer ERC-1271, mints stop; an EIP-7702 delegation keeps working. Its last stage ended in March 2023; the owner can open new ones.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x22baeea76b66232a8b978f83700c3e3d8831d781#code) checks the cosigner's signature with OpenZeppelin 4.8 SignatureChecker: ECDSA first, then ERC-1271.
- [setCosigner](https://etherscan.io/address/0x22baeea76b66232a8b978f83700c3e3d8831d781#code) lets the owner replace the cosigner; the cosigner is an account with no code.

## Reviewer notes

### Mechanism

mint and crossmint call _mintInternal (lines 376-418). When _cosigner is not zero (line 422), assertValidCosign (lines 580-593) calls OpenZeppelin 4.8.0 SignatureChecker.isValidSignatureNow(_cosigner, digest, signature): ECDSA.tryRecover first (line 30-32), and only if that fails a staticcall to isValidSignature on the cosigner (lines 35-40). Under EIP-8151 a cosigner with real code recovers nothing, so its signature counts only if its new code answers ERC-1271. setCosigner (lines 124-127, onlyOwner) replaces the cosigner, and setting it to zero turns cosigning off. At block 26,438,999: cosigner 0x194e...bff9 has no code and a nonce of 0 (presumed live, a key of the 'cosigner server' per line 35); owner 0x00a8...b555 has no code and a nonce of 34; mintable is true; 3 stages, the last ending 1679857200 (2023-03-26), so getActiveStageFromTimestamp at the block's time reverts InvalidStage and mint is dormant; updateStage and setStages (onlyOwner) can open new stages. The contract holds 0 ETH; withdraw sends the balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: a direct path for buyers: ownerMint (lines 476-482) mints without checks but only for the owner; buyers mint only through mint or crossmint (crossmint address is zero).
- Ruled out: a code-first check: SignatureChecker 4.8.0 tries ECDSA before ERC-1271 (lines 30-40), so this is not the code-first (OpenZeppelin 5.1+) case; a cosigner with ERC-1271 code is still asked, which the action names.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover as a Solidity builtin (ECDSA.sol line 152), forwarding the gas available.
- Ruled out: a signature rechecked later: the cosign is checked in the same call that mints.
- Ruled out: the cosigner already having code or being unset: getCosigner is 0x194e...bff9 with no code at the block.
- Ruled out: project: the source names MagicEden launchpad features (line 16) as the code's origin, not who runs this collection; left empty.
- Ruled out: the 12 other addresses with this code were not examined; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
