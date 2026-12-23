---
id: contract-c2bfdc83-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still approves by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  code: bytecode
  code_url: https://etherscan.io/address/0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621#code
  copies: 2
  family: 532e03e3dd3d3cb5cec9a2aa2e725d58
value:
  usd: 86
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call, not permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  says: permit rejects a signature that does not recover to the owner
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  has: 60a0016020604051602081039080840390855afa
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - what
- id: no1271
  selector: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: approve-direct
  call: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: asset
  call: '0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2bfdc83-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code; reverts and strings (INVALID_SIGNER, ZERO_ASSETS) match a Solmate ERC4626 over
    ERC20 with permit. permit (0xd505accf) builds the EIP-712 digest and calls ecrecover through a staticcall that
    forwards all gas (bytes ...855afa), then requires the recovered address to equal the owner; there is no ERC-1271
    selector. approve (0x095ea7b3) sets the same allowance from msg.sender directly. The asset is USDC. INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran correctly: permit recovers the signer with ECDSA, rejects a wrong signer, and has no ERC-1271 path, while a direct approve stays open, which is exactly PQ-19. INFORMATIONAL migration notice, liveness impact, and an action that fits."
  claims: "a20ea95d3fe03892348c04c5fa58260933dd6d061e3e04024857739c9b405fca"
related: []
---

## What happens

This USDC vault share token lets a holder approve a spender with a signed permit, recovered with ECDSA and matched against the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xc2bfdc839b1ec9e559ba01dfaeaeea76c62d6621#code) has permit, rejects a wrong signer with INVALID_SIGNER, and has a direct approve.

## Reviewer notes

### Mechanism

Unverified code; reverts and strings (INVALID_SIGNER, ZERO_ASSETS) match a Solmate ERC4626 over ERC20 with permit. permit (0xd505accf) builds the EIP-712 digest and calls ecrecover through a staticcall that forwards all gas (bytes ...855afa), then requires the recovered address to equal the owner; there is no ERC-1271 selector. approve (0x095ea7b3) sets the same allowance from msg.sender directly. The asset is USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the staticcall forwards gas() (GAS before STATICCALL).
- Ruled out: An ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: A copy of this code at one more address: it is that address's own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
