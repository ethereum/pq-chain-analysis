---
id: steelhorsetoken-d43c5b86-signed-shortcut-lost
format: 2
title: SHORSE permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of a holder that moves to real code stop; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  name: SteelHorseToken
  code: verified
  code_url: https://etherscan.io/address/0xd43c5b86a0962a5c620064250a899627bd619d11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve, not by permit, from any holder account that takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: '@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is returned as an InvalidSignature error
  for:
  - justification
  - what
- id: zero-error
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: '@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts ECDSAInvalidSignature for that error
  for:
  - what
- id: approve
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guards transfers, mints and burns through _update
  for:
  - notes
- id: paused
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: roles-source
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: contracts/SteelHorse Token.sol
  lines:
  - 38
  - 41
  has: _grantRole(DEFAULT_ADMIN_ROLE, SAFE);
  says: the constructor grants the admin, minter, burner and pauser roles to SAFE
  for:
  - notes
- id: safe-const
  source: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  file: contracts/SteelHorse Token.sol
  line: 29
  has: address public constant SAFE = 0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9;
  says: SAFE is the constant 0xfab8...7cc9
  for:
  - notes
- id: admin-role
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: 'true'
  says: SAFE holds the admin role at the block
  for:
  - whose
- id: name
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: name()(string)
  is: Steel Horse Token
  says: the token's name is Steel Horse Token
  for:
  - what
- id: symbol
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: symbol()(string)
  is: SHORSE
  says: its symbol is SHORSE
  for:
  - what
- id: decimals
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: decimals()(uint8)
  is: '18'
  says: it has 18 decimals
  for:
  - what
- id: supply
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: the supply is 100,000,000,000,000,000,000,000 units, 100,000 SHORSE at 18 decimals
  for:
  - what
  - whose
- id: cap
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: cap()(uint256)
  is: '100000000000000000000000'
  says: the cap is 100,000 SHORSE, equal to the supply
  for:
  - notes
- id: safe-balance
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: '50000000000000000000000'
  says: SAFE holds 50,000 SHORSE
  for:
  - what
  - whose
- id: r-balance
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  is: '50000000000000000000000'
  says: 0x9220...d1e9 holds the other 50,000 SHORSE
  for:
  - what
  - whose
- id: safe-balance-then
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: '50000000000000000000000'
  at: 23312679
  says: SAFE held 50,000 SHORSE at block 23,312,679
  for:
  - notes
- id: r-balance-then
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  is: '50000000000000000000000'
  at: 23312679
  says: 0x9220...d1e9 held 50,000 SHORSE at block 23,312,679
  for:
  - notes
- id: safe-balance-before
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: '100000000000000000000000'
  at: 23312678
  says: SAFE held all 100,000 SHORSE at block 23,312,678
  for:
  - notes
- id: safe-code
  code: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  is: contract
  says: SAFE has real code
  for:
  - what
- id: r-code
  code: '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  is: contract
  says: 0x9220...d1e9 has real code
  for:
  - what
- id: safe-version
  call: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  fn: VERSION()(string)
  is: 1.4.1
  says: SAFE is a Safe 1.4.1 wallet
  for:
  - what
- id: r-version
  call: '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  fn: VERSION()(string)
  is: 1.4.1
  says: 0x9220...d1e9 is a Safe 1.4.1 wallet
  for:
  - what
- id: safe-owners
  call: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  fn: getOwners()(address[])
  is:
  - '0xca58cd572fd154f69ccf7209629276db4c1c7f11'
  says: SAFE has one owner, 0xca58...7f11
  for:
  - whose
- id: r-owners
  call: '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  fn: getOwners()(address[])
  is:
  - '0xebd7346a24f22a0c62147344ade122841f1811c9'
  says: 0x9220...d1e9 has one other owner, 0xebd7...11c9
  for:
  - whose
- id: safe-permit-nonce
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: nonces(address)(uint256)
  args:
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: '0'
  says: SAFE has used no permit
  for:
  - what
