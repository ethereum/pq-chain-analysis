---
id: nexeraidsignermanager-29a75f22-rotate-signer-before-migrating
format: 2
title: NexeraID signer stops validating if its key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  name: NexeraIDSignerManager
  project: nexera-id
  code: verified
  code_url: https://etherscan.io/address/0x29a75f22ac9a7303abb86ce521bb44c4c69028a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5818dd2d71c33e6078a9defd78829290fd25dab2'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Install a new signer with setSigner from the owner Safe before the current signer key's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  file: contracts/signerManager/NexeraIDSignerManager.sol
  line: 70
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  file: contracts/signerManager/NexeraIDSignerManager.sol
  lines:
  - 71
  - 75
  has: if (recoveredSigner == signerAddress) {
  says: the signature is accepted only when the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  file: contracts/signerManager/NexeraIDSignerManager.sol
  lines:
  - 43
  - 45
  has: function setSigner(address newSigner) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  fn: signerAddress()(address)
  is: '0x03df23c4dea7b52daf9b7920ec6cfedffa691689'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x03df23c4dea7b52daf9b7920ec6cfedffa691689'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  fn: owner()(address)
  is: '0x5818dd2d71c33e6078a9defd78829290fd25dab2'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x5818dd2d71c33e6078a9defd78829290fd25dab2'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0x5818dd2d71c33e6078a9defd78829290fd25dab2'
  fn: getOwners()(address[])
  is:
  - '0xc5ceab5d372518c069481c9d13fa45a25c6cae04'
  - '0xc78c824fac51dd629b6923d5770a4a7f6f5d9d8e'
  - '0xac475cd19b9a439dc011f75e169780cf36af83c7'
  says: the Safe has three owners
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: onlyfns
  source: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  file: contracts/signerManager/NexeraIDSignerManager.sol
  lines:
  - 15
  - 77
  has: contract NexeraIDSignerManager is IERC1271, Ownable {
  says: the contract adds only setSigner and isValidSignature to Ownable; no function receives or sends funds
  for:
  - whose
- id: team
  source: '0x29a75f22ac9a7303abb86ce521bb44c4c69028a0'
  file: contracts/signerManager/NexeraIDSignerManager.sol
  line: 11
  has: updated by the contract owner (Nexera ID)
  says: the verified source names Nexera ID as the owner
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29a75f22, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: NexeraID signer manager isValidSignature accepts one stored signer; owner
    2-of-3 Safe can setSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NexeraID signer stops validating if its key's account takes real code: all 11 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "6c0163f589c74cefb24539a4496e511f03d38f929cbe728a12cf1876fe3a0f7f"
related: []
---

## What happens

This contract approves messages for Nexera ID when ECDSA recovers its one stored signer key, an account without code. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x29a75f22ac9a7303abb86ce521bb44c4c69028a0#code) recovers the signature with ECDSA and accepts it only if it matches the stored signer.
- setSigner replaces the signer and only the [owner](https://etherscan.io/address/0x5818dd2d71c33e6078a9defd78829290fd25dab2), a 2-of-3 Safe, can call it.

## Reviewer notes

### Mechanism

isValidSignature (lines 66-76) is the ERC-1271 answer for this contract as an identity: it calls OpenZeppelin ECDSA.recover on the hash and signature and returns the magic value only when the result equals signerAddress, else 0xffffffff. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 139-141), so under EIP-8151 a signature by a signer whose account has real code makes the call revert. The path has no pause, window or other guard: it is a view with one comparison. setSigner (lines 43-45, onlyOwner) replaces the key; the owner at the block is a Safe 1.3.0 with threshold 2 of 3 owners. At the block signerAddress is 0x03df23c4dea7b52daf9b7920ec6cfedffa691689, an account with no code and nonce 0, which only signs off chain. The contract holds no ETH and has no function that receives or sends funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only recovers with ECDSA (lines 66-76); it does not ask the signer itself.
- Ruled out: an unset or replaced key: signerAddress at the block is 0x03df...1689, the address the dossier's recoveries returned 86 times; setSigner refuses the zero address (lines 52-55).
- Ruled out: a dead owner: owner() is a Safe 1.3.0 with threshold 2 and three owners, so setSigner can still be called.
- Ruled out: a rated break with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replays.
- Ruled out: a fixed or upgrade-only key: the code is not a proxy and setSigner stores a new key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
