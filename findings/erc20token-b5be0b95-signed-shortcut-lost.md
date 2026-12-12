---
id: erc20token-b5be0b95-signed-shortcut-lost
format: 2
title: AssetsXYZ holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving to real code; approve still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0xe7f5064a8f4edc3515b4533a3b7bed581276b63b#code
  proxy_of: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  copies: 1
  upgradeable: 'no'
  admin: '0x8c5006996a0d645dc5ebdd8a4da28290007953a3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  says: the proxy runs the implementation 0xe7f5064a
  for:
  - what
- id: admin-slot
  storage: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: proxy-no-upgrade
  selector: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the proxy's own code has no upgradeToAndCall
  for:
  - upgradeable
- id: impl-no-upgrade
  selector: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - upgradeable
- id: impl-no-upgradeto
  selector: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - upgradeable
- id: name
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: name()(string)
  is: AssetsXYZ
  says: the token is AssetsXYZ
  for:
  - what
- id: symbol
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: symbol()(string)
  is: AXYZ
  says: its symbol is AXYZ
  for:
  - what
- id: supply
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: totalSupply()(uint256)
  is: '915000000000000'
  says: the supply is 915,000,000 AXYZ (6 decimals)
  for:
  - what
- id: admin-count
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the admin role
  for:
  - admin
  - what
- id: admin-member
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x8c5006996a0d645dc5ebdd8a4da28290007953a3'
  says: the admin is 0x8c500699
  for:
  - admin
  - what
  - whose
- id: bal-admin
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c5006996a0d645dc5ebdd8a4da28290007953a3'
  is: '914879204000000'
  says: the admin holds 914,879,204 AXYZ
  for:
  - what
  - whose
- id: bal-other
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: balanceOf(address)(uint256)
  args:
  - '0x008e58c6fab7364221e78f1062a2378a2884f1de'
  is: '50000000000'
  says: the account 0x008e58c6 holds 50,000 AXYZ
  for:
  - what
  - whose
- id: permit-recover
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  line: 4057
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  lines:
  - 4058
  - 4060
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  line: 4062
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: zero-revert
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  lines:
  - 1087
  - 1090
  has: if (signer == address(0)) {
  says: a zero recovery is flagged as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: zero-throw
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  lines:
  - 1111
  - 1112
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes ECDSA.recover revert
  for:
  - evidence-1
  - what
- id: approve
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  lines:
  - 678
  - 682
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: pause-expired
  call: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  fn: pause()()
  from: '0x8c5006996a0d645dc5ebdd8a4da28290007953a3'
  reverts_with: '0xa099b554'
  says: pause() from the pauser reverts PauseExpired at the block
  for:
  - notes
- id: pause-set
  source: '0xe7f5064a8f4edc3515b4533a3b7bed581276b63b'
  file: ERC20Token.sol
  line: 6478
  has: pauseDeadline = block.timestamp + 180 days;
  says: pauseDeadline is set in initialize only
  for:
  - notes
- id: init-done
  storage: '0xb5be0b9538fdb3c65ff4e1af06f10e1e0b7fc778'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x1'
  says: initialize has run at the proxy (version 1)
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
- who: r-b5be0b95, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the admin 0x8c500699 holds 914,879,204 of 915,000,000 AXYZ (99.987%) and other accounts
    only 120,796 (0.013%); the card should say operator ("the operator''s"), not mixed ("users'' and the operator''s")
    (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AssetsXYZ (AXYZ) proxy 0xb5be (added in review): permit is ECDSA only (zero recovery reverts);
    approve stays open; no ERC-1271; no upgrade path; the pause has expired and never guarded permit. The admin
    (EIP-7702-delegated account) holds 914,879,204 of 915,000,000 AXYZ (whose = operator). INFORMATIONAL PQ-19,
    liveness. The refuter objected that whose was mixed for a 99.987% operator holding; I set it to operator and
    resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establishes PQ-19; pinned checks confirm balances, proxy implementation and expired pause, with no duplicate finding."
  claims: "d98b3d61cceb8af74fa48adcdce541a12d009d7376c8ce45abdfb9a4307b94ea"
related: []
---

## What happens

AssetsXYZ (AXYZ) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The admin holds 914,879,204 of the 915,000,000 AXYZ; another account holds 50,000.

## Evidence

- [permit](https://etherscan.io/address/0xe7f5064a8f4edc3515b4533a3b7bed581276b63b#code) reverts unless ECDSA recovers the owner, and a zero recovery reverts; approve sets the caller's allowance unsigned.

## Reviewer notes

### Mechanism

The 163-byte proxy delegates every call to the EIP-1967 implementation 0xe7f5064a. permit (lines 4048-4063) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals owner, then sets the allowance. ECDSA.recover (lines 1099-1103) reverts with ECDSAInvalidSignature when ecrecover returns zero (lines 1087-1090, 1111-1112), so under EIP-8151 permit reverts for an owner whose account has real code. approve (lines 678-682) sets the same allowance for the caller with no signature. There is no ERC-1271 branch. permit has no pause or role guard; the pause that only gated transfers has expired: pause() from the pauser reverts PauseExpired at the block, and pauseDeadline is set only in initialize (line 6478), which has run. Neither the proxy nor the implementation has an upgrade function, and the EIP-1967 admin slot is empty, so the code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code holds neither isValidSignature selector.
- Ruled out: a rated issue: permit uses Solidity's ecrecover with all gas, and no other party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause, phase or role guard, and the supply is held by the admin and at least one other account.
- Ruled out: an upgrade: neither the proxy nor the implementation has upgradeTo or upgradeToAndCall, and the EIP-1967 admin slot is empty.
- Ruled out: the copy 0x0e5fb9fc89b974eb4e749b7c31a9b030a324e4f9 of the same code: never initialized, its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
