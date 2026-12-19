---
id: bunnitoken-102fad9a-signed-shortcut-lost
format: 2
title: Bunni LP token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x102fad9af8dc43fc2b1fccaabe015f562a323168'
  name: BunniToken
  code: bytecode
  code_url: https://etherscan.io/address/0x102fad9af8dc43fc2b1fccaabe015f562a323168#code
  copies: 41
  family: b99e281fde8779a8e7ce77111066611a
  admin: '0x525fe7527e34d24fa149ca3c54432b7b9a3aa3a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who plan to move their accounts to real code to set allowances with approve instead of permit.
evidence_level: source
checks:
- id: clone
  bytecode: '0x102fad9af8dc43fc2b1fccaabe015f562a323168'
  has: 73b2961f9682d15336d79d53fde5fb6fcf52a7a7375af43d82803e903d91603657fd5bf3000000000049c7bcbca294e63567b4d21eb765f10000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4842756e6e69204554482f55534443204c50
  says: the address delegates every call to BunniToken implementation 0xb2961f…a737 with its own args (hub, ETH,
    USDC, name Bunni ETH/USDC LP)
  for:
  - evidence-3
  - name
  - what
- id: owner
  call: '0x102fad9af8dc43fc2b1fccaabe015f562a323168'
  fn: owner()(address)
  is: '0x525fe7527e34d24fa149ca3c54432b7b9a3aa3a2'
  says: the clone was initialized by its hub, which set this owner
  for:
  - notes
- id: permit-sel
  selector: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has permit
  for:
  - evidence-3
- id: approve-sel
  selector: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  fn: approve(address,uint256)
  says: the code the clone runs has approve
  for:
  - what
- id: recover-bytes
  bytecode: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  has: 60208060808960015afa90853d510361
  says: the code calls the ecrecover precompile with all remaining gas and compares the returned address with the
    owner
  for:
  - what
- id: no1271
  bytecode: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: src/base/ERC20.sol
  line: 345
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - what
- id: compare-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: src/base/ERC20.sol
  lines:
  - 351
  - 353
  has: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef) // `InvalidPermit()`.
  says: permit reverts unless the recovered address is the owner; an empty recovery reverts too
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: src/base/ERC20Lockable.sol
  lines:
  - 203
  - 214
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address msgSender
    = LibMulticaller.senderOrSigner();
  says: approve sets the allowance of the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: src/BunniToken.sol
  line: 32
  has: contract BunniToken is IBunniToken, ERC20Lockable, Clone, Ownable {
  says: the implementation the clone runs is BunniToken
  for:
  - name
- id: init-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: src/BunniToken.sol
  lines:
  - 106
  - 108
  has: if (msg.sender != address(hub())) revert BunniToken__NotBunniHub(); _initializeOwner(owner_);
  says: only the hub can initialize a clone and set its owner
  for:
  - notes
- id: signer-src
  source: '0xb2961f9682d15336d79d53fde5fb6fcf52a7a737'
  file: lib/multicaller/src/LibMulticaller.sol
  line: 33
  has: address internal constant MULTICALLER_WITH_SIGNER = 0x000000000000D9ECebf3C23529de49815Dac1c4c;
  says: calls relayed by the MulticallerWithSigner contract act for its signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-102fad9a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Bunni ETH/USDC LP token clone running the verified BunniToken: permit is ECDSA only, beside
    approve for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone runs BunniToken (clone, name-src); permit is ECDSA only (permit-src, compare-src, recover-bytes); approve direct (approve-src); no ERC-1271 (no1271)"
  claims: "acf8b3386726778af792d35596753f4369a25f291ae3af404993d60d0e19b424"
related: []
---

## What happens

This Bunni ETH/USDC LP token lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xb2961f9682d15336d79d53fde5fb6fcf52a7a737#code) recovers the signer with ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb2961f9682d15336d79d53fde5fb6fcf52a7a737#code) sets the caller's allowance without any signature.
- [This address](https://etherscan.io/address/0x102fad9af8dc43fc2b1fccaabe015f562a323168#code) is a 248-byte clone that runs that code with its own balances.

## Reviewer notes

### Mechanism

The address is a 248-byte clone with immutable arguments: it delegates every call to 0xb2961f9682d15336d79d53fde5fb6fcf52a7a737 (BunniToken, exact match on Sourcify) and appends its own arguments (hub, ETH and USDC, the name Bunni ETH/USDC LP, the Uniswap v4 pool key). permit (src/base/ERC20.sol, lines 302-366) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (line 345) and reverts with InvalidPermit unless the recovered address equals owner (line 351); then it bumps the nonce and sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert. approve (src/base/ERC20Lockable.sol, lines 203-220) sets the allowance of LibMulticaller.senderOrSigner(), the caller, with no signature. Balances and allowances live in the clone's own storage.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit has none (lines 302-366), and neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery is staticcall(gas(), 1, ...) at line 345, so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is a clone with its own storage, and initialize (line 107) can only be called by the hub; owner() reads the owner the hub set.
- Ruled out: a signature that another party holds and acts on later: the permit is checked and used in the same call, so this is a notice, not a rated finding.
- Ruled out: guards on the signed path: only the deadline, the per-owner nonce and the recovered owner (lines 312, 324, 351); permit has no pause or cap.
- Ruled out: approve and transfers also accept calls relayed by the MulticallerWithSigner contract at 0x000000000000D9ECebf3C23529de49815Dac1c4c (LibMulticaller line 33); that signature is checked in that contract, not here, and is outside this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
