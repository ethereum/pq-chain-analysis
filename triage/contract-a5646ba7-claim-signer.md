---
id: contract-a5646ba7-claim-signer
format: 2
title: Claim contract pays signed ETH and token claims on one forgeable ECDSA key
status: candidate
severity: MEDIUM
justification: One ECDSA key signs every claim; the fix is an upgrade by the proxy admin, one plain account.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa5646ba7f8fa7339f3de65d08d9667451abcb024#code
  proxy_of: "0x843e8d29dea53b29fb9815237579b246c887f601"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
value:
  usd: 19738
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the claim check to a post-quantum signature scheme, or move the assets out until then.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 63ce77c573
  says: the implementation has the signed claim function 0xce77c573
  for: [what]
- id: recover
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for: [what, evidence-1]
- id: cmp
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: 6008549091506001600160a01b03808316911614
  says: the recovered address is compared with the key stored in slot 8
  for: [what, evidence-1, justification]
- id: no1271
  bytecode: "0x843e8d29dea53b29fb9815237579b246c887f601"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so the signer is an ECDSA key
  for: [justification, evidence-1]
- id: signer
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  fn: signOwner_()(address)
  is: "0xb25c8c93869bef9508b83eb254763f63530c631d"
  says: the stored signing key at the block
  for: [what, notes]
- id: signer-code
  code: "0xb25c8c93869bef9508b83eb254763f63530c631d"
  is: empty
  says: the signing key is a plain account
  for: [notes]
- id: paused
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  fn: isPaused_()(bool)
  is: "false"
  says: claims are not paused
  for: [notes]
- id: tx
  tx: "0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269"
  to: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  ok: true
  says: a real signed claim paid ETH, a token and USDC to its caller
  for: [what, evidence-2]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xa5646ba7f8fa7339f3de65d08d9667451abcb024"]
  is: "1798748624830405106"
  says: the contract holds 1.80 ETH
  for: [what]
- id: pa-code
  code: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
  is: empty
  says: the proxy admin is a plain account
  for: [evidence-3, justification]
- id: upgrade-admin
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x3659cfe6000000000000000000000000843e8d29dea53b29fb9815237579b246c887f601"
  from: "0xda427b8522f319f1b56cb496466f5aa9ca6e161b"
  is: "0x"
  says: the proxy admin can upgrade the implementation at the block
  for: [action, justification, evidence-3]
- id: upgrade-other
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0x3659cfe6000000000000000000000000843e8d29dea53b29fb9815237579b246c887f601"
  from: "0x000000000000000000000000000000000000beef"
  reverts: true
  says: another account cannot upgrade
  for: [evidence-3]
- id: set-admin
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0xfe1977f9000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6"
  is: "0x"
  says: the contract's admin can replace the signing key, with another key
  for: [evidence-3]
- id: set-other
  call: "0xa5646ba7f8fa7339f3de65d08d9667451abcb024"
  data: "0xfe1977f9000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Auth failed
  says: another account cannot replace the signing key
  for: [evidence-3]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation recovers with ecrecover against slot 8, no 1271; real claim ran; proxy admin upgrade succeeds; whose kept open as a question"
  claims: "9bde229a932414272f1e13a056ef3db46be33a9e0ec955772b3d1cb585110bc3"
related:
- contract-a5646ba7-rotate-signer-before-migrating
---

## What happens

This contract pays ETH and tokens to a caller who presents a list of claims signed by one stored key, checked with ecrecover only. It holds 1.80 ETH. A quantum computer that recovers that key could sign claims in its name.

## Evidence

- The [implementation](https://etherscan.io/address/0x843e8d29dea53b29fb9815237579b246c887f601#code) recovers the claim signature with ecrecover and pays only when it equals the key in slot 8; it never asks ERC-1271.
- [A real claim](https://etherscan.io/tx/0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269) paid ETH, a token and USDC to its caller.
- The [proxy admin](https://etherscan.io/address/0xda427b8522f319f1b56cb496466f5aa9ca6e161b), a plain account, can upgrade the contract; its own admin can only swap in another signing key.

## Reviewer notes

### Mechanism

Transparent proxy of unverified implementation 0x843e…f601. claim (0xce77c573) takes a list of (token, amount) and a signature, reverts while paused, hashes the chain id, the caller and the list, wraps it as an Ethereum signed message, recovers it with ecrecover and requires the key in slot 8 (signOwner_). It then pays the caller. setSignOwner (0xfe1977f9) checks the caller against slot 0 (admin_) and writes slot 8.

### Checks

- Block 26,638,000: signOwner_ 0xb25c…631d (no code), the same key as at the 2023 claim; admin_ 0xb230…04f6 (no code, nonce 269); proxy admin 0xda42…161b (no code, nonce 23); isPaused_ false.
- upgradeTo from the proxy admin and setSignOwner from admin_ succeed as calls; from 0x…beef they revert.
- The exact digest was not rebuilt: several encodings of (chain id, caller, list) did not recover the stored key from the 2023 claim, so no forged claim was built and the card claims none.
- Team: no check names one, so project stays empty.

### Questions

- whose: no selector of the unverified implementation is a known withdrawal, and only the proxy admin's upgrade could move the balance; whose money it is stays open.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999); stays a candidate while whose is open.
