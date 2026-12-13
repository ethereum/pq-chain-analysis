---
id: contract-1cfba778-rotate-signer-before-migrating
format: 2
title: Bridge wallet must set a new key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the bridge wallet's account takes real code; the wallet can still set a new key by
  a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d#code
  proxy_of: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  copies: 2
  family: aa0df4eb32f2e02d304af5c5f35c5058
  upgradeable: 'yes'
  admin: '0x2d2ebda4332b80450d3acb461879cc5964d30b25'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bridge wallet key with setBridgeWallet before moving that account to real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  fn: claim(string,uint256,address,uint256,uint8,bytes)
  says: the code has claim, the function the signed path enters through
  for:
  - what
- id: prefix
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the claim hash is wrapped in the eth_sign message prefix before recovery
  for:
  - what
- id: rec
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 5b5f546001600160a01b039081169116036110e757
  says: the recovered address is compared with the address stored in slot 0, and a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: inv
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 5b638baa579f60e01b
  says: the mismatch target reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setter-fn
  selector: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  fn: setBridgeWallet(address)
  says: the code has setBridgeWallet
  for:
  - action
  - justification
  - what
- id: setter
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 5b81546001600160a01b038116913383900361027357
  says: setBridgeWallet goes on only when the caller is the address stored in slot 0, the bridge wallet
  for:
  - action
  - justification
  - what
- id: upgrade
  bytecode: '0xfb9777e2931f5d1218856f8c7f2a4576b990b42e'
  has: 610b775781546001600160a01b03163303610b69
  says: upgradeToAndCall goes on only when the caller is the stored bridge wallet
  for:
  - admin
- id: wallet
  call: '0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d'
  fn: bridgeWallet()(address)
  is: '0x2d2eBdA4332B80450d3aCb461879cC5964d30b25'
  says: the stored bridge wallet at the block
  for:
  - action
  - admin
  - evidence-1
  - what
- id: eoa
  code: '0x2d2ebda4332b80450d3acb461879cc5964d30b25'
  is: empty
  says: the bridge wallet has no code at the block
  for:
  - evidence-1
- id: nonce
  nonce: '0x2d2ebda4332b80450d3acb461879cc5964d30b25'
  is: 7
  says: the bridge wallet key has sent transactions, so it is live
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1cfba778, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge token proxy: claims mint only on an ECDSA signature from the bridge wallet
    in slot 0, no ERC-1271 path; only that wallet can call setBridgeWallet and upgrades, by caller check, so it
    can rotate the key. INFORMATIONAL PQ-17 notice, not LOW; PQ-15 ruled out because the wallet can already void
    claims by rotating. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the bytecode walk shows the recovered signer compared with the stored bridge wallet and no ERC-1271 selector, the wallet is a live keyless-code account, and no guard at the block shuts the claim path (I probed for a pause; none exists)"
  claims: "d409f020d8e1d54334cd92bf6be3ca452c425af882158a5f9abd7f49051ccbfc"
related: []
---

## What happens

This bridge mints wrapped tokens on a claim signed with ECDSA by one stored key, the bridge wallet. If that account takes real code, claims fail until the wallet sets a new key by a direct call; an EIP-7702 delegation keeps working.

## Evidence

- The [bridge code](https://etherscan.io/address/0xfb9777e2931f5d1218856f8c7f2a4576b990b42e#code) recovers the claim signer with ECDSA and reverts unless it is the stored bridge wallet, a plain key account.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0xfb9777e2. claim(string,uint256,address,uint256,uint8,bytes) checks the nonce is unused (mapping at slot 2), hashes the arguments with the contract address and chain id, applies the eth_sign prefix, recovers with the precompile (all gas forwarded) through the OpenZeppelin ECDSA library, and compares the result with the low 160 bits of slot 0, the bridge wallet; a mismatch reverts with InvalidSignature. On a match it marks the nonce used and mints the wrapped token, deploying it first if needed. setBridgeWallet(address) requires the caller to be the stored bridge wallet and a nonzero new address, then writes slot 0. The same caller gate guards releaseETH, releaseToken and upgradeToAndCall (OnlyBridgeWallet). The bridge wallet is an account without code at the block, nonce 7. Because the gates are on the caller, not on a signature, a bridge wallet whose account takes real code can still call setBridgeWallet to install a new key; only the signed claim path stops until then.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a signature that another party already acted on: a claim signature is checked once, in the call that mints, and an unused claim can be signed again with a replaced key since its nonce is only marked on success.
- Ruled out: an unset or code-holding key: bridgeWallet() returns an account without code that has sent 7 transactions.
- Ruled out: copies: the study counts two addresses with this code, but the copies table lists neither this address nor its implementation as a runner, and the dossier names no copy; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
