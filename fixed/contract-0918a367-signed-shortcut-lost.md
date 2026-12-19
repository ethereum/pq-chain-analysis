---
id: contract-0918a367-signed-shortcut-lost
format: 2
title: Holders with real code lose permit on this LP token; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only gasless approvals stop, and only for holders who move to real code; the holder still approves
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x0918a367f09c16667687c0e59cd0c8d4132c16cc#code
  copies: 7
  family: 0ee023c6e2310ed173b22f1639a4c854
  upgradeable: 'no'
value:
  usd: 25
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP token holders to approve with a direct call instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  fn: name()(string)
  args: []
  is: OpenOcean LPs
  says: the LP token names itself OpenOcean LPs
  for:
  - what
- id: permit-sel
  selector: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - justification
  - what
- id: permit-sig
  bytecode: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  has: 4f70656e4f6365616e3a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''OpenOcean: INVALID_SIGNATURE'' of the owner check after the recovery'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-revert
  call: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'OpenOcean: INVALID_SIGNATURE'
  says: permit refuses a signature that does not recover to the owner named in the call
  for:
  - evidence-1
- id: approve
  call: '0x0918a367f09c16667687c0e59cd0c8d4132c16cc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call, without a signature
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0918a367, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenOcean LP token (Uniswap V2-style pair, unverified): permit recovers the signer with all remaining
    gas and requires it to equal the named owner (reverts ''OpenOcean: INVALID_SIGNATURE''); approve sets the same
    allowance by a direct call. No ERC-1271 path. Re-rated LOW -> INFORMATIONAL PQ-19. The two PUSH20 constants
    are ASCII text, not addresses. Confirmed on bytecode evidence and calls at the block. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE unless recovery equals the owner argument (permit-revert eth_call); approve by direct call returns true (approve check)"
  claims: "7eff7b40aeac33e003110b2cacb5e1bc094c58758d44654e391467ffd2dade97"
related: []
---

## What happens

This OpenOcean pool's LP token lets a holder approve a spender by an ECDSA signature (permit). A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0918a367f09c16667687c0e59cd0c8d4132c16cc#code): permit reverts with INVALID_SIGNATURE unless the recovered address is the owner in the call.

## Reviewer notes

### Mechanism

Unverified runtime code of a Uniswap V2 style pair (name 'OpenOcean LPs', symbol 'OpenOcean-LP', token1 WETH). permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x16be), then requires recovered != 0 and recovered == owner argument (EQ at ~0x1700), else reverts 'OpenOcean: INVALID_SIGNATURE'. On success it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly; an eth_call from an arbitrary address returns true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: ERC-1271 path: none; the only check after the recovery is equality with the owner argument, and the selector 0x1626ba7e is not called.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS opcode right before the STATICCALL), so nothing breaks without migration.
- Ruled out: not in use: the address was called once in the 90 days to the block (block 25,914,177) and holds pool reserves.
- Ruled out: address constants: the two PUSH20 values are text ('OpenOcean: FORBIDDEN' shifted, 'ds-math-...'), not addresses; source is not verified on Etherscan or Sourcify (re-checked).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
