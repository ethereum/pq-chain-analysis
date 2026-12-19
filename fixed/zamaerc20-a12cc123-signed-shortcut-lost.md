---
id: zamaerc20-a12cc123-signed-shortcut-lost
format: 2
title: ZAMA holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  name: ZamaERC20
  project: zama
  code: verified
  code_url: https://etherscan.io/address/0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 999
  basis: held
activity: {}
impact: liveness
action: Tell ZAMA holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: symbol
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: symbol()(string)
  is: ZAMA
  says: the token's symbol is ZAMA
  for:
  - what
- id: supply
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: totalSupply()(uint256)
  is: '11391483307901034254742297334'
  says: 11,391,483,307.90 ZAMA are in supply
  for:
  - what
- id: hold-1
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf6e08926da465fb3c59c2ad5dad47f6dca252ab'
  is: '255664597316246300000000'
  says: 0xaf6e0892 holds 255,664.60 ZAMA
  for:
  - notes
- id: code-1
  code: '0xaf6e08926da465fb3c59c2ad5dad47f6dca252ab'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - notes
- id: hold-2
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31cc188c4c8db0bb5d30ff7c74e04c4d64d81e1b'
  is: '149661720647280000000000'
  says: 0x31cc188c holds 149,661.72 ZAMA
  for:
  - notes
- id: code-2
  code: '0x31cc188c4c8db0bb5d30ff7c74e04c4d64d81e1b'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - notes
- id: self-held
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  is: '7477102519186222316358'
  says: the token address itself holds 7,477.10 ZAMA
  for:
  - notes
- id: permit
  source: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  file: contracts/ZamaERC20.sol
  line: 14
  has: contract ZamaERC20 is
  says: 'the verified source names the team: contract ZamaERC20 is'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a12cc123, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (ZAMA, the ZamaERC20 family''s copy in use): OZ permit ECDSA only (no ERC-1271)
    beside approve and approveAndCall; pause gates only mint; 11.39B ZAMA outstanding. INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection; the reader unset whose because the header''s $999 is USDT stuck at the token
    address.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team zama rests on `team`: contracts/ZamaERC20.sol lines 14-14: contract ZamaERC20 is ERC20, ERC20Permit, ERC1363, ERC20Burnable, AccessControl, Pausable {"
  claims: "acd1c047822a5a70c599b6599aaf7cfa16d51f039195386ac64a29709192e8dd"
related: []
---

## What happens

ZAMA holders can grant an allowance by an ECDSA-signed permit or by calling approve (11.39B ZAMA in supply). A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

ZamaERC20 inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 148, no fixed gas amount) and reverts unless it equals owner (lines 59-62), then sets the allowance (line 64). approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature; ERC1363 approveAndCall is a second direct route. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the code. The pause in this contract (pauseMinting) gates only mint; transfers, approve and permit have no pause. Holders shown at the block: 0xaf6e0892 (255,664.60 ZAMA) and 0x31cc188c (149,661.72 ZAMA), both without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path: permit is the only function that recovers a signature; mint, pauseMinting and the recover functions are role-gated calls with no signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and approveAndCall.
- Ruled out: the held value as the exposure: the priced token the tool counts is 7,477.10 ZAMA held by the token address itself (recoverable by the admin role through recoverERC20); holders' money is the ZAMA supply.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the copy 0xb84c63bd1b734cc4c88aed843443a2604e20b829 was removed in this review as unused; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
