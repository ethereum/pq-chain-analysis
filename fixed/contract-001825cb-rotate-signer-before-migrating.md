---
id: contract-001825cb-rotate-signer-before-migrating
format: 2
title: Issue and redeem stop if the signing admin's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin's account takes real code; an admin can add a new signing key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  code: bytecode
  code_url: https://etherscan.io/address/0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299#code
  proxy_of: '0xa130bba4c16498086627b078f87bd2f3bdb69237'
  copies: 4
  family: d2fa953431d8dc0476a84a284997bd9d
  upgradeable: 'yes'
  admin: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
value:
  usd: 17
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addWhitelistAdmin and sign with it before moving a signing admin's account to real
  code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa130bba4c16498086627b078f87bd2f3bdb69237'
  says: the proxy runs the code at 0xa130…9237
  for:
  - evidence-1
  - what
- id: issue-sig
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  data: '0xaceb320d00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000002a00000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410079d91efaa7ca55074617a2c255a8855bc278a3e0ca1b837f60ce000109ef8540960e193be95e38fb2f5307ca0c20108fcc420ff49e48b9a8cb11d9074deb461b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: issueRebalancingSetFromERC20 with a valid signature from a key that is not an admin reverts at the admin
    check
  for:
  - evidence-1
  - justification
  - what
- id: redeem-sig
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  data: '0xd287a1a700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000444444444444444444444444444444444444444400000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000002a00000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410079d91efaa7ca55074617a2c255a8855bc278a3e0ca1b837f60ce000109ef8540960e193be95e38fb2f5307ca0c20108fcc420ff49e48b9a8cb11d9074deb461b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: redeemRebalancingSetIntoERC20 with a valid signature from a key that is not an admin reverts at the admin
    check
  for:
  - evidence-1
  - justification
  - what
- id: addsigned-sig
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  data: '0xe94e39ee0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410079d91efaa7ca55074617a2c255a8855bc278a3e0ca1b837f60ce000109ef8540960e193be95e38fb2f5307ca0c20108fcc420ff49e48b9a8cb11d9074deb461b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: addSignedWhitelistAdmin also checks the recovered key against the admin role
  for:
  - notes
- id: prefix
  bytecode: '0xa130bba4c16498086627b078f87bd2f3bdb69237'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum signed message prefix before recovering
  for:
  - what
- id: no1271
  bytecode: '0xa130bba4c16498086627b078f87bd2f3bdb69237'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0xa130bba4c16498086627b078f87bd2f3bdb69237'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: admin
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xc9d4ea36aad6f64b5d28f85cfcf3fbcb21eb0359'
  is: true
  says: 0xc9d4…0359 holds the admin role at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-code
  code: '0xc9d4ea36aad6f64b5d28f85cfcf3fbcb21eb0359'
  is: empty
  says: that admin account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xc9d4ea36aad6f64b5d28f85cfcf3fbcb21eb0359'
  is: 0
  says: that admin account has a nonce of 0
  for:
  - evidence-2
- id: add-ok
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  data: '0x7362d9c80000000000000000000000005555555555555555555555555555555555555555'
  from: '0xc9d4ea36aad6f64b5d28f85cfcf3fbcb21eb0359'
  is: 0x
  says: the admin can add another admin by a direct call to addWhitelistAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-denied
  call: '0x001825cb0aa7ae648d51f64f7eb68f18b5c2d299'
  data: '0x7362d9c80000000000000000000000005555555555555555555555555555555555555555'
  from: '0x5555555555555555555555555555555555555556'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: addWhitelistAdmin is open to admins only
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-001825cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy issue/redeem module: whitelist-admin ECDSA signatures only, an admin can add a new key;
    PQ-17 INFORMATIONAL, candidate on bytecode with open questions. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Through the proxy, issue and redeem require an ECDSA signature from a whitelist admin with no ERC-1271 path, and a live admin can add a new key directly (add-ok and add-denied). PQ-17 INFORMATIONAL; three open questions keep it a candidate on bytecode."
  claims: "4ed6dfd4b70a04ae504e14b08df3629bd18803d0cf210b0113a52fa62915ff4e"
related: []
---

## What happens

Each issue or redeem call needs an ECDSA signature from a whitelist admin; no ERC-1271 check exists. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. An admin can add a new key by a direct call.

## Evidence

- The [code](https://etherscan.io/address/0xa130bba4c16498086627b078f87bd2f3bdb69237#code) behind the proxy rejects an issue or redeem signed by a key that is not an admin.
- An [admin](https://etherscan.io/address/0xc9d4ea36aad6f64b5d28f85cfcf3fbcb21eb0359) with no code and a nonce of 0 can add a new admin by a direct call.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0xa130…9237. issueRebalancingSetFromERC20 and redeemRebalancingSetIntoERC20 take a nonce and a 65-byte signature. Each is non-reentrant, refuses a nonce already used (separate mappings for issue and redeem), hashes the call's parameters with address(this) under the Ethereum signed message prefix, recovers the signer with the OpenZeppelin 2.x ECDSA pattern (s and v checks, then the precompile with all gas forwarded), requires a non-zero signer, and requires that signer to hold the WhitelistAdmin role. A valid signature from a random key reverts with 'signer is not an admin' on both functions at the block. addSignedWhitelisted and addSignedWhitelistAdmin follow the same admin check. Admins are a role mapping; addWhitelistAdmin lets any admin add another by a direct call, and renounceWhitelistAdmin lets an admin leave. 0xc9d4…0359 holds the role, has no code and a nonce of 0. The proxy is EIP-1967 with an admin contract, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the code, and the revert reason comes straight after recovery.
- Ruled out: a direct path for issue or redeem without a signature: the dispatcher has no other issue or redeem function; only the two addSigned functions have direct counterparts (addWhitelisted, addWhitelistAdmin).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas to the precompile, so nothing breaks with nobody migrating.
- Ruled out: the 2020 transaction 0x8a205de7380772f53a082e97cf6b609c20241b0077992820cffed75ab463c975 that recovered a signer here failed (status 0); it is not cited.
- Ruled out: a pause: no pause function is in the dispatcher.
- Ruled out: other addresses the study counts as running this code are not judged here.

### Questions

- Whose money depends on this path: the address holds about 17 USD in USDC, and the issue and redeem calls move callers' tokens through other contracts; is it users' or the operator's?
- Does the external issuance module this contract calls still process issue and redeem at the block, or is the path dormant there?
- Which keys hold the admin role besides 0xc9d4…0359? Only WhitelistAdminAdded and WhitelistAdminRemoved logs show the full set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
