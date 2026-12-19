---
id: etoken-2cf13b8b-signed-shortcut-lost
format: 2
title: Ensuro eToken Jr Bliss permit stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  name: EToken
  project: ensuro
  code: verified
  code_url: https://etherscan.io/address/0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf#code
  proxy_of: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 76
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell eUSDBLIJr holders without code (the whitelisted LPs) to call approve directly if they move to real
  code; permit stops for them.
evidence_level: source
checks:
- id: impl
  storage: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  says: the proxy runs the EToken code at 0xcd71f1e7
  for:
  - evidence-2
  - what
- id: impl-today
  storage: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  at: 26538999
  says: the proxy still runs the same implementation at block 26,538,999
  for:
  - what
- id: name
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: name()(string)
  is: eToken Jr Bliss
  says: the token's name is eToken Jr Bliss
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: symbol()(string)
  is: eUSDBLIJr
  says: the token's symbol is eUSDBLIJr
  for:
  - what
- id: decimals
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  is: '76154138'
  says: the eToken holds 76.154138 USDC
  for:
  - notes
- id: author
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: contracts/interfaces/IEToken.sol
  line: 7
  has: '@author Ensuro'
  says: the verified source names Ensuro as its author
  for:
  - project
  - what
- id: proxy-gate
  source: '0xa551285b49a29cbdbae7fc5c6a61fadc918ad224'
  file: contracts/AccessManagedProxyBase.sol
  lines:
  - 63
  - 66
  has: (immediate, ) = ACCESS_MANAGER().canCall(msg.sender, address(this), selector);
  says: this proxy code asks its access manager before forwarding a non-pass-through call
  for:
  - evidence-2
  - what
- id: proxy-code
  code: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  is: contract
  bytes: 1158
  says: the proxy has 1,158 bytes of code, the AccessManagedProxy size
  for:
  - notes
- id: manager
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: ACCESS_MANAGER()(address)
  is: '0x367A03aCD2f4dF96871B891c0bad32b9F2f3A9D4'
  says: the proxy's access manager is 0x367a03ac
  for:
  - notes
- id: role-permit
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  - '0xd505accf'
  is: '18446744073709551615'
  says: permit on this eToken is mapped to the public role
  for:
  - evidence-2
  - what
- id: role-approve
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  - '0x095ea7b3'
  is: '18446744073709551615'
  says: approve on this eToken is mapped to the public role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancall-permit
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  - '0xd505accf'
  is:
  - 'true'
  - '0'
  says: a plain address may call permit with no delay
  for:
  - evidence-2
  - what
- id: cancall-permit-today
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  - '0xd505accf'
  is:
  - 'true'
  - '0'
  at: 26538999
  says: a plain address may still call permit at block 26,538,999
  for:
  - what
- id: not-closed
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: isTargetClosed(address)(bool)
  args:
  - '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  is: 'false'
  says: the access manager has not closed this eToken
  for:
  - notes
- id: permit-recover
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the ECDSA-recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-allowance
  source: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  file: contracts/EToken.sol
  lines:
  - 546
  - 548
  has: _spendAllowance(owner, caller, amount);
  says: a withdrawal by someone other than the owner spends the owner's allowance
  for:
  - notes
- id: no-1271
  bytecode: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: approve-call
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - justification
  - what
- id: approve-call-today
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  at: 26538999
  says: approve still works from a plain address at block 26,538,999
  for:
  - what
- id: supply
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: totalSupply()(uint256)
  is: '6990574094'
  says: 6,990.574094 eUSDBLIJr in supply
  for:
  - evidence-2
  - whose
- id: holder-safe
  call: '0x2cf13b8b1467ce1a651767dcd498c607955a7387'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d101a6ca0a3237cd064844998889fec4fc1014a'
  is: '6990574093'
  says: the Safe 0x9d101a6c holds all but 1 unit of the supply
  for:
  - evidence-2
  - whose
