---
id: ufomotoken-a78c4d1b-signed-shortcut-lost
format: 2
title: uFomo token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  name: UFomoToken
  code: verified
  code_url: https://etherscan.io/address/0xa78c4d1be439358e26918c4550f86bc2ca6c0222#code
  copies: 8
  family: 09cbb428ad327dd206a6f0317942c74d
  upgradeable: 'no'
  admin: '0x42a282100d464fc435ae87044d9ed14333dbf2ed'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell uFomo holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with all remaining gas, no fixed gas amount
  for:
  - notes
- id: no-1271
  selector: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
- id: owner
  call: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: owner()(address)
  is: '0x42a282100d464fC435ae87044D9eD14333DBf2ed'
  says: the owner account at the block is 0x42a2...f2ed
  for:
  - notes
- id: owner-code
  code: '0x42a282100d464fc435ae87044d9ed14333dbf2ed'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: supply
  call: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: holder
  call: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42a282100d464fC435ae87044D9eD14333DBf2ed'
  is: '999999999999999999999999999'
  says: one account holds 999,999,999 of the 1,000,000,000 tokens
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  is: '0'
  says: the token contract holds none of its own tokens
  for:
  - evidence-3
- id: hook-locked
  call: '0xa78c4d1be439358e26918c4550f86bc2ca6c0222'
  fn: hookLocked()(bool)
  is: true
  says: the one-time hook wiring is already locked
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
- who: r-a78c4d1b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds $0 (0 ETH and 0 of its tokens), so with value.usd 0 whose has nothing
    to describe and should be empty; the 999,999,999 tokens the card cites are held by 0x42a282100d464fC435ae87044D9eD14333DBf2ed,
    which owner() shows is the contract''s owner (the deployer), not users'' funds, so the card should not show
    ''users'' funds (this address)''. (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: uFomo (ERC-20 token) inherits OpenZeppelin ERC20Permit: permit recovers the holder with ECDSA and
    sets the holder''s allowance, while approve sets the caller''s own allowance directly; under EIP-8151 permit
    stops for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19,
    INFORMATIONAL: nothing is locked. At the block 1,000,000,000 tokens exist, the owner EOA holds 999,999,999,
    the contract holds none of its tokens, the hook is set and locked and runs only on transfers, and neither ERC-1271
    selector is in the runtime code. The refuter objected only to value.whose: value.usd is 0 and the contract holds
    no funds, so I emptied whose in the draft and re-submitted to ACCEPTED; all other parts held.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uFomo's permit is OpenZeppelin ECDSA-only with direct approve beside it; no ERC-1271 branch and no other signed path; the hook is locked and not on permit."
  claims: "e1556bef6b2eafd0b218a0ac55d4de91e52906893643a3d717751b5f8abc51ef"
related: []
---

## What happens

The uFomo token sets an allowance when the holder calls approve or when permit recovers the holder with ECDSA. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation still works. At the block, 1,000,000,000 tokens exist; one account holds 999,999,999.

## Evidence

- [permit](https://etherscan.io/address/0xa78c4d1be439358e26918c4550f86bc2ca6c0222#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xa78c4d1be439358e26918c4550f86bc2ca6c0222#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xa78c4d1be439358e26918c4550f86bc2ca6c0222#readContract) has 1,000,000,000 tokens in supply, and one account holds 999,999,999 of them.

## Reviewer notes

### Mechanism

The token inherits OpenZeppelin ERC20Permit unchanged (UFomoToken.sol line 43) and does not override permit or approve. permit (ERC20Permit.sol lines 42-65) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 59), reverts unless the signer equals the owner argument (line 60), and sets that owner's allowance (line 64). ECDSA.recover calls ecrecover (ECDSA.sol line 190) and has no ERC-1271 branch. approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. At block 26,438,999 the token has 1,000,000,000 supply, the owner account 0x42a282100d464fc435ae87044d9ed14333dbf2ed (an account without code) holds 999,999,999, the contract holds none, and the hook is set and locked; the hook callback runs only on transfers (UFomoToken.sol lines 77-83).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 190), with no fixed gas amount.
- Ruled out: a second signed path or a different recovery: permit is the only ecrecover in the runtime code; UFomoToken.sol adds only setHook (line 68) and _update (line 77).
- Ruled out: implementation code unused on its own: not a proxy; the constructor minted the supply at this address and an account holds 999,999,999 tokens at the block.
- Ruled out: the hook: setHook is already locked (hookLocked true) and the hook callback runs only on transfers, not on permit or approve (UFomoToken.sol lines 77-83).
- Ruled out: the owner: an account without code holding 999,999,999 tokens; the owner functions setHook (locked), transferOwnership and renounceOwnership do not change permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
