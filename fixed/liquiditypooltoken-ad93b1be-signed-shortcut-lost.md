---
id: liquiditypooltoken-ad93b1be-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; such holders can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  name: LiquidityPoolToken
  project: tenderize
  code: verified
  code_url: https://etherscan.io/address/0x365bf54b92441d5d9834c8951e9b6b6b56751398#code
  proxy_of: '0x365bf54b92441d5d9834c8951e9b6b6b56751398'
  copies: 1
  upgradeable: 'no'
  admin: '0xf56f61f8181d118c010ca9c5f1e9e447e37b207e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving your account to real code, approve by direct call; do not rely on signed permits.'
evidence_level: source
checks:
- id: clone
  code: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone of the token implementation
  for:
  - notes
- id: psrc
  source: '0x365bf54b92441d5d9834c8951e9b6b6b56751398'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 63
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - what
- id: esrc
  source: '0x365bf54b92441d5d9834c8951e9b6b6b56751398'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: team
  source: '0x365bf54b92441d5d9834c8951e9b6b6b56751398'
  file: contracts/tenderswap/LiquidityPoolToken.sol
  line: 1
  has: Tenderize
  says: the verified source names Tenderize as its author
  for:
  - project
- id: pstub
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xb3241f99a686dd29e05ad3fe8f1aad81777456e8844f45c096bc31b1124e2a3a'
  - '0x3858c6bf8619ffcdf8125223970da3fff3d82bd6de7be533dc72b545f5fbd33b'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: an owner with real code that answers the ERC-1271 magic value is still refused
  for:
  - justification
  - what
- id: pok
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bb3241f99a686dd29e05ad3fe8f1aad81777456e8844f45c096bc31b1124e2a3a3858c6bf8619ffcdf8125223970da3fff3d82bd6de7be533dc72b545f5fbd33b'
  is: 0x
  says: a valid permit signed by a plain key is accepted at the block
  for:
  - what
- id: astub
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an account with real code can approve by direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  fn: totalSupply()(uint256)
  is: '47329739853972092440893'
  says: the token has a supply above zero at the block
  for:
  - what
- id: name
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  fn: name()(string)
  is: tGRT-GRT Swap Token
  says: the clone holds its own token name
  for:
  - notes
- id: owner
  call: '0xad93b1bef320fbbb9d1645dfafc7550fc254f272'
  fn: owner()(address)
  is: '0xf56f61f8181d118c010ca9c5f1e9e447e37b207e'
  says: the clone has its own owner, which mints
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ad93b1beb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tenderize tGRT-GRT LP token, EIP-1167 clone of 0x365bf54b: permit accepts only an ECDSA signer equal
    to the owner (an ERC-1271 owner is refused), approve stays open: PQ-19 INFORMATIONAL notice. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover signer to equal owner (draft-ERC20PermitUpgradeable.sol:62-63); a valid permit passes and a code owner's direct approve returns true at the block, so the path is live"
  claims: "7524d4c57992fc29885e5f6846ab2753d945a46cf3e4704edbc64e8c7cb11bf4"
related: []
---

## What happens

This pool share token accepts a permit only if ECDSA recovers the owner; it never asks the account itself. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. Direct approve still works, and permit accepts a valid signature today.

## Evidence

- [permit](https://etherscan.io/address/0x365bf54b92441d5d9834c8951e9b6b6b56751398#code) requires the ECDSA-recovered signer to equal the owner.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of LiquidityPoolToken (clone): an OpenZeppelin 4.x upgradeable ERC20 with permit, burn and an owner-only mint. permit (draft-ERC20PermitUpgradeable.sol, lines 58-65) hashes the EIP-712 permit, recovers the signer with ECDSA (ecrecover, ECDSAUpgradeable.sol line 170) and requires it to equal owner before approving. There is no ERC-1271 branch: a stub owner with real code that answers the ERC-1271 magic value is refused with 'invalid signature' (pstub). A valid permit by a plain key passes at the block (pok), and the token has a live supply (supply) and the name tGRT-GRT Swap Token (name). approve, increaseAllowance and transferFrom need no signature (astub).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: pstub, a signer with real code answering the magic value, is refused with invalid signature.
- Ruled out: a closed path: pok passes for a valid signature with nonce 0 and an unlimited deadline, and the supply is above zero; permit has no pause or other guard besides the deadline and nonce.
- Ruled out: an unused implementation: this address is the clone, with its own name, supply and owner (name, supply, owner); the implementation 0x365bf54b runs behind it and behind tMATIC 0xa4b13f5c and tAUDIO 0x531725c5, each its own row.
- Ruled out: a rated issue: permit forwards all gas to the recovery through the Solidity ecrecover call, so no fixed gas amount breaks under the change by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
