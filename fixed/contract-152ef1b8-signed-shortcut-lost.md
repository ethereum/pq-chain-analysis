---
id: contract-152ef1b8-signed-shortcut-lost
format: 2
title: PHIDE token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit needs the holder's ECDSA signature; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  code: bytecode
  code_url: https://etherscan.io/address/0x152ef1b8c008e361f517c161ec7a0a177cfec612#code
  copies: 2
  family: 57134e400cca37a1e0e8cdbc6254fef2
  admin: '0xaba8d7fcd7ab25da39c6be79e45ff3eb6027a05e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that approve keeps working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - what
- id: recover
  bytecode: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  has: 60208060808960015afa90853d51036104d957
  says: permit calls the ecrecover precompile with all gas and jumps to the InvalidPermit revert when the result
    differs from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-permit
  call: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaba8d7fcd7ab25da39c6be79e45ff3eb6027a05e'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: a permit whose signature does not recover the holder reverts with InvalidPermit
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: approve
  call: '0x152ef1b8c008e361f517c161ec7a0a177cfec612'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xaba8d7fcd7ab25da39c6be79e45ff3eb6027a05e'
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
- who: r-152ef1b8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The unverified PHIDE token: permit accepts only an ECDSA signature from the holder, beside a
    direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Its sibling DEPHI token 0x25a77a65
    runs related code and is listed on the task. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the owner via one ecrecover STATICCALL and reverts InvalidPermit (bytecode and bad-permit call), no 1271 selector, direct approve returns true"
  claims: "5df986fb26e26150449dc0b2ef2349fd94125cf0bb1f75204d9cb7be8337cf34"
related: []
---

## What happens

The PHIDE token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x152ef1b8c008e361f517c161ec7a0a177cfec612#code) recovers the permit signer with ecrecover and reverts with InvalidPermit unless it is the holder.

## Reviewer notes

### Mechanism

Unverified code (4,514 bytes) with Solady-style ERC20 selectors. permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (STATICCALL at 0x491, address 1, GAS), compares the returned address with the owner argument and jumps to 0x4d9, which reverts with InvalidPermit (0xddafbaef), when they differ. There is one STATICCALL in the code and no ERC-1271 selector, so a holder whose account has real code cannot permit under EIP-8151. approve (0x095ea7b3) sets the allowance for msg.sender with no signature. At the block the PoolManager of Uniswap v4 holds about 999,996,767 of the 1,000,000,000 PHIDE; the rest is with buyers (the owner holds about 143.5).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector isValidSignature(bytes32,bytes) is absent and the code has one STATICCALL, the recovery; the one EXTCODESIZE guards the external call to the router in swapExactTokensForTokens.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes GAS, all remaining gas.
- Ruled out: a lost right: approve is open to every holder by a direct call (a call from the owner returns true).
- Ruled out: a retired copy: the family's other address is DEPHI, another token by the same owner with its own supply; this address is PHIDE, with its own pool liquidity, so it is its own token. The dossier counts no call to it in the 90 days to the block.
- Ruled out: Permit2: allowance to Permit2 reads as infinite (Solady's fixed Permit2 allowance), a second signed path that Permit2 itself checks, not this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
