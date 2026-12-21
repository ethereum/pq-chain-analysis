---
id: geefitoken-011890a0-signed-shortcut-lost
format: 2
title: GeefiToken holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Gasless approvals stop for a holder that moves its account to real code; approve from that account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  name: GeefiToken
  code: verified
  code_url: https://etherscan.io/address/0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb#code
  copies: 11
  family: 5dd7ea59624daf469a1128c52263c75e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, set allowances with approve; permit signatures from that account
  stop counting.
evidence_level: source
checks:
- id: ecdsa
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 51
  has: if (block.timestamp > deadline) {
  says: the only time guard on permit is the signature's own deadline
  for:
  - notes
- id: precompile
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  file: contracts/Token.sol
  line: 12
  has: contract GeefiToken is ERC20, ERC20Burnable, ERC20Permit {
  says: GeefiToken is a plain ERC-20 with burn and permit
  for:
  - what
- id: permit-sel
  selector: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no-1271
  bytecode: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  has: 1626ba7e
  absent: true
  says: the deployed code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-half
  bytecode: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  has: 0b135d3f
  absent: true
  says: nor through the halved ERC-1271 selector some compilers emit
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner role
  for:
  - notes
- id: no-pause
  selector: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: pause()
  absent: true
  says: the code has no pause
  for:
  - notes
- id: no-upgrade
  selector: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is not zero at the block, so there are holders who could permit
  for:
  - what
- id: approve-sel
  selector: '0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-011890a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GeefiToken, a plain ERC-20 (supply 1e27) with OpenZeppelin permit checked by ECDSA only and approve
    as the direct twin; no owner, pause or upgrade, so the path is live. PQ-19 migration notice, INFORMATIONAL (was
    LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner (ERC20Permit.sol 59-60), approve direct; no owner, pause or upgrade selector; supply 1e27, so live"
  claims: "19ccd6b776a6b814073bf4adb549d82c19bbc6820df7b02076c8d92ae56b18e7"
related: []
---

## What happens

GeefiToken is an ERC-20 whose permit sets an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer sign a permit; approve from the holder's own account still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x011890a0728d323f7fe2d0cbf6f4a0ed28db65eb#code) sets the same allowance for the calling account with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol 42-65) rejects an expired deadline (51), hashes the request with the owner's next nonce (55), recovers the signer with ECDSA.recover (59), which calls the ecrecover precompile (ECDSA.sol 148), requires signer == owner (60) and calls _approve (64). approve (ERC20.sol 120-122) gives the caller's allowance directly. GeefiToken (Token.sol 12-27) only inherits ERC20, ERC20Burnable and ERC20Permit and mints once in its constructor. The path has no contract-wide guard: no owner, pause, window or cap; its guards are the per-signature deadline, the per-owner nonce and non-zero owner and spender. The deployed code has no owner, pause or upgrade selector and its supply is not zero, so permit is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271 for holders with real code: permit never asks the owner's account (lines 59-60), and the deployed code holds neither the ERC-1271 selector nor its halved form.
- Ruled out: An upgrade: the deployed code has no upgradeTo.
- Ruled out: An owner or pause that could close or reopen permit: the source has no Ownable or Pausable, and the deployed code holds neither transferOwnership nor pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
