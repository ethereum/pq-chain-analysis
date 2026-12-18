---
id: contract-8be18c59-signed-shortcut-lost
format: 2
title: Lever xUSDC holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  code: bytecode
  code_url: https://etherscan.io/address/0x8be18c5939fc51340357b4f68ed9f410a51bfe96#code
  copies: 2
  family: 2d68147c74de275e109f84aab68c8187
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: name()(string)
  is: Lever interest bearing USDC
  says: the token names itself Lever interest bearing USDC
  for:
  - what
- id: permit-sel
  selector: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  has: 855afa1580156118dc573d6000803e3d6000fd5b505050602060405103516001600160a01b0316896001600160a01b03161461193f57
  says: the recovery gets all remaining gas and the recovered address must equal the owner argument, else it falls
    to the revert
  for:
  - evidence-1
  - justification
  - what
- id: permit-str
  bytecode: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  has: 70494e56414c49445f5349474e4154555245
  says: the revert reason after the comparison is INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: domain
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the permit domain separator is zero at the block
  for:
  - evidence-1
- id: permit-ok
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x6f1f0e1aeb8ad2cfb2378d63a7ee1e67d7e5a0dc2191246080e224c370be4ac7'
  - '0x2c3a998f975c77f294a83a767220bd8b1178b49e03b8022d11736a0ae7384572'
  is: ''
  says: a permit the holder signed over the zero domain passes at the block
  for:
  - evidence-1
- id: permit-bad
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x000000000000000000000000000000000000beef'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x6f1f0e1aeb8ad2cfb2378d63a7ee1e67d7e5a0dc2191246080e224c370be4ac7'
  - '0x2c3a998f975c77f294a83a767220bd8b1178b49e03b8022d11736a0ae7384572'
  reverts_with: INVALID_SIGNATURE
  says: the same signature for another value does not recover the holder and is refused
  for:
  - evidence-1
- id: no-1271
  selector: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-1271-legacy
  selector: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: approve-sel
  selector: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  is: '1187216'
  says: the USDC the token holds
  for:
  - evidence-3
- id: supply
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: totalSupply()(uint256)
  is: '1187216'
  says: the xUSDC supply equals the USDC held, so the USDC backs the holders' tokens
  for:
  - evidence-3
  - whose
- id: reserve
  call: '0xa7ce6506ef87126dbd5ed88773ee07f99424f876'
  data: '0x35ea6a75000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x0000000000000000000000000000000000000000000003e80506290421341de20000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000061c9333f0000000000000000000000008be18c5939fc51340357b4f68ed9f410a51bfe96000000000000000000000000d651f59a86be0ac601295673c7485707b79c26b4000000000000000000000000083616a461960680437110f211a75fd916cdb16b0000000000000000000000000000000000000000000000000000000000000001'
  says: the pool's USDC reserve names this token, was last updated at 1640575807 (2021-12-27) and has a liquidity
    index of exactly 1e27
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: treasury
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x63743d80dcde07c615cd6d04e1359fd3c021ce33'
  says: the token's reserve treasury
  for:
  - evidence-3
  - whose
- id: treasury-bal
  call: '0x8be18c5939fc51340357b4f68ed9f410a51bfe96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63743d80dcde07c615cd6d04e1359fd3c021ce33'
  is: '1187216'
  says: the treasury holds the whole xUSDC supply
  for:
  - evidence-3
  - whose
- id: treasury-code
  code: '0x63743d80dcde07c615cd6d04e1359fd3c021ce33'
  is: empty
  says: the treasury is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8be18c59, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole xUSDC supply belongs to the token''s reserve treasury EOA 0x63743d80dcde07c615cd6d04e1359fd3c021ce33,
    so the card should say operator (the protocol treasury''s money), not users''. (the card was edited after this
    answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lever xUSDC (unverified, judged from bytecode), dormant since 2021: permit checks only ECDSA
    against the holder, no ERC-1271; approve stays open as a direct call. The reserve treasury holds the whole supply,
    so the money is the operator''s (refuter''s one objection, fixed). INFORMATIONAL PQ-19; candidate.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks only ECDSA against the holder (no 1271 selector), approve is a direct call, and the treasury holds the whole supply; re-read at the block"
  claims: "0cfd5b9c130e9f0d8a33191ce08b8abc72f198aea2f84f2dc8e5ca5b8e17b97b"
related: []
---

## What happens

Lever's xUSDC lets a holder approve a spender by permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open. Its pool last updated the USDC reserve on 2021-12-27.

## Evidence

- [permit](https://etherscan.io/address/0x8be18c5939fc51340357b4f68ed9f410a51bfe96#code) recovers the signer with ECDSA and reverts unless it is the holder; its domain separator is zero.
- [approve](https://etherscan.io/address/0x8be18c5939fc51340357b4f68ed9f410a51bfe96#code) is a direct call any holder can make without a signature.
- It holds [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x8be18c5939fc51340357b4f68ed9f410a51bfe96) equal to its supply, all held by its reserve treasury; its pool still lists it as the USDC token.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode: an Aave v2 style interest-bearing token ('Lever interest bearing USDC', xUSDC) with POOL 0xa7ce6506ef87126dbd5ed88773ee07f99424f876 and underlying USDC as immutables. permit (0xd505accf) builds the EIP-2612 digest from PERMIT_TYPEHASH 0x6e71edae..., the owner's nonce (slot 0x11 mapping) and DOMAIN_SEPARATOR (slot 0x12), calls the ecrecover precompile (address 1) with all remaining gas (GAS, STATICCALL at 0x18cb), requires the result to equal the owner argument, else reverts 'INVALID_SIGNATURE', then sets the allowance. DOMAIN_SEPARATOR is zero at the block and the code has no initialize to set it, so a permit must be signed over a zero domain; an eth_call with such a signature passes. It is the code's only recovery: the four other STATICCALLs go to contracts behind EXTCODESIZE guards (the pool, USDC balanceOf). approve (0x095ea7b3) sets the caller's allowance with no signature. The pool (a proxy) still names this address as the USDC reserve's token; the reserve's lastUpdateTimestamp is 1640575807 (2021-12-27) and its liquidity index is exactly 1e27. USDC held equals totalSupply (1,187,216 units), so the USDC backs holders' xUSDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), no constant.
- Ruled out: a closed path: permit runs at the block; a signature over the zero domain passes and the same signature with another value reverts INVALID_SIGNATURE, so no pause or expiry stops it.
- Ruled out: an implementation used only by proxies: the address has its own supply, holds USDC, and its pool lists it as the USDC reserve's token.
- Ruled out: copies: the study counts one more address with this code, 0x1d1c7e8f970a01690826e96be1c324e4f6104404 ('Lever interest bearing WETH', same pool); its state is not read here beyond its name, pool and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
