---
id: contract-06d35247-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: 'A signed shortcut is lost, no right: a holder whose account takes real code can still call approve
  itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  code: bytecode
  code_url: https://etherscan.io/address/0x06d3524777ad91702e59adf9afd44cda3856e38e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell share holders to approve spenders with approve from their own account once it takes real code; permit
  stops working for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: name()(string)
  is: OpenPosition
  says: the contract names its share token OpenPosition
  for:
  - what
- id: token0
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 of the pool is USDC
  for:
  - what
- id: token1
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pool is WETH
  for:
  - what
- id: permit-sel
  selector: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - what
- id: permit-ok
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  data: '0xd505accf000000000000000000000000d70d1547f851359f46b2f8bfe7392d6e04bc4a45000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bdf91becde009ac9b0393af9a031a420696bb020114f8873903c2c953cb7b06400a81e81309d92c3d5a6da3e544649f7db21fe0e54a4b1e0d54ba4031ac7bc236'
  is: 0x
  says: a permit that a fresh key signs with ECDSA for its own address is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bdf91becde009ac9b0393af9a031a420696bb020114f8873903c2c953cb7b06400a81e81309d92c3d5a6da3e544649f7db21fe0e54a4b1e0d54ba4031ac7bc236'
  reverts_with: 'OpenPosition: INVALID_SIGNATURE'
  says: 'the same signature naming another owner reverts: the recovered address must equal the named owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xd70D1547f851359f46B2F8BfE7392d6e04bc4A45'
  is: true
  says: a holder can approve a spender by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - evidence-1
  - what
- id: gas-forwarded
  bytecode: '0x06d3524777ad91702e59adf9afd44cda3856e38e'
  has: 855afa15
  says: the recovery call forwards all remaining gas, so no fixed amount breaks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06d35247, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDC-WETH pool with a Uniswap V2-style share token: permit recovers the holder''s
    ECDSA signature (all remaining gas, no ERC-1271 path); a holder whose account takes real code loses permit but
    keeps approve. PQ-19 migration notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate; who holds
    the shares and whether a router relies on permit stay open. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the card's signer, setter and pattern match the source and state; INFORMATIONAL migration notice"
  claims: "380f8e29b3ae26a42df9ae629f546fd86b1265eba4c8d4269942ac39587f9042"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit recovers the holder's ECDSA only (all remaining gas) beside a direct approve; no ERC-1271 selector in either bytecode encoding"
  claims: "380f8e29b3ae26a42df9ae629f546fd86b1265eba4c8d4269942ac39587f9042"
related: []
---

## What happens

This USDC-WETH pool issues share tokens whose holders approve a spender either by calling approve or by an ECDSA-signed permit. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x06d3524777ad91702e59adf9afd44cda3856e38e#code) accepts a permit when the recovered signer equals the named holder, and reverts with INVALID_SIGNATURE otherwise; it never asks the holder's account.
- The same [code](https://etherscan.io/address/0x06d3524777ad91702e59adf9afd44cda3856e38e#code) has approve, which a holder calls directly from its own account without a signature.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode and calls at the block. The contract is a Uniswap V2 style pair (token0 USDC, token1 WETH, name OpenPosition, symbol OP-V1) with extra position functions; its share token has the Uniswap V2 permit (PERMIT_TYPEHASH 0x6e71edae..., DOMAIN_SEPARATOR, nonces). permit recovers the signer with the ecrecover precompile, called with all remaining gas (GAS before STATICCALL, the one call without an EXTCODESIZE guard), and requires a nonzero recovered address equal to the owner argument, else it reverts with 'OpenPosition: INVALID_SIGNATURE'; then it sets the allowance. A permit signed by a fresh key for its own address succeeds in an eth_call at the block, and the same signature naming another owner reverts. approve(address,uint256) sets the caller's allowance directly. Neither ERC-1271 selector is in the code, so an owner whose account has real code cannot permit under EIP-8151; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the recovery call forwards GAS (bytes 855afa15 at 0x2d6b), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: no direct path: approve called from the test holder returns true at the block.
- Ruled out: unused address: the dossier counts 18 transactions calling it in the 90 days to the block; no copies run this code.

### Questions

- Which team deployed this pool (factory 0x41887d508ae4897881dec7c76b97e16e1595da8e), who holds its shares, and does any router or front end of that team rely on permit?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
