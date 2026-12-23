---
id: erc721moperatorfilterer-78baa1a1-rotate-signer-before-migrating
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
  address: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  name: ERC721MOperatorFilterer
  code: verified
  code_url: https://etherscan.io/address/0x78baa1a11b10293362aba2e1419f10e44c5bb119#code
  copies: 4
  family: 0e23c079b29d1a6cac337675c86bd5b4
  upgradeable: 'no'
  admin: '0x6bdbc52e231221f52fa61a39d5bb5ccf81109804'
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
- id: name
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: contracts/ERC721MOperatorFilterer.sol
  line: 8
  has: contract ERC721MOperatorFilterer is ERC721M, DefaultOperatorFilterer {
  says: the verified contract is ERC721MOperatorFilterer
  for:
  - name
- id: gate
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: contracts/ERC721M.sol
  lines:
  - 422
  - 423
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: every mint checks the cosign when a cosigner is set
  for:
  - what
- id: canmint
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: contracts/ERC721M.sol
  lines:
  - 86
  - 88
  has: if (!_mintable) revert NotMintable();
  says: minting reverts while _mintable is false
  for:
  - what
- id: cosign
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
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
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.7.1)
  says: the signature checker is OpenZeppelin 4.7.1
  for:
  - evidence-1
- id: sigchk-ecdsa
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: ECDSA.tryRecover(hash, signature)
  says: ECDSA recovery is tried first and accepted if it returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: sigchk-1271
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - what
- id: setter
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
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
- id: setmintable
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: contracts/ERC721M.sol
  lines:
  - 234
  - 236
  has: function setMintable(bool mintable) external onlyOwner {
  says: the owner can switch minting on again
  for:
  - what
- id: withdraw
  source: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  file: contracts/ERC721M.sol
  lines:
  - 487
  - 489
  has: '(bool success, ) = msg.sender.call{value: value}("");'
  says: withdraw, owner only, sends the sale's ETH to the owner
  for:
  - whose
- id: cosigner
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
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
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  fn: owner()(address)
  is: '0x6bdbc52e231221f52fa61a39d5bb5ccf81109804'
  says: the owner who can call setCosigner, setMintable and setStages
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x6bdbc52e231221f52fa61a39d5bb5ccf81109804'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: owner-nonce
  nonce: '0x6bdbc52e231221f52fa61a39d5bb5ccf81109804'
  is: 24
  says: the owner has sent 24 transactions
  for:
  - justification
- id: mintable
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  fn: getMintable()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: stage1
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  fn: getNumberStages()(uint256)
  is: 2
  says: the sale has two stages
  for:
  - what
- id: stage-last
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
  data: '0xa3759f600000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000d529ae9e86000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000649607d0000000000000000000000000000000000000000000000000000000006497595000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the last stage (index 1) runs from 1687554000 to 1687640400 (2023-06-24)
  for:
  - what
- id: nostage
  call: '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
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
  - '0x78baa1a11b10293362aba2e1419f10e44c5bb119'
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
- who: r-78baa1a1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kyokai ERC721M: cosigner checked with OZ SignatureChecker 4.7.1, ECDSA first then ERC-1271, so
    EIP-8151 changes the result for a cosigner with code but no isValidSignature: a card, not PQ-13. Dormant; the
    owner can reopen and setCosigner. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kyokai ERC721M: cosigner checked with OZ 4.7.1 SignatureChecker (ECDSA first); dormant, the owner can reopen and setCosigner. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "fcefdb5e60e680b1dbcbbdf31e8895eb60cfcb9a0799b78f86dee34352226e56"
related: []
---

## What happens

This NFT sale mints only with its stored cosigner's signature, checked with ECDSA, then ERC-1271. If the cosigner's account takes real code without ERC-1271, mints stop; an EIP-7702 delegation keeps working. Minting is dormant: switched off, last stage ended June 2023; the owner can reopen it.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x78baa1a11b10293362aba2e1419f10e44c5bb119#code) checks the cosigner's signature with OpenZeppelin 4.7.1 SignatureChecker: ECDSA first, then ERC-1271.
- [setCosigner](https://etherscan.io/address/0x78baa1a11b10293362aba2e1419f10e44c5bb119#code) lets the owner replace the cosigner; the cosigner is an account with no code.

## Reviewer notes

### Mechanism

mint (lines 376-384) and crossmint (lines 394-407) call _mintInternal, guarded by canMint (line 87: reverts unless _mintable). When _cosigner is not zero (line 422), assertValidCosign (lines 580-593) calls OpenZeppelin 4.7.1 SignatureChecker.isValidSignatureNow(_cosigner, digest, signature): ECDSA.tryRecover first (lines 30-33), else a staticcall to isValidSignature on the cosigner with the full signature (lines 35-40). Under EIP-8151 a cosigner with real code recovers nothing, so its signature counts only if its new code answers ERC-1271. setCosigner (lines 124-127, onlyOwner) replaces the cosigner; zero turns cosigning off. At block 26,438,999: cosigner 0x194e...bff9 has no code and nonce 0 (presumed live); owner 0x6bdb...9804 has no code and nonce 24; getMintable is false; 2 stages, the last ending 1687640400 (2023-06-24), and getActiveStageFromTimestamp at the block's time reverts InvalidStage. The owner can reopen with setMintable (lines 234-236) and setStages/updateStage. The contract holds 0 ETH; withdraw sends the balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a direct path for buyers: ownerMint (lines 476-482) mints without checks but only for the owner; crossmint needs a crossmint address, which is zero at the block.
- Ruled out: a code-first check: SignatureChecker 4.7.1 tries ECDSA before ERC-1271 (lines 30-40), so this is not the OpenZeppelin 5.1+ code-first case; a cosigner with ERC-1271 code is still asked with the full signature, which the action names.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover as a Solidity builtin (ECDSA.sol line 157), forwarding the gas available.
- Ruled out: a signature rechecked later: the cosign is checked in the same call that mints.
- Ruled out: the subclass changing the mint path: ERC721MOperatorFilterer overrides only transfer functions (lines 29-50).
- Ruled out: project: the source does not name the team running this collection (name() is Kyokai); left empty. The 3 other addresses with this code were not examined; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
