---
id: contract-839171b4-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the verify key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verify key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  code: bytecode
  code_url: https://etherscan.io/address/0x839171b4d097580800b6e00c2af1d394f1e23604#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f6a9f20a20f8fc678683f175e88b0a7d7c63d50'
value:
  usd: 20
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new verify key with changeVerifyAddress before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  has: 6001868285856040515f81526020016040526040516117cf949392919061306c565b6020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with hash, v, r, s and forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  has: 60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166115ce828561179a565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address stored in slot 1 (the verify address)
  for:
  - evidence-1
  - justification
  - what
- id: wd
  bytecode: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  has: 868661157c565b61100a
  says: withdraw calls the signature check and continues to the payout only when it returns true
  for:
  - evidence-1
  - what
- id: verify
  call: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  fn: verifyAddress()(address)
  is: '0x1fc58d71fc672227d4aeca7576f5f94371748234'
  says: the verify address is set at the block
  for:
  - evidence-1
  - what
- id: verify-code
  code: '0x1fc58d71fc672227d4aeca7576f5f94371748234'
  is: empty
  says: the verify key's account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  has: 5b8060015f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: after the owner check, changeVerifyAddress writes the new address into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setter
  selector: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  fn: changeVerifyAddress(address)
  says: the contract has a changeVerifyAddress function
  for:
  - action
  - evidence-2
- id: owner
  call: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  fn: owner()(address)
  is: '0x3f6a9f20a20f8fc678683f175e88b0a7d7c63d50'
  says: the owner is set to a non-zero address at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x3f6a9f20a20f8fc678683f175e88b0a7d7c63d50'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: open
  call: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  fn: maxTimestamp()(uint256)
  is: '18446744073709551615'
  says: 'the owner has not closed the contract: its end time is the largest 64-bit value'
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x839171b4d097580800b6e00c2af1d394f1e23604'
  is: '20000000'
  says: the contract holds 20 USDT
  for:
  - what
- id: no1271
  bytecode: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: deposits
  storage: '0x839171b4d097580800b6e00c2af1d394f1e23604'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the deposit counter reads 1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-839171b4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified withdrawal contract: withdraw pays only when ecrecover returns the verify key in slot
    1, no ERC-1271; the owner, a plain account, replaces it with changeVerifyAddress; holds 20 USDT. LOW to INFORMATIONAL
    migration notice (PQ-17), candidate (bytecode). Refuter agrees; verify_card accepted. Open: whose the 20 USDT
    is.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires the ecrecover signer to equal the verify address (ecrec, cmp, verify); the owner can changeVerifyAddress (setter, owner)"
  claims: "5d2de6dad1d333bcb3c3acc0ac5ff4d6175a718ae9d7a7deba656555bfb47636"
related: []
---

## What happens

This contract pays out a withdrawal when one stored verify key signs it with ECDSA. It is open and holds 20 USDT. If that key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x839171b4d097580800b6e00c2af1d394f1e23604#code) recovers the withdrawal signer with ecrecover and requires it to equal the stored verify address.
- The [owner](https://etherscan.io/address/0x3f6a9f20a20f8fc678683f175e88b0a7d7c63d50), an account without code, can replace the verify address with changeVerifyAddress.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. withdraw(uint128,address,address,uint128,bytes) (selector 0xd9e7c316) takes the timestamp part of the nonce (nonce / 1e12) and requires it above minTimestamp (slot 3, 2024-09-22), below maxTimestamp (slot 4, 2^64-1 at the block) and no more than 500 seconds old; requires usedNonces[nonce] unset; then calls the routine at 0x157c, which hashes the withdrawal with sha256 (precompile 2), recovers the signer with ecrecover (precompile 1, all gas forwarded, 0x17e0) and compares it with the verify address in slot 1 (low 20 bytes). On a match it marks the nonce used and pays the receiver in ETH (2,300-gas transfer) or with the token's transfer. changeVerifyAddress (0xa0d57ed4) is owner-only (slot 0) and rewrites the address in slot 1. close() lets the owner end the window by setting maxTimestamp to now. withdrawEth and withdrawToken let the owner take ETH and tokens out without a signature. hot_verify (0xdf1027e4) compares stored deposit hashes and recovers nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verify key with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the bytecode, so the recovered address is the only test.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all remaining gas (GAS opcode before STATICCALL at 0x17df), so nothing breaks with nobody migrating.
- Ruled out: a closed path: maxTimestamp is 2^64-1 and the verify address is set at the block, so new signed withdrawals can be made; the owner can close it with close() or rotate the key.
- Ruled out: a second signed function: the bytecode has one call to precompile 1, reached only from withdraw.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- Whose money is held: the 20 USDT may be a user's deposit in transit (the deposit counter in slot 2 reads 1) or the operator's own liquidity; nothing read at the block tells which.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
