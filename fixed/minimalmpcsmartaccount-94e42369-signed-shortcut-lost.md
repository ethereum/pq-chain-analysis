---
id: minimalmpcsmartaccount-94e42369-signed-shortcut-lost
format: 2
title: ZenX wallet key with real code loses signed operations, keeps direct calls
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the key's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94e423698711a63e27396d920d947c1c8bf57318'
  name: MinimalMPCSmartAccount
  project: zenx
  code: verified
  code_url: https://etherscan.io/address/0x0ff4054e874e42d73f15962c11441dfc9a6baee0#code
  proxy_of: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 35
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the wallet key's account moves to real code, send the wallet's calls from that key directly.
evidence_level: source
checks:
- id: project-line
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 58
  has: '@author ZenX Wallet Team'
  says: the verified source names the ZenX Wallet Team as author
  for:
  - project
  - what
- id: validate-ep
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 441
  has: _requireFromEntryPoint();
  says: validateUserOp runs only when the EntryPoint calls it
  for:
  - what
- id: validate-call
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 455
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the operation's signature
  for:
  - what
- id: validate-recover
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 949
  has: ECDSA.tryRecover(hash, userOp.signature);
  says: the operation's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: validate-owner
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 955
  has: if (recovered == mpcPublicKey) {
  says: the operation is valid as the owner's when the recovered address equals mpcPublicKey
  for:
  - evidence-1
  - justification
  - what
- id: sig-1271
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 839
  has: (recovered, err, ) = ECDSA.tryRecover(hash, signature);
  says: isValidSignature recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: sig-1271-owner
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 840
  has: recovered == mpcPublicKey
  says: it accepts when the recovered address equals mpcPublicKey
  for:
  - evidence-1
  - what
- id: oz-ecrecover
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: execute-call
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 480
  has: _requireFromEntryPointOrOwner();
  says: execute checks its caller with _requireFromEntryPointOrOwner
  for:
  - what
- id: execute-gate
  source: '0x0ff4054e874e42d73f15962c11441dfc9a6baee0'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 1084
  - 1086
  has: msg.sender != mpcPublicKey &&
  says: the caller check admits the EntryPoint, mpcPublicKey or an enabled module, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: key
  call: '0x94e423698711a63e27396d920d947c1c8bf57318'
  fn: mpcPublicKey()(address)
  is: '0x654469731F91c48750AA3b3E926329e32989ed75'
  says: the wallet's stored key at the block
  for:
  - action
  - what
  - whose
- id: key-eoa
  code: '0x654469731f91c48750aa3b3e926329e32989ed75'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: entrypoint
  call: '0x94e423698711a63e27396d920d947c1c8bf57318'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the wallet's EntryPoint is v0.6
  for:
  - evidence-2
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x94e423698711a63e27396d920d947c1c8bf57318'
  - '0'
  is: '9'
  says: 'the wallet''s EntryPoint nonce under key 0 is 9: nine user operations ran'
  for:
  - evidence-2
- id: not-paused
  call: '0x94e423698711a63e27396d920d947c1c8bf57318'
  fn: paused()(bool)
  is: 'false'
  says: the wallet is not paused
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94e423698711a63e27396d920d947c1c8bf57318'
  is: '34708377'
  says: the wallet holds 34.708377 USDT
  for:
  - evidence-2
  - whose
- id: direct-owner
  call: '0x94e423698711a63e27396d920d947c1c8bf57318'
  data: '0xb61d27f6000000000000000000000000654469731f91c48750aa3b3e926329e32989ed75000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x654469731f91c48750aa3b3e926329e32989ed75'
  is: 0x
  says: execute called directly by the key succeeds, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x94e423698711a63e27396d920d947c1c8bf57318'
  data: '0xb61d27f6000000000000000000000000654469731f91c48750aa3b3e926329e32989ed75000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x1753fe1a'
  says: the same call from another sender reverts OnlyEntryPointOrOwner
  for:
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless that account's own code vouched earlier in
    the transaction
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94e42369, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZenX smart wallet; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch. The key''s signed
    operations are recovered in ERC-4337 validation, and it still calls execute directly. It holds 34.71 USDT. The
    refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature and isValidSignature compare ecrecover with mpcPublicKey; execute accepts that key directly."
  claims: "081c03689f8a5492fbc61339c29d0bcfbfa862d4d3e734a82b600029302f0fd3"
- who: "skylenet:T-01a2a6e3-ace6-7157-9780-875fe94fa348, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignature compare ecrecover with mpcPublicKey; the key can send its own operation to EntryPoint v0.6, which takes a caller with code, and call execute directly."
  claims: "855b3faef2225c7c2bc72871bd640266bacfeea177ef5d5b69937b99e236daa0"
related: []
---

## What happens

This ZenX wallet runs user operations and approves messages signed by its stored key, recovered with ECDSA. If that key's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches. The key can also call the wallet's execute directly.

## Evidence

- In the [verified code](https://etherscan.io/address/0x0ff4054e874e42d73f15962c11441dfc9a6baee0#code), validateUserOp and isValidSignature compare an ECDSA recovery with the key; execute also admits the key as caller.
- [This wallet](https://etherscan.io/address/0x94e423698711a63e27396d920d947c1c8bf57318) holds 34.7 USDT and has run at least nine user operations; a direct execute from its key succeeds, another sender's reverts.

## Reviewer notes

### Mechanism

The proxy runs MinimalMPCSmartAccount (EIP-1967 slot). validateUserOp (lines 436-457) requires the EntryPoint (v0.6, 0x5ff137d4) as caller and calls _validateSignature (lines 940-1026), which recovers the eth-signed userOpHash with OpenZeppelin tryRecover (ecrecover with all gas) and returns 0 when it equals mpcPublicKey; otherwise only a session key passes, through the session-key validator. isValidSignature (lines 828-850) returns the ERC-1271 magic value only when tryRecover of the hash or its eth-signed form equals mpcPublicKey. The key can send its own operation to the EntryPoint, so its wallet runs first and vouches; a counterparty's isValidSignature call needs the key's wallet to be called first. execute and executeBatch (lines 475-509) pass _requireFromEntryPointOrOwner (lines 1081-1090), which admits msg.sender == mpcPublicKey with no signature: at the block an eth_call of execute from the key returns, while the same call from 0xbeef reverts OnlyEntryPointOrOwner (0x1753fe1a). The wallet is not paused. The key 0x654469731f91c48750aa3b3e926329e32989ed75 has no code and nonce 0 (it has never sent a transaction itself); the wallet's EntryPoint nonce is 9. A recovery module (0x6979f84c) can replace mpcPublicKey through executeRecovery (lines 609-644), which refuses a new key with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue (a key only an upgrade replaces): mpcPublicKey is replaced by executeRecovery from the recovery module, and the key keeps a direct path to execute, so this is a lost signed shortcut.
- Ruled out: an ERC-1271 or code-size branch for a key with code: _validateSignature and isValidSignature only compare ECDSA recoveries (lines 828-850, 940-1026).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSA.sol line 190).
- Ruled out: an unused address: the wallet holds 34.7 USDT and its EntryPoint nonce is 9; the factory 0x9a632c02 is its stored _factory (slot 9).
- Ruled out: a break with nobody migrating: the dossier lists no replays, the key has no code at the block, and recovery forwards all gas.
- Ruled out: session keys: a session key is recovered the same way, but its holder is not the wallet's key; the card speaks of the stored key only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
