---
id: contract-ed525ab1-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xb365d1c574f18a84d4c49c2bdb48d0da299624c6#code
  proxy_of: null
  copies: 26
  family: '0x5c5a56071823a0f04ccf82fc7d29474877dbb839e014f9613e352957f4407d22'
  upgradeable: null
  admin: null
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  is: delegation
  target: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  says: the account's code is an EIP-7702 delegation to 0xb365d1c5
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  is: '1849674600000000'
  says: the account holds 0.0018 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  data: '0x1626ba7e9208999ef40e59a1831641a4d47afe7cede3fa266212df0d4a1c1c64660ab054000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413dfd77330cdf5203c5232d3ee715f4788cfe49652b89943fffecf00512f3599f549f9f2d0d040f2d7ebf6c10ed6cac55a37bbf867692fb10ad7eb52bdba2f0411c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  data: '0x1626ba7e9208999ef40e59a1831641a4d47afe7cede3fa266212df0d4a1c1c64660ab05400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b5ec8587e153db8ca80489fcb6cc1a7a612949092100331f2228524ba18d22f04a2159767d769a1458c656c166900013bb71d5004c239e57c553ddeae77e1ddd1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x2adbc5373e1d5d70129d42c88bb7a59d274aa57815ce4559b4e1d9f52f485b82'
  ok: false
  says: the transaction that carried the account's authorization; it reverted, and the authorization still applied
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: mod1
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000dead'
  - '0x'
  is: false
  says: no ERC-7579 validator module is installed
  for:
  - notes
- id: mod2
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 2
  - '0x000000000000000000000000000000000000dead'
  - '0x'
  is: false
  says: no ERC-7579 executor module is installed
  for:
  - notes
- id: mod3
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 3
  - '0x000000000000000000000000000000000000dead'
  - '0x'
  is: false
  says: no ERC-7579 fallback module is installed
  for:
  - notes
- id: mod4
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 4
  - '0x000000000000000000000000000000000000dead'
  - '0x'
  is: false
  says: no ERC-7579 hook module is installed
  for:
  - notes
- id: ep
  call: '0xed525ab1dabd8702b3934fe76d475a4ef483c180'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account's entry point is the canonical ERC-4337 v0.7 EntryPoint
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; mod1-mod4 show no module installed and entryPoint is v0.7; deleg, nonce 1, 0.0018 ETH hold"
  claims: "072517a749d866e19c2b5eb2c37aaee23529f782ab1ddc947df61580bee7568d"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0xed525ab1dabd8702b3934fe76d475a4ef483c180)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x2adbc5373e1d5d70129d42c88bb7a59d274aa57815ce4559b4e1d9f52f485b82) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xb365d1c574f18a84d4c49c2bdb48d0da299624c6#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xed525ab1dabd8702b3934fe76d475a4ef483c180) delegates to this code, has nonce 1 and holds 0.0018 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xb365d1c574f18a84d4c49c2bdb48d0da299624c6 (unverified). From the decompiled code: an ERC-7579 modular account: execute (0xe9ae5c53) and the module functions (installModule 0x9517e29f, uninstallModule 0xa71763a8) answer only the account itself or EntryPoint 0.8; executeFromExecutor (0xd691c964) answers an installed executor module; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0xb365d1c574f18a84d4c49c2bdb48d0da299624c6; type-4 authorizations since 2026-10-20 show 9 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x2adbc5373e1d5d70129d42c88bb7a59d274aa57815ce4559b4e1d9f52f485b82: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: modules. No validator, executor, fallback or hook module is installed on this account at the block (mod1-mod4): executeFromExecutor has no registered executor to answer it, and installModule itself answers only the account or the EntryPoint.
- Ruled out: other entry points. execute and installModule/uninstallModule answer only the account itself or the EntryPoint (ep), whose own validation recovers the account's own key before it ever calls back in; no other function moves value.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 81 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): no modules are installed, and the EntryPoint's own authority rests on the account's own signature.
- 2026-12-24: copies 2 -> 26, every account on the delegate at block 26,590,000 (#3670).
