---
id: contract-1cfba778-signer-key
format: 2
title: "Bridge mints wrapped tokens on its wallet key's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key mints wrapped tokens; the bridge wallet can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d#code
  proxy_of: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2d2ebda4332b80450d3acb461879cc5964d30b25"
value:
  usd: 6
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on claims."
evidence_level: bytecode
checks:
- id: "claim-fn"
  selector: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  fn: "claim(string,uint256,address,uint256,uint8,bytes)"
  says: "the code has claim, the function the signed path enters through"
  for: [what, evidence-1]
- id: "prefix"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "7f19457468657265756d205369676e6564204d6573736167653a0a333200000000"
  says: "the claim hash is wrapped in the eth_sign message prefix before recovery"
  for: [evidence-1]
- id: "rec"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "60015afa"
  says: "the code calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "cmp"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "5b5f546001600160a01b039081169116036110e757"
  says: "the recovered address is compared with the address stored in slot 0, and a mismatch jumps to the revert"
  for: [what, evidence-1]
- id: "inv"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "5b638baa579f60e01b"
  says: "the mismatch target reverts with InvalidSignature"
  for: [evidence-1]
- id: "setter-fn"
  selector: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  fn: "setBridgeWallet(address)"
  says: "the code has setBridgeWallet"
  for: [evidence-2]
- id: "setter"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "5b81546001600160a01b038116913383900361027357"
  says: "setBridgeWallet goes on only when the caller is the address stored in slot 0, the bridge wallet"
  for: [evidence-2]
- id: "upgrade"
  bytecode: "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e"
  has: "610b775781546001600160a01b03163303610b69"
  says: "upgradeToAndCall goes on only when the caller is the stored bridge wallet"
  for: [evidence-2, admin]
- id: "wallet"
  call: "0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d"
  fn: "bridgeWallet()(address)"
  is: "0x2d2eBdA4332B80450d3aCb461879cC5964d30b25"
  says: "the stored bridge wallet at the block"
  for: [what, evidence-1, evidence-2, admin]
- id: "nonce"
  nonce: "0x2d2ebda4332b80450d3acb461879cc5964d30b25"
  is: 7
  says: "the bridge wallet key has sent transactions, so it is live"
  for: [notes]
- id: "do-upgrade"
  call: "0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d"
  data: "0x4f1ef286000000000000000000000000fb9777e2931f5d1218856f8c7f2a4576b990b42e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2d2ebda4332b80450d3acb461879cc5964d30b25"
  is: "0x"
  says: "an upgrade passes when 0x2d2e…0b25 calls it"
  for: [evidence-2, justification, action, notes, what]
- id: "do-upgrade-other"
  call: "0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d"
  data: "0x4f1ef286000000000000000000000000fb9777e2931f5d1218856f8c7f2a4576b990b42e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes, what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-1cfba778-rotate-signer-before-migrating
---

## What happens

This bridge mints wrapped tokens on a claim signed with ECDSA by one stored key, the bridge wallet. The same account releases the ETH and tokens it holds. A quantum attacker who derives that key can mint any amount and take what is held.

## Evidence

- [claim](https://etherscan.io/address/0xfb9777e2931f5d1218856f8c7f2a4576b990b42e#code) recovers the signer with ecrecover and requires the stored bridge wallet.
- The [bridge wallet](https://etherscan.io/address/0x2d2ebda4332b80450d3acb461879cc5964d30b25) can upgrade the code and hand over to another key.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xfb9777e2. claim(string,uint256,address,uint256,uint8,bytes) hashes its arguments with the contract and chain id, recovers with ECDSA, compares with slot 0 and mints the wrapped token. releaseETH, releaseToken, setBridgeWallet and upgradeToAndCall accept only the bridge wallet as caller. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade, by that same wallet while only it has the key.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xfb9777e2931f5d1218856f8c7f2a4576b990b42e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xfb9777e2931f5d1218856f8c7f2a4576b990b42e: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $6
- Ruled out: replaying a claim: the nonce is marked as used.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
