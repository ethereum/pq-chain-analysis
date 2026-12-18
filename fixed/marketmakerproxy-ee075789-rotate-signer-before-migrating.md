---
id: marketmakerproxy-ee075789-rotate-signer-before-migrating
format: 2
title: Market maker wallet's signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves to real code; the operator can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  name: MarketMakerProxy
  code: verified
  code_url: https://etherscan.io/address/0xee075789e74604495c31b2ec99368e4a4c5c41c7#code
  copies: 2
  family: 46f776ae36dfdacf81fcd1e63b8a961f
  admin: '0x8d7a2ab482eb5abf4240201ff0c7c2851d9e0811'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  file: MarketMakerProxy.sol
  line: 1085
  has: return ecrecover(
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  file: MarketMakerProxy.sol
  line: 1076
  has: SIGNER == ecrecoverAddress(orderHash, signature)
  says: isValidSignature requires the recovered address to equal the stored SIGNER
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  file: MarketMakerProxy.sol
  lines:
  - 1050
  - 1052
  has: function setSigner(address _signer) public onlyOperator {
  says: the operator can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  file: MarketMakerProxy.sol
  line: 1070
  has: function withdraw(address token, address to, uint256 amount) public onlyOperator {
  says: 'only the operator can withdraw the tokens the contract holds: the funds are the market maker''s own'
  for:
  - whose
- id: signer
  storage: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  slot: '0x3'
  is: '0x000000000000000000000000a0a73a67a0f05467132b7b4a0c0ea329c8801fea'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: operator
  call: '0xee075789e74604495c31b2ec99368e4a4c5c41c7'
  fn: operator()(address)
  is: '0xeaad3c58e36f10069fb37b2966de7ab9f339877c'
  says: the operator that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: opcode
  code: '0xeaad3c58e36f10069fb37b2966de7ab9f339877c'
  is: empty
  says: the operator is an account without code
  for:
  - evidence-2
- id: sigcode
  code: '0xa0a73a67a0f05467132b7b4a0c0ea329c8801fea'
  is: empty
  says: the stored signer is an account without code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee075789, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarketMakerProxy (verified): isValidSignature accepts a trade only if ECDSA recovers the stored
    signer; the live operator replaces it with setSigner. Idle since 2020, not closed. PQ-17, confirmed; whose =
    operator. INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (MarketMakerProxy.sol:1074-1080) requires ecrecover to equal SIGNER; setSigner (1050) is onlyOperator, operator 0xeaad3c58 has no code and nonce 538"
  claims: "584d720074928ee30989ea251d21ea98f8722ee93d5b64f8155f505770a7698a"
related: []
---

## What happens

This market maker wallet approves trades only when one stored signer key signs them with ECDSA. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xee075789e74604495c31b2ec99368e4a4c5c41c7#code) requires the ECDSA-recovered address to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xee075789e74604495c31b2ec99368e4a4c5c41c7#code) lets the operator, an account without code, replace the signer.

## Reviewer notes

### Mechanism

isValidSignature (lines 1074-1080) is the wallet-signature callback a 0x-style exchange calls for orders whose maker is this contract. It decodes v, r, s, a user address and a fee factor from the signature (decodeMmSignature), recovers with ecrecover over an Ethereum signed message of the order hash, user and fee factor (lines 1082-1095), and requires the result to equal SIGNER (storage slot 3, 0xa0a73a67a0f05467132b7b4a0c0ea329c8801fea at the block, an account without code). setSigner (lines 1050-1052) is onlyOperator; the operator at the block is 0xeaad3c58e36f10069fb37b2966de7ab9f339877c, an account without code with nonce 538. The owner (0x8d7a2ab482eb5abf4240201ff0c7c2851d9e0811, no code) can replace the operator with setOperator (lines 47-52). The recovered signer appeared in 19,409 recoveries between blocks 9,786,827 and 10,821,120; no transaction called the address in the 90 days to the block, so the signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has only the ecrecover comparison (lines 1074-1080).
- Ruled out: an unset signer: slot 3 holds 0xa0a73a67a0f05467132b7b4a0c0ea329c8801fea at the block, and that account has no code.
- Ruled out: a direct path: the contract has no arbitrary-call function, so it cannot pre-sign orders or approve a validator on the exchange; its only functions are setSigner, setAllowance, closeAllowance, withdraw and isValidSignature.
- Ruled out: a gas fault: Solidity 0.5 ecrecover forwards all available gas to the precompile, so the change breaks nothing here by itself.
- Ruled out: a closed path: the operator can still set a signer and allowances, so the path is dormant, not closed for good.
- Ruled out: a proxy: the address runs its own verified code (not a proxy); one other address runs the same code and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
