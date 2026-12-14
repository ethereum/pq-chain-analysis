---
id: nobiko-0d607fd3-signed-shortcut-lost
format: 2
title: Long Cat (NOBIKO) permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  name: NOBIKO
  code: verified
  code_url: https://etherscan.io/address/0x0d607fd35dc0698f6415228578b0857599198a3f#code
  copies: 4
  family: b32ae310b58c73030b8d11d60c9b0eac
  upgradeable: 'no'
  admin: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code, the owner's
  included.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 1961
  - 1962
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 1375
  - 1378
  has: if (signer == address(0)) {
  says: 'a zero recovery becomes InvalidSignature, which recover turns into the "ECDSA: invalid signature" revert'
  for:
  - justification
  - what
- id: throw
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 1262
  - 1263
  has: 'revert("ECDSA: invalid signature");'
  says: 'InvalidSignature reverts with "ECDSA: invalid signature"'
  for:
  - what
- id: approve
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 387
  - 391
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-no-hook
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 559
  - 565
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance without the transfer hook that checks trading
  for:
  - justification
- id: mint
  source: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  file: contracts/bo1/Nobiko.sol
  lines:
  - 2023
  - 2025
  has: function mint(address recipient, uint256 quantity) external onlyOwner {
  says: the owner can mint more tokens to any account
  for:
  - notes
- id: token-name
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: name()(string)
  is: Long Cat
  says: the token's name is Long Cat
  for:
  - what
- id: token-symbol
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: symbol()(string)
  is: NOBIKO
  says: the token's symbol is NOBIKO
  for:
  - what
- id: supply
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: totalSupply()(uint256)
  is: '420000000000000000000000000000'
  says: 420,000,000,000 tokens exist
  for:
  - what
  - whose
- id: owner
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: owner()(address)
  is: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  says: the owner is 0xc1e9...09bd
  for:
  - what
  - whose
- id: owner-balance
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  is: '420000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-eoa
  code: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: trading
  call: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  fn: getTradingStatus()(bool)
  is: 'false'
  says: trading is off at the block
  for:
  - justification
- id: deploy-before
  code: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  at: 23075821
  is: empty
  says: no code at the address before block 23,075,822
  for:
  - notes
- id: deploy-at
  code: '0x0d607fd35dc0698f6415228578b0857599198a3f'
  at: 23075822
  is: contract
  says: the token's code appears at block 23,075,822
  for:
  - notes
- id: owner-nonce-before
  nonce: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  at: 23089927
  is: 11
  says: the owner had sent 11 transactions before block 23,089,928
  for:
  - what
- id: owner-nonce-at
  nonce: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  at: 23089928
  is: 12
  says: its 12th transaction is in block 23,089,928
  for:
  - what
- id: owner-nonce
  nonce: '0xc1e9f562204abdf926bc62a15cb8f09f883809bd'
  is: 12
  says: the owner has sent nothing since block 23,089,928
  for:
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
- who: r-0d607fd3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Long Cat (NOBIKO): permit is ECDSA only (OZ 4.9.6; zero recovery reverts ''ECDSA: invalid signature'');
    approve stays open; trading is off but approvals do not pass the transfer hook, so permit is live (a test-key
    permit passes). The owner (no code) holds the whole 420B supply (whose = operator) and sent nothing since block
    23,089,928. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Nobiko.sol confirms live ECDSA-only permit and surviving approve; brief.md verifies ownership, supply, nonce and deployment claims, with no duplicate."
  claims: "f1d744ac4208aaf0cc73c84df4398d16de4f5c06fba72be0052800c3e97bb4f9"
related: []
---

## What happens

Long Cat (NOBIKO) lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner, a plain account idle since block 23,089,928, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x0d607fd35dc0698f6415228578b0857599198a3f#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1946-1965) checks the deadline, builds the EIP-712 digest, calls ECDSA.recover (OpenZeppelin 4.9.6) and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover maps a zero recovery to InvalidSignature (lines 1375-1378) and recover reverts with "ECDSA: invalid signature" (lines 1263, 1389). There is no ERC-1271 branch. approve (lines 387-391) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. _approve (lines 559-565) does not run the transfer hook, so trading being off at the block (getTradingStatus false) gates transfers, not approvals: permit is live. The code appears at block 23,075,822. At the block the owner, an account with no code, holds all 420,000,000,000 tokens and can mint more (lines 2023-2025); its nonce went from 11 to 12 at block 23,089,928 and is still 12.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1946-1965).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or trading guard, and _approve does not run the transfer hook, so a holder with a key can still sign one.
- Ruled out: an unused implementation: the token is set up in its constructor and is not a proxy; this address holds the supply.
- Ruled out: users' money: the owner's balance equals totalSupply at the block, so no other account holds the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
