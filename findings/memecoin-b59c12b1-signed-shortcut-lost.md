---
id: memecoin-b59c12b1-signed-shortcut-lost
format: 2
title: Flaunch Frogs permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  name: Memecoin
  code: verified
  code_url: https://etherscan.io/address/0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9#code
  proxy_of: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  copies: 160
  family: 2358cd39a7ad076fa59e7d9e406210e4
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders whose accounts take real code approve and delegate with direct calls instead of permit or delegateBySig
  signatures.
evidence_level: source
checks:
- id: clone-target
  bytecode: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  has: 3d3d3d3d363d3d37363d73a0a28fa1d75d8ef2b9e650f21a8f969732a374a95af4
  says: the address's code is a clone that delegate-calls the fixed implementation 0xa0a28fa1
  for:
  - name
  - proxy_of
  - upgradeable
  - what
- id: code-size
  code: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  is: contract
  bytes: 44
  says: the whole code is the 44-byte clone, with no function of its own
  for:
  - upgradeable
- id: flaunch-of
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  fn: flaunch()(address)
  is: '0x393a09033bf60cf67809d6d8b77c1254f39d2ff9'
  says: the token was created by the Flaunch contract 0x393a0903
  for:
  - proxy_of
- id: flaunch-impl
  call: '0x393a09033bf60cf67809d6d8b77c1254f39d2ff9'
  fn: memecoinImplementation()(address)
  is: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  says: the Flaunch contract names 0xa0a28fa1 its Memecoin implementation, the target the clone's code fixes
  for:
  - proxy_of
- id: no-upgrade-to
  bytecode: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  has: 3659cfe6
  absent: true
  says: the implementation has no upgradeTo selector
  for:
  - upgradeable
- id: no-upgrade-call
  bytecode: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  has: 4f1ef286
  absent: true
  says: the implementation has no upgradeToAndCall selector
  for:
  - upgradeable
- id: contract-name
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: src/contracts/Memecoin.sol
  line: 29
  has: contract Memecoin is ERC20PermitUpgradeable, ERC20VotesUpgradeable, IERC7802, IMemecoin, ISemver {
  says: the implementation's verified source declares contract Memecoin with OpenZeppelin permit and votes
  for:
  - name
- id: token-name
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  fn: name()(string)
  is: Flaunch Frogs
  says: the clone is initialized as the Flaunch Frogs token
  for:
  - what
- id: supply
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the token has a supply of 1e29 base units held by its holders
  for:
  - whose
- id: permit-recover
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin's ECDSA library only
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: a permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: dbs-recover
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: dbs-nonce
  source: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 188
  - 189
  has: _delegate(signer, delegatee);
  says: the recovered address is the account whose votes are delegated
  for:
  - what
- id: no-1271
  bytecode: '0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector, so a holder's account is never asked
  for:
  - evidence-1
  - justification
  - what
- id: permit-foreign
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature'
  says: a permit whose signature does not recover the holder is refused
  for:
  - evidence-2
- id: approve
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  call: '0xb59c12b1b5a11a4301257f4677f9057f11a27c2b'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b59c12b1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Flaunch Frogs memecoin clone: permit and delegateBySig OZ Upgradeable 4.9 ECDSA only, approve
    and delegate stay; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Flaunch Frogs memecoin clone: permit and delegateBySig OZ Upgradeable 4.9 ECDSA only, approve and delegate stay; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "b43e0e380442bc5cfb0cac577a4a5349bf7e88f316ac803c55fac866c7236a44"
related: []
---

## What happens

This Flaunch Frogs token lets a holder approve a spender or delegate votes with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working, and approve and delegate stay open by direct call.

## Evidence

- [permit and delegateBySig](https://sourcify.dev/server/repo-ui/1/0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9) recover the holder with ECDSA only; the code has no ERC-1271 check.
- [The token](https://etherscan.io/address/0xb59c12b1b5a11a4301257f4677f9057f11a27c2b#code) at the block: a permit with a foreign signature reverts; a direct approve returns true.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegates every call to the fixed Memecoin implementation 0xa0a28fa1 (Flaunch), initialized here as Flaunch Frogs (FFROGS). Memecoin inherits OpenZeppelin Contracts Upgradeable 4.9 ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (lines 64-75) checks the deadline, recovers the EIP-712 digest with ECDSAUpgradeable.recover (v4.9.0) and requires the signer to equal owner, then calls _approve(owner, ...). delegateBySig (lines 173-191) checks the expiry, recovers the signer and delegates its votes after a nonce check. Neither uses SignatureChecker; there is no ERC-1271 path. Memecoin adds no pause or other guard to either path, so both are live at the block: the only guards are the caller-chosen deadline and the holder's nonce. The direct paths beside them are approve (Memecoin lines 260-270; only Permit2 is fixed at an infinite allowance) and delegate (lines 166-168). Under EIP-8151 a holder whose account has real code is not recovered, so only those signed shortcuts stop.

### Checks

- Header facts: this address alone, at block 26,438,999; 160 addresses run this code.
- Ruled out: an ERC-1271 or code-first check: permit and delegateBySig call ECDSAUpgradeable.recover directly (OpenZeppelin 4.9, no SignatureChecker), and the implementation's code holds no isValidSignature selector 1626ba7e (check no-1271). PQ-19 step 3 applies: the same acts stay open by direct call, so this is a migration notice, not PQ-16 or PQ-21.
- Ruled out: an unused address: the clone is initialized (name Flaunch Frogs, total supply 1e29), so the code is in use here.
- Ruled out: a pause or closed path: Memecoin defines no pause, and its approve override only restricts Permit2 allowances; Permit2 itself is a separate contract and not judged here.
- Ruled out: an upgrade path: the clone's 44-byte code fixes its delegate target, and the implementation has no upgradeTo or upgradeToAndCall selector. The row's 160 copies of this code are their own rows; none was read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
