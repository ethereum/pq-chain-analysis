---
id: contract-413d3787-signed-shortcut-lost
format: 2
title: Mysafety LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit needs the holder's ECDSA signature; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x413d3787db05039326fc906561cde4c586b4019b'
  code: bytecode
  code_url: https://etherscan.io/address/0x413d3787db05039326fc906561cde4c586b4019b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 311
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops working once their account takes real code, and that approve keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: name()(string)
  is: Mysafety LPs
  says: the LP token's name
  for:
  - what
- id: token0
  call: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the pool's first token is DAI
  for:
  - what
- id: token1
  call: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: permit-sel
  selector: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - what
- id: recover
  bytecode: '0x413d3787db05039326fc906561cde4c586b4019b'
  has: 6020604051602081039080840390855afa1580156126f7573d6000803e3d6000fd5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561276b57508873ffff
  says: permit calls the ecrecover precompile with all gas and requires the result to be non-zero and equal to the
    owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-permit
  call: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0f3938b4c76e817e7a60985ec55055c9400294fd'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Mysafety: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the holder reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x413d3787db05039326fc906561cde4c586b4019b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x413d3787db05039326fc906561cde4c586b4019b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve
  call: '0x413d3787db05039326fc906561cde4c586b4019b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0f3938b4c76e817e7a60985ec55055c9400294fd'
  is: true
  says: a holder can approve by a direct call, without a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-413d3787, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Mysafety DAI/USDT LP token whose permit accepts only an ECDSA signature from the
    owner named, beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal owner (recover bytecode, bad-permit revert), no 1271 selector, and approve works by direct call: all checks ok at block"
  claims: "ae109ff24b948f1dd6154b490ecbfc3e2a4ad2a092d82cd202bcf984f8bbaae1"
related: []
---

## What happens

This DAI/USDT pool's LP token, Mysafety LPs, lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x413d3787db05039326fc906561cde4c586b4019b#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the holder.

## Reviewer notes

### Mechanism

Unverified code (14,946 bytes) with the selectors of a Uniswap V2 style pair: factory 0x0f3938b4, token0 DAI, token1 USDT, LP token named Mysafety LPs. permit (0xd505accf) hashes the EIP-712 digest, calls the ecrecover precompile (PUSH1 0x01 at 0x269b, STATICCALL at 0x26e6 with GAS, all remaining gas), and requires the result to be non-zero and equal to the owner argument (0x2704-0x276b); otherwise it reverts with 'Mysafety: INVALID_SIGNATURE'. There is no ERC-1271 selector in the code, so under EIP-8151 a holder whose account has real code cannot permit. approve (0x095ea7b3) sets the allowance for msg.sender with no signature. At the block the pair holds about 155.68 DAI and 155.79 USDT; LP supply is 155,563,491,861,039 units, 1,000 of them locked at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code; the other STATICCALLs each follow an EXTCODESIZE check and go to the pool's tokens or factory.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS, all remaining gas.
- Ruled out: a lost right: approve is open to every holder by a direct call (a call from any address returns true).
- Ruled out: an upgrade path or proxy: the code has no DELEGATECALL.
- Ruled out: other copies: the dossier lists none; the dossier counts no call to this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
