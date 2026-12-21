---
id: mytoken-826a231d-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code still approves and delegates by direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x826a231de15624af015d53d8f354af362e2b68c9'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x826a231de15624af015d53d8f354af362e2b68c9#code
  copies: 2
  family: ce89d74f01375ecfb35b048fbb8a4954
  upgradeable: 'no'
  admin: '0x5af0b0b7fb6c506a72962c18488e972bbd870471'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig
  will refuse them.
evidence_level: source
checks:
- id: permit-compare
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit recovers the signer, requires it to be the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - what
- id: dbs-recover
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with all available gas
  for:
  - justification
  - what
- id: no-1271
  selector: '0x826a231de15624af015d53d8f354af362e2b68c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - what
- id: paused
  call: '0x826a231de15624af015d53d8f354af362e2b68c9'
  fn: paused()(bool)
  is: true
  says: transfers are paused at the block
  for:
  - what
- id: pause-guard
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: MyToken.sol
  lines:
  - 74
  - 81
  has: whenNotPaused
  says: the pause guards MyToken's transfer and transferFrom
  for:
  - what
- id: unpause
  source: '0x826a231de15624af015d53d8f354af362e2b68c9'
  file: MyToken.sol
  lines:
  - 55
  - 57
  has: function unpause() external onlyOwner {
  says: the owner can lift the pause
  for:
  - what
- id: owner
  call: '0x826a231de15624af015d53d8f354af362e2b68c9'
  fn: owner()(address)
  is: '0x5af0b0b7fb6c506a72962c18488e972bbd870471'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x5af0b0b7fb6c506a72962c18488e972bbd870471'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-nonce
  nonce: '0x5af0b0b7fb6c506a72962c18488e972bbd870471'
  min: 18
  says: the owner key has sent transactions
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
- who: r-826a231d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyToken (MTK): permit and delegateBySig via OpenZeppelin ECDSA (no ERC-1271); approve and delegate
    stay open. Paused, but the pause blocks only transfers and the owner (no code, 18 transactions) can lift it.
    LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "d1b1e2babe8a995a25bbdc392a9501a6cf8b986c86a58c6bc2fc8b4ac03b75bf"
related: []
---

## What happens

MyToken lets a holder approve a spender or delegate its votes by an ECDSA-signed message, or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. Transfers are paused; the owner can unpause them.

## Evidence

- [permit](https://etherscan.io/address/0x826a231de15624af015d53d8f354af362e2b68c9#code) accepts only a signature whose recovered address is the holder; approve needs none.
- [delegateBySig](https://etherscan.io/address/0x826a231de15624af015d53d8f354af362e2b68c9#code) delegates for the recovered address; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 42-65) checks the deadline, recovers the EIP-712 permit hash with ECDSA.recover, requires the result to equal owner, then calls _approve. delegateBySig (Votes.sol lines 143-162) checks the expiry, recovers the delegation hash, uses the signer's nonce and delegates the signer's votes. ECDSA.recover calls the ecrecover precompile with all available gas (ECDSA.sol line 148) and has no ERC-1271 branch. approve (ERC20.sol line 120) and delegate (Votes.sol line 135) do the same acts for msg.sender with no signature. MyToken's pause flag guards only its own transfer and transferFrom (MyToken.sol lines 74 and 81); permit, approve and delegate carry no pause guard. paused() is true at the block; unpause is onlyOwner, and the owner is an account with no code and nonce 18.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ECDSA.recover only calls ecrecover, and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: path closed for good: the pause does not guard permit or delegateBySig, and the owner (no code, nonce 18) can call unpause (MyToken.sol lines 55-58).
- Ruled out: a signature rechecked later: permit and delegateBySig act at once on the signature; nothing stores it for a later check.
- Ruled out: a break with nobody migrating: ecrecover is called with all gas, with no fixed gas amount.
- Ruled out: copies: the row says 2 addresses run this code, but the dossier lists no copy; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
