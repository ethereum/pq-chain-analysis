---
id: fortunagovernancetoken-2475181e-signed-shortcut-lost
format: 2
title: Fortuna token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to approve is lost, and only by moving an account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  name: FortunaGovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0x2475181e30fcffa7a636edc469be56d9080f4a8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly before moving their account to real code; permit stops for an account with
  real code.
evidence_level: source
checks:
- id: no1271
  bytecode: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permitfn
  selector: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approvefn
  selector: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-2
  - what
- id: permitbody
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: permit is defined in the verified ERC20Permit source
  for:
  - what
- id: recover
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approvebody
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitcall
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bbf94f6534ab3f19857f1f672f0f7691dfc236985bc0f9692f9b988c7a436039353a35f2b18cf9eb87874a92a0ef7eb9ffb5323610896453b8a554208bde0b2aa'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: a valid permit succeeds at the block even while paused
  for:
  - what
- id: approvecall
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  is: true
  says: a direct approve from an account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-3
  - what
- id: pausedslot
  storage: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: 1
  says: the Pausable pause slot is set to 1
  for:
  - evidence-3
  - what
- id: supply
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is zero at the block
  for:
  - evidence-3
  - what
- id: adminrole
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  says: the only DEFAULT_ADMIN_ROLE member is the admin address
  for:
  - admin
  - evidence-3
  - what
- id: admincount
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - admin
  - what
- id: pauserrole
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - 0
  is: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  says: the only PAUSER_ROLE member is the admin address
  for:
  - what
- id: pausercount
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  is: 1
  says: PAUSER_ROLE has one member
  for:
  - what
- id: minterrole
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  says: the only MINTER_ROLE member is the admin address
  for:
  - what
- id: mintercount
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: MINTER_ROLE has one member
  for:
  - what
- id: admincode
  code: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  is: empty
  says: the admin address has no code
  for:
  - admin
  - evidence-3
  - what
- id: adminnonce
  nonce: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  is: 9
  says: the admin account has sent 9 transactions
  for:
  - what
- id: unpausebody
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: contracts/FortunaGovernanceToken.sol
  lines:
  - 73
  - 75
  has: function unpause() public onlyRole(PAUSER_ROLE)
  says: unpause is gated only by PAUSER_ROLE
  for:
  - what
- id: mintbody
  source: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  file: contracts/FortunaGovernanceToken.sol
  lines:
  - 77
  - 85
  has: onlyRole(MINTER_ROLE)
  says: mint is gated only by MINTER_ROLE and the cap
  for:
  - what
- id: unpausecall
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  data: '0x3f4ba83a'
  from: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  is: 0x
  says: the admin's unpause call succeeds at the block
  for:
  - evidence-3
  - what
- id: mintunpaused
  call: '0x2475181e30fcffa7a636edc469be56d9080f4a8c'
  data: '0x40c10f19000000000000000000000000b8a71e585b7f4357305a9174c0e0f6db1db71ad10000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1'
  is: 0x
  override:
    '0x2475181e30fcffa7a636edc469be56d9080f4a8c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the pause slot cleared, the admin's mint succeeds
  for:
  - evidence-3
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
- who: r-2475181e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FortunaGovernanceToken at 0x2475181e30fcffa7a636edc469be56d9080f4a8c: permit recovers the signer
    with ECDSA/ecrecover and requires it to equal the holder (ERC20Permit.sol lines 44-66; ECDSA.sol line 142);
    approve sets the caller''s own allowance directly (ERC20.sol lines 132-136). No ERC-1271 path exists and the
    permit recovery forwards all gas. A holder whose account takes real code loses permit, while an EIP-7702 delegation
    keeps working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. At the block the token is
    paused (slot 5 = 1) with zero supply; its sole DEFAULT_ADMIN_ROLE, PAUSER_ROLE and MINTER_ROLE member 0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1
    has no code and nonce 9, and can unpause and mint, so the contract is dormant rather than closed. It holds no
    ETH. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and paused/supply/role facts match the node."
  claims: "f26c088c92a5515e5764504e80c3ff7e6eb70239df0fd62dbe7686cd7ee19e3b"
related: []
---

## What happens

The Fortuna token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is paused with zero supply at the block, and its admin key can still unpause it and mint.

## Evidence

- [permit](https://etherscan.io/address/0x2475181e30fcffa7a636edc469be56d9080f4a8c#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2475181e30fcffa7a636edc469be56d9080f4a8c#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x2475181e30fcffa7a636edc469be56d9080f4a8c#code) is paused with zero supply at the block; its admin has no code and can unpause it and mint.

## Reviewer notes

### Mechanism

ERC20Permit.permit (OpenZeppelin Contracts v5.0.0, ERC20Permit.sol lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 61), requires signer == owner (lines 62-64) and calls _approve(owner, spender, value) (line 66). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 142); no isValidSignature call exists. ERC20.approve (ERC20.sol lines 132-136) calls _approve(_msgSender(), spender, value) directly. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts; an EIP-7702 delegation still recovers. At the block the token is paused (Pausable slot 5 is 1) with totalSupply 0. DEFAULT_ADMIN_ROLE, PAUSER_ROLE and MINTER_ROLE each have one member, 0xb8a71e585b7f4357305a9174c0e0f6db1db71ad1, an account with no code and nonce 9; it can call unpause() and then mint().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit through ECDSA.recover; the ECDSA library's ecrecover call is the only recovery site.
- Ruled out: a fixed-gas recovery: ECDSA.tryRecover calls the precompile directly with all remaining gas (ECDSA.sol line 142); no literal gas cap is on the path.
- Ruled out: a rated issue: permit only sets an allowance and approve reaches the same state directly; nothing is locked or paid on the signature, so this is a migration notice.
- Ruled out: closed for good: the token is paused with zero supply, but its admin account has no code and holds DEFAULT_ADMIN_ROLE, PAUSER_ROLE and MINTER_ROLE, so it can unpause and mint; dormant, not closed.
- Ruled out: an unused implementation: this address is not a proxy (dossier facts: no DELEGATECALL, no upgrade selector) and its own state is read here.
- Ruled out: Copies: the dossier lists no other addresses running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
