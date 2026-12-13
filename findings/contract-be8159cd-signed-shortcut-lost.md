---
id: contract-be8159cd-signed-shortcut-lost
format: 2
title: tstUSDC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4#code
  proxy_of: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf85163e86815d5b87edc124d5651f3bfd92d46c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: symbol()(string)
  is: tstUSDC
  says: the token's symbol is tstUSDC
  for:
  - what
- id: impl
  storage: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  says: the proxy runs the implementation 0x0d53c7eb
  for:
  - evidence-2
- id: permit-ok
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xcc13997df26b29efaf3ea6cbf1fb5377f74a58874f493c0e0e8d688a9edd0330'
  - '0x48ae0fa7e63e5edad69c8cd696134cc1cc7b26b250afed526ac44b5b9d90176e'
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: 'a permit signed by a fresh key and sent by an unprivileged caller passes at the block: no pause or role
    closes it'
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 2
  - 4102444800
  - 28
  - '0xcc13997df26b29efaf3ea6cbf1fb5377f74a58874f493c0e0e8d688a9edd0330'
  - '0x48ae0fa7e63e5edad69c8cd696134cc1cc7b26b250afed526ac44b5b9d90176e'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e460000000000000000000000006ecde769b96c4327ecd0c5246155b2e1504922060000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'a signature over another value reverts with ERC2612InvalidSigner(recovered, owner): ECDSA recovery compared
    with the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve from an ordinary account returns true at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: authority
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: authority()(address)
  is: '0xdF85163E86815D5B87eDc124d5651f3bfD92D46C'
  says: the token is governed by the access manager 0xdf85163e
  for:
  - admin
- id: upgrade-gated
  call: '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x068ca9d8'
  says: 'an upgrade from an unprivileged caller reverts with AccessManagedUnauthorized: the access manager decides
    who upgrades'
  for:
  - admin
- id: upgrade-role
  call: '0xdf85163e86815d5b87edc124d5651f3bfd92d46c'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4'
  - '0x4f1ef286'
  is: 1
  says: the access manager maps upgradeToAndCall on this token to role 1
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-be8159cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: tstUSDC (Taler Team Test Vault share) permit is ECDSA only, no
    ERC-1271 selector; approve stays open. Live at the block: a fresh-key permit from an unprivileged caller passes.
    LOW to INFORMATIONAL, candidate; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit by ECDSA, no 1271 selector, approve direct; step 6: live, a fresh-key permit passes at the block"
  claims: "2b990d902ff7ebb0137096506f5ba65f4cd434916fc0fecc91545a3093a93f73"
related: []
---

## What happens

This test vault's share token, tstUSDC, lets a holder grant an allowance by a signed permit, matched by ECDSA to the holder's address, or by a direct approve call. Permit is open at the block. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4#code) accepts a valid signature at the block; a wrong one reverts naming the recovered signer and the owner.
- The [running code](https://etherscan.io/address/0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0#code) has no ERC-1271 selector, so an owner with real code is never asked.
- A direct [approve](https://etherscan.io/address/0xbe8159cdf0e0c271242b104ce2f80bf4b03055f4#code) from any holder returns true at the block.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x0d53c7eb (unverified). The code is an ERC-20 with ERC-2612 permit, nonces and eip712Domain, governed by an OpenZeppelin AccessManager (authority() = 0xdf85163e) and upgradeable through UUPS upgradeToAndCall, which the manager maps to role 1. permit with a valid signature from a fresh key passes at the block (empty return), and the same signature over another value reverts with ERC2612InvalidSigner(recovered, owner): the code recovers the signer by ECDSA and compares it with the owner argument. The manager maps permit to role 0 but permit is not restricted: an unprivileged caller's permit passes. Neither ERC-1271 selector appears in the code, so an owner with real code has no signed path once ecrecover returns nothing for it. approve from any address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause, role or deadline guard on permit: a permit from an unprivileged caller with a fresh key passes at the block (check permit-ok).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: this address being unused: it is initialized (name Taler Team Test Vault, symbol tstUSDC, total supply 1,000,000,000 at 8 decimals) and its vault() 0xffd0bb15 reports 10,090,934 units of USDC in totalAssets at the block.
- Ruled out: the sibling proxy 0x0f38f1ce running the same implementation is its own row and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
