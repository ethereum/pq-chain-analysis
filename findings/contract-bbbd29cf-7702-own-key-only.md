---
id: contract-bbbd29cf-7702-own-key-only
format: 2
title: Account stops acting if it takes this delegate logic as real code
status: candidate
severity: INFORMATIONAL
justification: Works while delegated; as real code its own key stops recovering and it cannot send, so it can no
  longer act.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  code: bytecode
  code_url: https://etherscan.io/address/0xbbbd29cfedb89fc583f246511b7bd6c44075c709#code
  copies: 3
  family: '0xf85efe98ae27c84c8ac0b3dfa306a530bb2480cb932863169cd1d81f8baf82f5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  is: delegation
  bytes: 23
  target: '0x4670d851672cb6e3ab4faea0a18dc08edea01d5e'
  says: the account's bytes are a 23-byte EIP-7702 delegation to 0x4670d851672cb6e3ab4faea0a18dc08edea01d5e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x4670d851672cb6e3ab4faea0a18dc08edea01d5e'
  has: 602060016080600060015afa51
  says: the delegate builds the ecrecover input and staticcalls the recovery precompile with all remaining gas
  for:
  - evidence-1
- id: compare
  bytecode: '0x4670d851672cb6e3ab4faea0a18dc08edea01d5e'
  has: 8373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146120e357
  says: after recovery the delegate masks the recovered address and another address and branches on equality
  for:
  - evidence-1
- id: no1271
  selector: '0x4670d851672cb6e3ab4faea0a18dc08edea01d5e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate's bytecode has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: sess
  storage: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  slot: '0x436d06f8e37d877c83e435e5afb9d4755a8769b3dff5b781be6975c99acd2b44'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the root slot of the account's session signer set is zero at the block
  for:
  - evidence-2
  - justification
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  is: 0
  says: the account holds 0 wei of ETH at the block
  for:
  - evidence-2
- id: own
  call: '0x9b5119d3db8110a0ecb54bae6be742be67c4f20c'
  data: '0xba61557d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004110090c3aa19f9ec3afc151c10a01e62b09ccfb03871d0890ff0c71c890511f8f4fd76f7445e6ec41ef0cee4e7a07de8685888318c10cea7b7a61576df1758a001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b5119d3db8110a0ecb54bae6be742be67c4f20c'
  override:
    '0x9b5119d3db8110a0ecb54bae6be742be67c4f20c':
      code: '0xef01004670d851672cb6e3ab4faea0a18dc08edea01d5e'
  is: 0x
  says: an address given this delegation and called with a batch signed by its own key runs the batch
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  data: '0xba61557d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a351d089a1b06cc0a2b62f77627c882434dd4c2a06f4d39a2b9e2aec79e67e2772b56facd7599df94e4a990e7f5b864946a6dc61078a15d33686cbe31719c3431c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b5119d3db8110a0ecb54bae6be742be67c4f20c'
  reverts_with: '0x1fd05a4a'
  says: a batch signed by another key reverts SessionExpired on the account
  for:
  - evidence-2
  - what
- id: selfno
  call: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b5119d3db8110a0ecb54bae6be742be67c4f20c'
  reverts_with: '0x1fd05a4a'
  says: an unsigned batch from another caller reverts SessionExpired on the account
  for:
  - what
- id: selfok
  call: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  is: 0x
  says: an unsigned batch succeeds when the account calls itself
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbbd29cf, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as candidate INFORMATIONAL PQ-20 liveness: 23-byte EIP-7702 delegation to 0x4670d851…, own-key-only
    delegate with no session signer set and no ERC-1271 path; account holds no value. Refuter agreed.'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account is a 23-byte EIP-7702 delegation to logic that recovers only its own key (no ERC-1271, empty session set, no ETH), so as real code it could no longer act; all checks re-ran ok and no other finding covers it."
  claims: "6ccd4e2ae36ff21fe15872b9b74d3b28a649fff45b963a15320f9b91f652dfd6"
related: []
---

## What happens

This account runs its delegate logic through EIP-7702, which keeps working. With no session key set, a batch needs its own signature or a self-call, and it has no ERC-1271 path. As real code its own signature recovers nothing and it cannot send transactions, so it could no longer act.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x4670d851672cb6e3ab4faea0a18dc08edea01d5e#code) recovers a signer with ECDSA, accepts the account's own key and has no ERC-1271 function.
- The [account](https://etherscan.io/address/0xbbbd29cfedb89fc583f246511b7bd6c44075c709) holds a 23-byte EIP-7702 delegation, no session signer and no ETH; a batch signed by another key reverts SessionExpired.

## Reviewer notes

### Mechanism

The address's bytes are the 23-byte EIP-7702 delegation indicator to unverified logic 0x4670d851672cb6e3ab4faea0a18dc08edea01d5e (21,604 bytes; no verified source at review; read from bytecode and a decompiler). The logic has one ecrecover call site: a STATICCALL to 0x01 forwarding all gas inside a Solady ECDSA recovery helper. executeWithSig (0xba61557d) checks processedExecution[uid], computes the EIP-712 digest for domain MinimalAccount/1 at address(this), recovers the signer, and if the recovered address is not address(this) validates it against the stored session-key set (sessionIds, expiry, policies), reverting SessionExpired (0x1fd05a4a) when no valid session exists; a signer equal to address(this) runs the calls. execute (0x3f707e6b) runs for address(this) or a stored session signer. The bytecode has no isValidSignature selector (0x1626ba7e). At the block the account's session signer set is empty (the AddressSet root slot is zero), so only the account's own signature or a self-call can run a batch. As real code, EIP-8151 makes ecrecover return nothing for the account address and EIP-3607 stops it sending transactions, so with no session key set it could no longer act; the delegation itself still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the delegate's bytecode has no isValidSignature selector 0x1626ba7e (check no1271).
- Ruled out: a stored key to rotate: the delegate validates a non-own signer against a stored session and a batch signed by another key reverts SessionExpired (check other), while the account's session signer set is empty at the block (check sess).
- Ruled out: a signed shortcut beside a direct call: the unsigned execute succeeds only for the account itself (checks selfok, selfno), and an account with real code cannot send transactions.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (check recover).
- Ruled out: the delegation itself breaking: EIP-8151 still recovers an EIP-7702 delegation (check eip).
- Ruled out: value at stake: the account holds 0 wei ETH at the block (check ethbal).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 3, every account on the delegate at block 26,438,999 (#3670).
