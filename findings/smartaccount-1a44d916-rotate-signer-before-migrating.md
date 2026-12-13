---
id: smartaccount-1a44d916-rotate-signer-before-migrating
format: 2
title: Mimic smart account refuses signers that move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trusted key's account takes real code; the owner can allow another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  name: SmartAccount
  project: mimic
  code: verified
  code_url: https://etherscan.io/address/0x1a44d91695872046eeeeb29e31218a28bfbd2334#code
  copies: 14
  family: 96fab1265bf0a0b20b4efe7f843fa57e
  upgradeable: 'no'
  admin: '0xf6564b2f07973a69e5b72cc5fa908e343dbffcd6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a replacement key with setAllowedSigners and remove the old one before any signer's account takes
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  file: contracts/smart-accounts/SmartAccount.sol
  line: 101
  has: (address signer, , ) = ECDSA.tryRecover(hash, signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  file: contracts/smart-accounts/SmartAccount.sol
  line: 102
  has: if (signer != address(0) && (signer == owner() || isSignerAllowed[signer])) return EIP1271_MAGIC_VALUE;
  says: only the owner or an allowed signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  file: contracts/smart-accounts/SmartAccount.sol
  lines:
  - 160
  - 165
  has: function setAllowedSigners(address[] memory accounts, bool[] memory allowances) external onlyOwner {
  says: the owner sets which keys are allowed signers
  for:
  - action
  - evidence-2
  - justification
- id: direct
  source: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  file: contracts/smart-accounts/SmartAccount.sol
  lines:
  - 119
  - 143
  has: onlyOwnerOrSettler
  says: transfer and call let the owner or the settler move funds directly
  for:
  - what
- id: owner
  call: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  fn: owner()(address)
  is: '0xf6564b2f07973a69e5b72cc5fa908e343dbffcd6'
  says: the owner that can change the allowed signers
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xf6564b2f07973a69e5b72cc5fa908e343dbffcd6'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - justification
- id: settler
  call: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  fn: settler()(address)
  is: '0x609d831c0068844e11ef85a273c7f356212fd6d1'
  says: the settler that can also act directly
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - what
- id: team
  source: '0x1a44d91695872046eeeeb29e31218a28bfbd2334'
  file: contracts/smart-accounts/SmartAccount.sol
  line: 40
  has: // Mimic settler reference
  says: the verified source names Mimic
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
- who: r-1a44d916, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mimic SmartAccount: isValidSignature answers only when ECDSA recovers the owner or an allowed signer;
    the codeless owner can swap keys with setAllowedSigners first. Owner and settler can still move funds directly,
    so nothing locks; PQ-17 kept since allowed signers have no direct path. INFORMATIONAL. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (SmartAccount.sol:100-104) accepts only ECDSA recovery to owner() or isSignerAllowed; onlyOwner setAllowedSigners (160-168) rotates; owner is a codeless EOA, nonce 7"
  claims: "227dac31b0b80e68f2e875c67df7409ae645c7430450fc70d302a1723170f695"
related: []
---

## What happens

This Mimic account approves a signature for itself only if ECDSA recovers it to its owner or to a key the owner allowed. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner and the settler still move funds by direct call. It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1a44d91695872046eeeeb29e31218a28bfbd2334#code) recovers the signer with ECDSA and accepts only the owner or an allowed signer.
- [setAllowedSigners](https://etherscan.io/address/0x1a44d91695872046eeeeb29e31218a28bfbd2334#code) lets the owner, an account with no code, add or remove signers.

## Reviewer notes

### Mechanism

isValidSignature (lines 100-104) runs ECDSA.tryRecover over the hash and returns the ERC-1271 magic value only when the recovered address is owner() or isSignerAllowed[signer]; there is no code-size branch and no ERC-1271 call to the signer. Under EIP-8151 a signer whose account has real code recovers nothing, so its signatures stop validating for any protocol that asks this account through ERC-1271. setAllowedSigners (lines 160-168, onlyOwner) writes the allowed set; owner() is 0xf656...fcd6, an account with no code and nonce 7, so it can add a new key first. transfer and call (onlyOwnerOrSettler) let the owner or the settler 0x609d...d6d1 act directly without a signature, so funds are not locked. The allowed set is a mapping; which keys it holds at the block needs the SignerAllowedSet logs and is not read here; the owner itself is not in the mapping.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only recovers with ECDSA (lines 100-104).
- Ruled out: a proxy or upgrade path: the address is not a proxy and the code has no upgrade function.
- Ruled out: something breaking with nobody migrating: the recovery uses OpenZeppelin ECDSA through staticcall with all gas, and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
