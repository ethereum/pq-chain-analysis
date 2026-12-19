---
id: contract-a4278af4-rotate-signer-before-migrating
format: 2
title: MetaWealth whitelist check fails if its verifier key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier key moves to real code, and the admins can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4278af4fc6bf6469eb480f675379f7ea1768cea#code
  proxy_of: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf696f71be0faebd107f12757d85e38ed4bc720de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist verifier key with setWhitelistVerifier before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: name()(string)
  is: MetaWealth Moderator
  says: the proxy's code names itself MetaWealth Moderator
  for:
  - what
- id: recover
  bytecode: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  has: 60995460975491926000929116906115c19088888887611ba0565b6001600160a01b03161490504287
  says: the digest uses the domain separator in slot 0x97, and the recovered address is compared with the verifier
    in slot 0x99
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  storage: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  slot: '0x99'
  is: '0x000000000000000000000000621d0d25f7371fa97d34d84464fc4ca68d249d46'
  says: the verifier key is set at the block
  for:
  - what
- id: vcode
  code: '0x621d0d25f7371fa97d34d84464fc4ca68d249d46'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: now-false
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  data: '0xc7c2e47f00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b8a424ea1353312a709237c1964f7770792797c21d30a4948550617ce72ac1e0e52a830f43d2b40c3cff8291965a94a700a7fe548694427aa50ad5395942c1501'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a valid signature by a key other than the verifier is refused
  for:
  - evidence-1
  - what
- id: override-true
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  data: '0xc7c2e47f00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b8a424ea1353312a709237c1964f7770792797c21d30a4948550617ce72ac1e0e52a830f43d2b40c3cff8291965a94a700a7fe548694427aa50ad5395942c1501'
  override:
    '0xa4278af4fc6bf6469eb480f675379f7ea1768cea':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000099': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same signature is accepted once slot 0x99 holds its signer: the check compares the recovered address
    with that slot'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: setter-sel
  selector: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  fn: setWhitelistVerifier(address)
  says: the implementation has setWhitelistVerifier
  for:
  - action
- id: setter-guard
  bytecode: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  has: 5b6112af6000805160206127e583398151915233610ebf565b
  says: setWhitelistVerifier first checks that the caller holds the role stored at code offset 0x27e5 (ADMIN_ROLE)
  for:
  - evidence-2
  - what
- id: adminrole
  bytecode: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  has: df8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42
  says: the role constant is keccak256 of ADMIN_ROLE
  for:
  - notes
- id: setter-store
  bytecode: '0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca'
  has: 609980546001600160a01b0319166001600160a01b0392909216919091179055
  says: setWhitelistVerifier writes the new key into slot 0x99
  for:
  - action
  - justification
  - what
- id: nonadmin-reverts
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: setWhitelistVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Resctricted to Admins
  says: an account without the admin role cannot replace the verifier
  for:
  - evidence-2
- id: superadmin
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  is: true
  says: 0x382ef3fb holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: roleadmin
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers ADMIN_ROLE
  for:
  - evidence-2
- id: grant
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: grantRole(bytes32,address)()
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  from: '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  is: []
  says: 0x382ef3fb can grant itself ADMIN_ROLE
  for:
  - evidence-2
- id: setter-ok
  call: '0xa4278af4fc6bf6469eb480f675379f7ea1768cea'
  fn: setWhitelistVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  override:
    '0xa4278af4fc6bf6469eb480f675379f7ea1768cea':
      stateDiff:
        '0x1e3cf73c6fa6d833064806bb0be6f370c224fff4a64294257b2a0a8ba12896df': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: []
  says: once 0x382ef3fb holds ADMIN_ROLE (its role slot set to 1), setWhitelistVerifier from it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: snonce
  nonce: '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  is: 33
  says: 'the top admin key has sent 33 transactions: it is live'
  for:
  - evidence-2
- id: pa-owner
  call: '0xf696f71be0faebd107f12757d85e38ed4bc720de'
  fn: owner()(address)
  is: '0x382ef3fb214c430fa642e104402c85781c21d0cf'
  says: the same key owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a4278af4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (callers and key holder not established): MetaWealth Moderator proxy
    whitelist check accepts the verifier key in slot 0x99; admins can setWhitelistVerifier. Holds nothing. LOW ->
    INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the bytecode or the node at the block; the verifier check, the admin setter and the rating hold."
  claims: "8a6c0bf8f345b3bb630ffb9deb28972005d809f8c5a82e96115d56f1937b6f24"
related: []
---

## What happens

This MetaWealth Moderator accepts an account as whitelisted when a stored verifier key has signed for it with ECDSA. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. Admins can set a new key first.

## Evidence

- The [implementation code](https://etherscan.io/address/0x395206ae0ce607f9e4ce1e8e305ba1a364ed99ca#code) recovers the signer with ECDSA and compares it with the stored verifier; another key's signature returns false.
- The [top admin](https://etherscan.io/address/0x382ef3fb214c430fa642e104402c85781c21d0cf) can grant itself the admin role, which may replace the verifier key.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified MetaWealth Moderator implementation 0x395206ae (EIP-1967 slot); its own storage holds a domain separator (slot 0x97, equal to DOMAIN_SEPARATOR()) and the verifier key 0x621d0d25 (slot 0x99, an account with no code and nonce 0). Function 0xc7c2e47f (account, address, uint256, v, r, s), a view, returns true for a non-blacklisted account when the verifier is unset; otherwise it builds an EIP-712 digest from type hash 0x949bed59 and the three first arguments under the stored domain separator, recovers the signer through the ecrecover precompile with all remaining gas (OpenZeppelin ECDSA, which reverts on a zero result), compares it with slot 0x99, and also requires the third argument to be above the block timestamp and the account not blacklisted. A test signature by a known key returns false at the block and true when slot 0x99 is overridden with that key. setWhitelistVerifier (0xa1d04427) requires ADMIN_ROLE and writes slot 0x99. ADMIN_ROLE's admin role is DEFAULT_ADMIN_ROLE, held by 0x382ef3fb, an account with no code and nonce 33, which also owns the ProxyAdmin 0xf696f71b; a grantRole of ADMIN_ROLE from it succeeds in a call, and setWhitelistVerifier from it succeeds once it holds ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the implementation has no isValidSignature selector, and the only signature path compares the recovered address with slot 0x99.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: this is the proxy, initialized with its own domain separator, verifier, treasury wallet and default currency.
- Ruled out: a closed path: the verifier is set at the block, and live admin keys can change it or the code.

### Questions

- Which contracts call this moderator's signed whitelist check (function 0xc7c2e47f), and so whose actions stop if the verifier key moves to real code? This needs logs or traces.
- Who holds the verifier key 0x621d0d25f7371fa97d34d84464fc4ca68d249d46 (the team or a third-party service)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
