---
id: minimalmpcsmartaccount-bcdccfa1-signed-shortcut-lost
format: 2
title: Smart account loses signed operations if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the key's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcdccfa13c44c7c31f837cd5957540add2ffd8ee'
  name: MinimalMPCSmartAccount
  project: zenx-wallet
  code: verified
  code_url: https://etherscan.io/address/0x0ff4054e874e42d73f15962c11441dfc9a6baee0#code
  proxy_of: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  copies: 10
  family: 86c3174ebaca64f5bace99e7587770a4
  upgradeable: 'yes'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the owner key an EOA or an EIP-7702 delegation; after giving it real code, act through direct calls
  from it.
evidence_level: source
checks:
- id: impl
  storage: '0xbcdccfa13c44c7c31f837cd5957540add2ffd8ee'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000ff4054e874e42d73f15962c11441dfc9a6baee0'
  says: the proxy runs the MinimalMPCSmartAccount implementation
  for:
  - notes
- id: owner
  call: '0xbcdccfa13c44c7c31f837cd5957540add2ffd8ee'
  fn: mpcPublicKey()(address)
  is: '0xF975E335D51d1Ce59Dc30b22de3111C53975Bfc8'
  says: the stored owner key at the block
  for:
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0xf975e335d51d1ce59dc30b22de3111c53975bfc8'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - notes
- id: validate
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 949
  - 956
  has: if (recovered == mpcPublicKey) {
  says: a UserOp is valid when the ECDSA-recovered address equals the stored owner key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 839
  - 840
  has: recovered == mpcPublicKey
  says: isValidSignature recovers with ECDSA and compares with the owner key
  for:
  - action
  - what
- id: owner-direct
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 305
  has: msg.sender != mpcPublicKey
  says: owner-only functions accept a direct call from the owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 1083
  - 1086
  has: msg.sender != mpcPublicKey &&
  says: execute and executeBatch accept a direct call from the owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-doc
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 348
  has: The MPC public key that will own this account
  says: the stored key owns the account, a wallet holding its user's assets
  for:
  - whose
- id: paused
  call: '0xbcdccfa13c44c7c31f837cd5957540add2ffd8ee'
  fn: paused()(bool)
  is: false
  says: the account is not paused at the block
  for:
  - notes
- id: recovery-code
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 623
  has: if (newOwner.code.length > 0) revert InvalidNewOwner();
  says: recovery refuses a new owner with code
  for:
  - notes
- id: used
  tx: '0x2d49883d2234336faaa71213bfb8a514d5db470f000dd3a3a99913f87e1450a7'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a UserOp of this account went through the entry point
  for:
  - notes
- id: team
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 58
  has: '@author ZenX Wallet Team'
  says: the verified source names the ZenX Wallet team
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xbcdccfa13c44c7c31f837cd5957540add2ffd8ee'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcdccfa1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MinimalMPCSmartAccount (ZenX Wallet): UserOps and ERC-1271 answers accept only an ECDSA signature
    of mpcPublicKey, which has no setter; the key can still call the account directly for every action (lines 305,
    1083-1086). So PQ-19 signed-shortcut-lost, INFORMATIONAL (was LOW PQ-17). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature compares the recovered address with the owner; execute and owner functions accept the owner directly"
  claims: "c29c523b3869b5b002c5e9851dc33aed6117de0dd78c5c8e89e29852c43cbd33"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UserOps and isValidSignature compare tryRecover with mpcPublicKey (839-848, 949-956); execute and onlyOwner accept the key directly (305, 1083); key changes only by recovery (626)"
  claims: "c29c523b3869b5b002c5e9851dc33aed6117de0dd78c5c8e89e29852c43cbd33"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UserOps and isValidSignature compare tryRecover with mpcPublicKey (949-956, 839-848) with no ERC-1271 fallback; execute and onlyOwner take the key directly (305, 1083); only the recovery module replaces it (623)"
  claims: "c29c523b3869b5b002c5e9851dc33aed6117de0dd78c5c8e89e29852c43cbd33"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner key; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "b6d83e531041da84550d94575a2ffb120cf0d2a7d448fca5508e33190d4311fb"
related: []
---

## What happens

This smart account runs ERC-4337 operations and answers dapp signature checks when its stored owner key signs with ECDSA. If that key's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches. It can also call the account directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x0ff4054e874e42d73f15962c11441dfc9a6baee0#code) accepts an operation when the ECDSA-recovered address equals the stored owner key.
- [execute and the owner functions](https://etherscan.io/address/0x0ff4054e874e42d73f15962c11441dfc9a6baee0#code) also accept a direct call from the owner key's own address.

## Reviewer notes

### Mechanism

The proxy delegates to MinimalMPCSmartAccount (EIP-1967 slot read). validateUserOp (called only by the entry point 0x5ff137d4...) runs _validateSignature: tryRecover over the eth-signed userOpHash (line 949), and returns 0 when the recovered address equals mpcPublicKey (lines 955-956); otherwise a session key is checked through the session-key validator. isValidSignature (lines 839-848) recovers with ECDSA and compares with mpcPublicKey, with no ERC-1271 call to the owner. Under EIP-8151 an owner with real code recovers nothing, so owner UserOps fail validation and isValidSignature returns 0xffffffff. execute/executeBatch accept msg.sender == mpcPublicKey (lines 1083-1086) and every onlyOwner function does too (line 305), so the owner keeps every act by calling directly. At the block the owner key 0xf975e335... has no code and nonce 0 (it has only signed UserOps); the account is not paused, ownerNonce is 0, a recovery module and a session-key validator are set. The owner cannot replace its own key: only the recovery module (guardians) can, through executeRecovery, which refuses a new owner with code (line 623).

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path to the owner: neither _validateSignature nor isValidSignature asks the owner's code (lines 839-848, 949-956).
- Ruled out: a stored key rotation the holder must do first (the old root issue): the owner has no function to replace its own key, and the direct-call path keeps every act open, so this is a lost signed shortcut, not a lock.
- Ruled out: unused address: this address is initialized (mpcPublicKey set) and was called through the entry point in tx 0x2d49883d... at block 26,162,563, which recovered the stored owner key.
- Ruled out: breaks by itself: the dossier's only replay (tx 0xa71762a0...) is another account of this family (0x94e42369...), not this address; it succeeds under EIP-8151 alone and with a delegated signer, and fails only with real code at the signer. No gas constant feeds the recovery (tryRecover forwards all gas).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
