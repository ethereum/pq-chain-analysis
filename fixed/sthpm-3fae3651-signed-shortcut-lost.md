---
id: sthpm-3fae3651-signed-shortcut-lost
format: 2
title: stHPM permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  name: StHPM
  code: verified
  code_url: https://etherscan.io/address/0x3fae365126c4971dc99f8d329d2b074ed529c6b3#code
  copies: 6
  family: 76a4f797d98a7172061f137244f10c8b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not by permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: inherits
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: src/stHPM.sol
  line: 11
  has: contract StHPM is ERC20, ERC20Burnable, ERC20Pausable, AccessControl, ERC20Permit {
  says: StHPM inherits OpenZeppelin's ERC20 and ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: dependencies/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: dependencies/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats a zero result as an invalid signature
  for:
  - what
- id: approve
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: dependencies/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: symbol
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: symbol()(string)
  is: stHPM
  says: the token's symbol is stHPM
  for:
  - what
- id: paused
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: totalSupply()(uint256)
  is: 1365300000
  says: 1,365,300,000 base units exist
  for:
  - what
- id: holder-balance
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fa040ad7e94f905a29536ba786d433638fed19b'
  is: 1365300000
  says: one account holds the whole supply
  for:
  - what
- id: holder-code
  code: '0x6fa040ad7e94f905a29536ba786d433638fed19b'
  is: empty
  says: that holder has no code at the block
  for:
  - notes
- id: minter-role
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa46270417248e07a7961777d41a3e471a989c24d'
  is: true
  says: the minter role sits with 0xa4627041...
  for:
  - notes
- id: admin-role
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x816d39f3327c26200d2cdc4758aaec7d9864151a'
  is: true
  says: the default admin role sits with 0x816d39f3...
  for:
  - notes
- id: pauser-role
  call: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x816d39f3327c26200d2cdc4758aaec7d9864151a'
  is: true
  says: the pauser role sits with 0x816d39f3...
  for:
  - notes
- id: admin-code
  code: '0x816d39f3327c26200d2cdc4758aaec7d9864151a'
  is: empty
  says: the admin has no code at the block
  for:
  - notes
- id: extra-fns
  source: '0x3fae365126c4971dc99f8d329d2b074ed529c6b3'
  file: src/stHPM.sol
  lines:
  - 24
  - 34
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: StHPM adds only role-gated pause, unpause and mint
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
- who: r-3fae3651, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StHPM 0x3fae3651 (OpenZeppelin 5 ERC20 with Burnable, Pausable, AccessControl and ERC20Permit).
    permit recovers the signer with ECDSA.recover only and reverts unless it equals owner. It has no ERC-1271 branch,
    so a zero recovery under EIP-8151 makes permit revert for a holder whose account takes real code. approve sets
    the same allowance with no signature. Not upgradeable: the scaffold found no proxy slots and no DELEGATECALL.
    The default admin and pauser roles sit with 0x816d39f3, which has no code, and the minter role sits with 0xa4627041.
    At block 26438999 the token is not paused, so permit is live. totalSupply is 1,365,300,000 base units, all held
    by 0x6fa040ad, which has no code. It holds $0 in ETH and priced tokens; whose is null because the checks do
    not show whose funds these are. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost: holders lose permit and keep
    approve. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks confirm the stated supply, holder, roles and unpaused state, with no duplicate finding."
  claims: "5a3fb608cdbe296ca2939b26b9a2c0974fbf9c1c23ac79f54b05e75705d23506"
related: []
---

## What happens

The stHPM token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused, and one account holds its whole supply of 1,365,300,000 base units.

## Evidence

- [permit](https://etherscan.io/address/0x3fae365126c4971dc99f8d329d2b074ed529c6b3#code) reverts unless ECDSA recovery returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

StHPM is a plain OpenZeppelin 5 ERC20 with Burnable, Pausable, AccessControl and ERC20Permit. permit (ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol, line 148), and reverts with ERC2612InvalidSigner unless the result equals owner. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then reports InvalidSignature and recover reverts, so permit fails for that owner. There is no ERC-1271 branch. approve (ERC20.sol, lines 126-130) sets the same allowance for msg.sender without a signature. At the block the token is not paused; the default admin and pauser role sit with 0x816d39f3..., an account with no code, and the minter role with 0xa4627041.... totalSupply is 1,365,300,000 base units, all held by 0x6fa040ad..., an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (ERC20Permit.sol, lines 44-67).
- Ruled out: another signed function: StHPM adds only pause, unpause and mint, all role-gated with no signature (stHPM.sol, lines 24-34).
- Ruled out: a rated issue: the recovery forwards all gas, and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: the token is not paused, and permit is not gated by the pause in any case; it only sets an allowance.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