- id: r-permit-nonce
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: nonces(address)(uint256)
  args:
  - '0x9220acaa4955bec7353f16ef6991cfcecc8ad1e9'
  is: '0'
  says: 0x9220...d1e9 has used no permit
  for:
  - what
- id: mint-tx
  tx: '0xaa68edccbb1e1b67bceb675f6aea6ca87c61e63d394fd375cf6f46ee9255af69'
  to: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  ok: true
  says: SAFE's owner sent the mint of the whole cap through SAFE, and it succeeded
  for:
  - notes
- id: move-tx
  tx: '0x85efaa55fb2b3d46aa4f176ecec3f1f0fc3e4546a1097dd4d45d54aca1ad33e2'
  to: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  ok: true
  says: SAFE's owner sent the transfer of 50,000 SHORSE to 0x9220...d1e9 through SAFE, and it succeeded
  for:
  - notes
- id: not-yet-deployed
  code: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  is: empty
  at: 23247173
  says: no code at block 23,247,173
  for:
  - notes
- id: deployed
  code: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  is: contract
  at: 23247174
  says: the token was deployed at block 23,247,174
  for:
  - notes
- id: safe-before-mint
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: totalSupply()(uint256)
  is: '0'
  at: 23247295
  says: the supply was zero at block 23,247,295
  for:
  - notes
- id: safe-after-mint
  call: '0xd43c5b86a0962a5c620064250a899627bd619d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xFaB87459846CF6840C1eA20Fc087aC15aF097cC9'
  is: '100000000000000000000000'
  at: 23247296
  says: SAFE held all 100,000 SHORSE at block 23,247,296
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
- who: r-d43c5b86, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SteelHorseToken (SHORSE): permit is ECDSA only; approve stays open; no ERC-1271. Live: not paused.
    The 100,000 cap sits half with the admin Safe and half with a second Safe that has a different owner (whose
    = mixed); neither can use permit, but both can send SHORSE to key-signing accounts, which the notice covers.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit confirms ECDSA-only permits beside direct approve; pinned checks establish live guards and both Safe holdings, and no duplicate is filed."
  claims: "4a7d2a1d4407e0bbc73d87a92d4db0f14a9d787ef93d225195b783d6f317a3bf"
related: []
---

## What happens

Steel Horse Token (SHORSE) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. All 100,000 SHORSE sit in two Safe wallets with real code; neither has used a permit. A later holder that moves to real code loses permits, not approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd43c5b86a0962a5c620064250a899627bd619d11#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover and reverts ERC2612InvalidSigner unless the recovered address is the owner. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then returns InvalidSignature and recover reverts ECDSAInvalidSignature (ECDSA, lines 142-145 and 167). There is no ERC-1271 branch. approve (ERC20, lines 132-136) sets the same allowance for the caller with no signature. Pause guards only _update (ERC20Pausable, line 30), so it never stops permit or approve; paused() is false at the block, so the signed path is live in code. The constructor grants every role to the constant SAFE, a Safe 1.4.1 wallet with one owner. That Safe minted the whole cap, 100,000 SHORSE, at block 23,247,296 and sent 50,000 to a second Safe 1.4.1 wallet with another single owner at block 23,312,679. Both balances read the same at that block and at 26,438,999, and both permit nonces are zero. Neither Safe has an ECDSA key that recovers to its own address under the change, so no holder at the block has a permit to lose; the notice applies to an account that later receives SHORSE and then moves to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit only compares the ECDSA recovery with the owner (ERC20Permit, lines 61-62).
- Ruled out: a rated issue: the recovery forwards all gas through the library, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or flag (pause guards only transfers), and either Safe can send SHORSE to an account that can sign, so the path can be used again.
- Ruled out: users' money: the role-holding Safe holds 50,000 SHORSE and a second single-owner Safe holds the other 50,000, the whole supply.
- Ruled out: more supply: the supply equals the 100,000 cap, so the minter cannot add holders by minting.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
