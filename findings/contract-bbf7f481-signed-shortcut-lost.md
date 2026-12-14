---
id: contract-bbf7f481-signed-shortcut-lost
format: 2
title: Hanji vault token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval by signature stops, and only for a holder whose account takes real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  project: hanji
  code: bytecode
  code_url: https://etherscan.io/address/0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2eedee16b4709ed7db68bf1810033971c1a0d41e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  fn: name()(string)
  is: Hanji Ethereum WETH/USDC/USDT Liquidity Vault Token
  says: the token names itself the Hanji Ethereum WETH/USDC/USDT liquidity vault token
  for:
  - project
  - what
- id: permit-sel
  selector: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the ERC-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  has: 6325c0072360e11b
  says: the code reverts with ERC2612InvalidSigner when the recovered address differs from the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: approve
  bytecode: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  has: 6024359033610e5056
  says: approve passes the caller as owner to the same internal approve routine permit uses
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  fn: totalSupply()(uint256)
  is: '999955450000000000000'
  says: the token's supply is 999.95545 tokens
  for:
  - evidence-2
- id: holder-bal
  call: '0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa24d2af7b9d58579225800b32111d71fb34643c9'
  is: '999955450000000000000'
  says: one account holds the whole supply
  for:
  - evidence-2
- id: holder-code
  code: '0xa24d2af7b9d58579225800b32111d71fb34643c9'
  is: empty
  says: that holder's account has no code
  for:
  - evidence-2
- id: mint-tx
  tx: '0x8117c34923928f9076a32fc4b171c6e1762769504d04d37786fa2abcbe4f4d7b'
  ok: true
  says: the transaction that minted the tokens to that holder succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbf7f481, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hanji WETH/USDC/USDT vault share token (HJLP-ETH), unverified, judged from bytecode: permit checks
    a deadline and a nonce and then only ecrecover, no ERC-1271 or pause; a holder whose account takes real code
    loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Project hanji rests on the on-chain name().
    Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: permit (0x0123) checks only deadline and nonce, ecrecover at 0x1080, ERC2612InvalidSigner unless owner; approve uses CALLER into same 0x0e50; no 1271; path live"
  claims: "a612a41562cd1815f8ba47677ec196ec4db4f1b23b0d023bdc7efa9b728badee"
related: []
---

## What happens

This vault share token sets an allowance from a holder's ECDSA-signed permit, gated only by a deadline and a nonce. The path is live; no pause or setter gates it. With no ERC-1271 check, a holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps it.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xbbf7f48145aee0a2ea348e2541aa69c6b6614d7d#code) has permit, recovers the signer with ecrecover, and reverts unless it equals the owner named in the call.
- One [account](https://etherscan.io/address/0xa24d2af7b9d58579225800b32111d71fb34643c9) without real code holds the whole supply, about 999.96 HJLP-ETH, minted to it in [this transaction](https://etherscan.io/tx/0x8117c34923928f9076a32fc4b171c6e1762769504d04d37786fa2abcbe4f4d7b).

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (selector 0xd505accf) checks the deadline against the block time, increments the owner's nonce, builds the EIP-712 digest with the ERC-2612 permit typehash, calls the ecrecover precompile with all remaining gas (PUSH1 1 GAS STATICCALL), rejects high-s values and a zero result, and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals the owner argument; on success it jumps to the internal approve routine. The permit branch makes no external call, so no pause flag or setter gates it. approve(address,uint256) calls the same internal approve routine with CALLER as owner, so a holder can set an allowance directly. The token's owner() is 0x2eedee16..., an EIP-1967 proxy (the vault); it is not involved in permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: A rated issue: the ecrecover call forwards all gas, so no fixed gas amount breaks under EIP-8151; no replay is listed for this code.
- Ruled out: Unused address: the token has a supply of 999.95545 tokens held by one account, minted at block 26,096,124.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
