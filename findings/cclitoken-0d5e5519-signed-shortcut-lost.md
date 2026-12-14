---
id: cclitoken-0d5e5519-signed-shortcut-lost
format: 2
title: CCLI token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  name: CCLIToken
  code: verified
  code_url: https://etherscan.io/address/0x6d2c6d0ada465ef675c6b135d1b4839be672224f#code
  proxy_of: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  copies: 2
  family: 3d5dd60ec84759355ce94cf31eefd454
  upgradeable: 'yes'
  admin: '0x6f129cb5001c7337a144d58dbecb8cea181d17e0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any CCLI holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 4180
  - 4183
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 1129
  - 1131
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature, which recover turns into ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: zero-error
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 1153
  - 1154
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature()
  for:
  - notes
- id: approve
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 699
  - 703
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 5729
  - 5735
  has: whenNotPaused
  says: the pause guard sits on _update, which moves balances
  for:
  - notes
- id: approve-internal
  source: '0x6d2c6d0ada465ef675c6b135d1b4839be672224f'
  file: CCLIToken.sol
  lines:
  - 852
  - 864
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance without calling _update
  for:
  - notes
- id: not-paused
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: name
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: symbol()(string)
  is: CCLI
  says: the token's symbol is CCLI
  for:
  - what
- id: supply
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: totalSupply()(uint256)
  is: '200000000000000000000000000'
  says: 200,000,000 CCLI exist
  for:
  - what
  - whose
- id: owner
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: owner()(address)
  is: '0x6f129cb5001c7337a144d58dbecb8cea181d17e0'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-bal
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f129cb5001c7337a144d58dbecb8cea181d17e0'
  is: '200000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-delegation
  code: '0x6f129cb5001c7337a144d58dbecb8cea181d17e0'
  is: delegation
  target: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-permit-nonce
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: nonces(address)(uint256)
  args:
  - '0x6f129cb5001c7337a144d58dbecb8cea181d17e0'
  is: '0'
  says: no permit of the owner has ever gone through
  for:
  - what
- id: impl-slot
  storage: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006d2c6d0ada465ef675c6b135d1b4839be672224f'
  says: the proxy runs CCLIToken at 0x6d2c...224f
  for:
  - notes
- id: initialized
  storage: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized (version 1)
  for:
  - notes
- id: upgrader
  call: '0x0d5e5519a9486ce1c9db1583fbdaab8cff185e69'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x7f8c8082a6d64912c09fcf72e1ab8ad2cf4f0b10'
  is: 'true'
  says: 0x7f8c...0b10 holds keccak256("UPGRADER_ROLE")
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
- who: r-0d5e5519, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCLI token (UUPS proxy): permit is ECDSA only (ECDSAInvalidSignature on a zero recovery); approve
    stays open; not paused, and pausing blocks only transfers, so live. The owner (EIP-7702-delegated account) holds
    all 200,000,000 CCLI (whose = operator) and never used permit; no later CCLI deployment found. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live ECDSA-only permit beside direct approve (PQ-19); pinned checks establish proxy use, owner supply, delegation and nonce, with no duplicate."
  claims: "b718f96016f036227b9031494c64e3551ecf950f580160882a7238a1052b19c0"
related: []
---

## What happens

CCLI token holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The owner holds the whole supply in an account with an EIP-7702 delegation; it never used permit.

## Evidence

- [permit](https://etherscan.io/address/0x6d2c6d0ada465ef675c6b135d1b4839be672224f#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a UUPS proxy running CCLIToken. permit (ERC20PermitUpgradeable, lines 4163-4186) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with OpenZeppelin 5.1.0 ECDSA.recover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then reports InvalidSignature (line 1131) and recover reverts with ECDSAInvalidSignature() (line 1154), so that owner's permits fail. approve (lines 699-703) sets the same allowance for the caller with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. The path is live: the token is not paused, and the pause guard sits on _update (lines 5729-5735), which moves balances; _approve (lines 852-864) does not pass through it. At the block owner() holds the whole 200,000,000 CCLI supply from an account whose code is an EIP-7702 delegation to 0xd2e2...30fb, which keeps permit working; its permit nonce is 0. Upgrades need UPGRADER_ROLE, held by 0x7f8c...0b10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4180-4183).
- Ruled out: a rated issue: the recovery uses all gas and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: the token is not paused, and pausing stops balance moves in _update, not approvals.
- Ruled out: unused implementation: this address is the proxy; its EIP-1967 slot points at 0x6d2c...224f, its initialized version is 1 and it holds the minted supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