- id: safe-not-admin
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '0'
  - '0x9d101a6ca0a3237cd064844998889fec4fc1014a'
  is:
  - 'false'
  - '0'
  says: the holder Safe is not the access manager's admin
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cf13b8b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says ''whose funds not established'', but it can be established as users: one
    LP, the 2-of-4 Safe 0x9d101a6ca0a3237cd064844998889fec4fc1014a, holds 6,990.574093 of the 6,990.574094 eUSDBLIJr
    in supply (7,071.519869 of 7,071.519870 at 26,538,999), and neither it nor its owner 0x4d68cf31 holds the access
    manager''s admin role. Set value.whose: users, backed by the checks holder-safe, supply and safe-not-admin.;
    holders (evidence-2/what-2/action): the card should say that nearly all eU (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Ensuro eToken Jr Bliss proxy of the removed EToken implementation). permit
    (ECDSA == owner, no ERC-1271) beside approve; access manager public for both. 6,990.57 eUSDBLIJr, all but 0.000001
    held by a 2-of-4 Safe (already code; not the access manager''s admin), so the notice reaches holders without
    code (users). INFORMATIONAL PQ-19, liveness. Refuter objected to whose and the holders wording; the reader applied
    the fixes with the refuter''s checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team ensuro rests on `author`: contracts/interfaces/IEToken.sol lines 7-7: * @author Ensuro"
  claims: "27fd4f016dab23949309b4105bd1c25b0a626f8c98f5fac1c4c5fa5d2617d395"
related: []
---

## What happens

Ensuro's eToken Jr Bliss lets an account approve a spender of its eUSDBLIJr by an ECDSA-signed permit that anyone can submit, or by calling approve. An account that takes real code loses permit; an EIP-7702 delegation keeps it, and approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf#code) approves only if the ECDSA-recovered address is the owner; approve does the same for the caller.
- [eToken Jr Bliss](https://etherscan.io/address/0x2cf13b8b1467ce1a651767dcd498c607955a7387#code) has 6,990.57 eUSDBLIJr in supply, all but 0.000001 held by a Safe, which has code already; any caller may use permit and approve.

## Reviewer notes

### Mechanism

The proxy 0x2cf13b8b is an AccessManagedProxy (EIP-1967 slot -> EToken 0xcd71f1e7) with the same runtime code as the eToken Sr proxy 0xa551285b. For each call it either skips the check for a pass-through selector or asks its access manager 0x367a03ac canCall(caller, this, selector) and reverts when refused (AccessManagedProxyBase lines 63-66). The manager maps permit (0xd505accf) and approve (0x095ea7b3) on this proxy to the public role, so canCall answers true with no delay for a plain address at the block. EToken inherits ERC20PermitUpgradeable.permit: it checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 64), reverts with ERC2612InvalidSigner if it is not the owner (lines 65-66) and calls _approve(owner, spender, value) (line 69). OpenZeppelin ECDSA calls the ecrecover precompile with no fixed gas amount (ECDSA.sol line 190) and reverts on the zero address, so under EIP-8151 an owner whose account has real code gets a revert; an EIP-7702 delegation still recovers. ERC20Upgradeable.approve (lines 143-145) sets the caller's allowance with no signature; approve from a plain address succeeds at the block and at block 26,538,999. The allowance matters for withdrawals a spender makes through the policy pool (EToken.withdraw spends it when caller != owner). The access manager's admin could restrict permit and approve alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares only with ECDSA.recover (line 64), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards no fixed gas amount; nothing breaks here without an account migrating.
- Ruled out: an access manager rule closing only one path: both selectors map to the public role and the target is not closed at the block.
- Ruled out: an unused address: this proxy is in use, with 6,990.574094 eUSDBLIJr in supply and 76.154138 USDC held; its implementation 0xcd71f1e7e01926cc0c3f5257f3b49a73844d48bf is removed in this review as an implementation used only behind proxies. The richer eToken Sr 0xa551285b49a29cbdbae7fc5c6a61fadc918ad224 runs the same EToken source through 0x6bf86ad735d7a4ee52c9c2a8d9e8a275e70f7895 and has its own row.
- Ruled out: conflict with filed cards: no filed card covers this address or its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
