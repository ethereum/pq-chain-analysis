---
id: holderoptimized-8077c429-rotate-signer-before-migrating
format: 2
title: Vault owner loses its signed handover once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; its withdrawals and rescue stay direct
  calls.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  name: HolderOptimized
  code: verified
  code_url: https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2035d330eec1ccfa06337bbaac43df084165b89b'
value:
  usd: 5414
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand the vault over with setNewOwner before moving the owner account to real code, if a handover is ever
  wanted.
evidence_level: source
checks:
- id: recover
  source: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  file: HolderOptimized.sol
  line: 370
  has: address signer = ECDSA.recover(digest, signature);
  says: setNewOwner recovers the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  file: HolderOptimized.sol
  line: 371
  has: 'require(signer == owner(), "OTP: invalid signature");'
  says: the signer must be the current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  file: HolderOptimized.sol
  line: 374
  has: _transferOwnership(newOwner);
  says: setNewOwner then transfers ownership
  for:
  - what
- id: wdeth
  source: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  file: HolderOptimized.sol
  lines:
  - 421
  - 425
  has: '(bool ok,) = payable(owner()).call{value: address(this).balance}("");'
  says: the owner withdraws all ETH by direct call after holdTime
  for:
  - justification
  - what
  - whose
- id: rescue
  source: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  file: HolderOptimized.sol
  lines:
  - 438
  - 442
  has: require(keccak256(abi.encodePacked(_password)) == rescuePasswordHash, "WRONG PASS");
  says: the owner rescues ETH at any time with the rescue password
  for:
  - justification
  - what
- id: owner
  call: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  fn: owner()(address)
  is: '0x2035d330eec1ccfa06337bbaac43df084165b89b'
  says: the owner at the block
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0x2035d330eec1ccfa06337bbaac43df084165b89b'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: hold
  call: '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  fn: holdTime()(uint256)
  is: 1806235175
  says: the lock ends at timestamp 1,806,235,175
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7'
  is: '3000000000000000000'
  says: the vault holds 3 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8077c429, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HolderOptimized vault: setNewOwner, the only handover, needs the owner''s ECDSA signature (no transferOwnership,
    no ERC-1271); withdraw and rescue pay owner() by full-gas call, so an owner with real code loses only the handover:
    liveness. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This time-lock vault holds 3 ETH for one owner and changes owner only by setNewOwner, which needs the owner's ECDSA signature and a password. Once the owner's account takes real code, the handover is lost; withdrawing after the lock or rescuing with the password still works by direct call.

## Evidence

- [setNewOwner](https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code) recovers the signature with ECDSA and requires it to be the current owner.

## Reviewer notes

### Mechanism

setNewOwner (HolderOptimized.sol 359-375) checks the one-time transfer password and the whitelist, recovers an EIP-712 signature with ECDSA (370) and requires the signer to be owner() (371), then transfers ownership (374). It is the only call to _transferOwnership after the constructor. withdrawETH/ERC20/NFT (after holdTime) and rescueETH/ERC20/NFT (rescue password) are onlyOwner direct calls that pay owner() with a full-gas call, so funds never lock. holdTime is 1,806,235,175 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: setNewOwner only recovers with ECDSA (370-371).
- Ruled out: a direct ownership transfer: no function other than setNewOwner calls _transferOwnership (313, 351, 374).
- Ruled out: funds locked: withdrawETH and rescueETH are direct calls paying owner() with all gas (421-442).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
