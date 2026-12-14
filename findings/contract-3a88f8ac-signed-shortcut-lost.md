---
id: contract-3a88f8ac-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code can no longer sign WHD permits
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code loses only the signed permit and still
  calls approve.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a88f8ac4f965636670f86436b95f2f210ab4e12#code
  proxy_of: '0x5e60cbf0ec4d7fe94433f99ba9b4e3fdd549b7b3'
  copies: 3
  family: 4a068684a070a1179ab5d0de89c7cd1d
  upgradeable: 'yes'
  admin: '0x30bdfd3bc50b415c2223bdac0baf5c8d6c7aa47c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that approve still works from the holder's
  own account.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0e847da3d391511aff06b31c68d5c184f87273cf71e1a410523f000cc5217fa403c22efab04df1ff692b4a00a6528c915b4a421cef0c4069f6d57362b7b1c2e4'
  is: 0x
  says: a permit signed with ECDSA by a key for its own address is accepted at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  data: '0xd505accf00000000000000000000000030bdfd3bc50b415c2223bdac0baf5c8d6c7aa47c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0e847da3d391511aff06b31c68d5c184f87273cf71e1a410523f000cc5217fa403c22efab04df1ff692b4a00a6528c915b4a421cef0c4069f6d57362b7b1c2e4'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts ERC2612InvalidSigner: the recovered address must equal owner'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: approve sets an allowance by a direct call from the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5e60cbf0ec4d7fe94433f99ba9b4e3fdd549b7b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: impl
  storage: '0x3a88f8ac4f965636670f86436b95f2f210ab4e12'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5e60cbf0ec4d7fe94433f99ba9b4e3fdd549b7b3'
  says: the proxy runs implementation 0x5e60cbf0ec4d7fe94433f99ba9b4e3fdd549b7b3
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a88f8ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WHD token proxy (implementation 0x5e60…b7b3, unverified, OpenZeppelin 5 ERC20Permit): permit
    accepts only the holder''s ECDSA signature, no ERC-1271; direct approve works; live (not paused). PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate (bytecode). Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit needs the owner's own ECDSA signature, no-1271 shows no isValidSignature, approve-ok shows approve remains; paused() false, path live"
  claims: "18162d0263e6e31deeb933901c504a376d5fd0f0da2d8824901ddb962251c939"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit accepts only the holder's ECDSA signature (ERC2612InvalidSigner otherwise), approve works directly, and the token is not paused"
  claims: "18162d0263e6e31deeb933901c504a376d5fd0f0da2d8824901ddb962251c939"
related: []
---

## What happens

The World Harmony Development (WHD) token lets a holder approve a spender with a permit signed by its ECDSA key, or by calling approve directly. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3a88f8ac4f965636670f86436b95f2f210ab4e12#code) accepts the holder's own ECDSA signature, refuses it for another holder, and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x3a88f8ac4f965636670f86436b95f2f210ab4e12#code) sets an allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (implementation slot = 0x5e60cbf0…b7b3, unverified, UUPS, UPGRADE_INTERFACE_VERSION 5.0.0). permit (d505accf, handler 0x1d87): reverts ERC2612ExpiredSignature (0x313c8981<<1) past the deadline; takes the nonce from the ERC-7201 Nonces slot 0x5ab42ced…bb00 and increments it; hashes PERMIT_TYPEHASH 0x6e71edae…; builds the EIP-712 digest (0x2cb6); recovers with ECDSA (0x2ce2, STATICCALL to the precompile forwarding GAS); reverts ERC2612InvalidSigner (0x25c00723<<1) unless the recovered address equals owner; then calls _approve(owner, spender, value) at 0x2136. approve (095ea7b3, handler 0x0c54) calls the same 0x2136 with CALLER. 0x2136 calls 0x327b, which checks only zero owner (ERC20InvalidApprover) and zero spender (ERC20InvalidSpender) and writes the allowance: no pause or whitelist guard on either path. This is OpenZeppelin 5 ERC20PermitUpgradeable. The recovery helper is reached only from permit. Simulated at block 26,438,999: a permit signed by a throwaway key for its own address passes; the same signature for another owner reverts ERC2612InvalidSigner; approve from the throwaway address returns true. So the signed path is live at the block, not dormant.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature(bytes32,bytes) selector, and permit compares the recovered address with owner only.
- Ruled out: a fixed gas amount: the only recovery STATICCALL forwards GAS, so the higher EIP-8151 price is paid from the sender's gas.
- Ruled out: a closed or paused path: the permit simulation passes at the block; paused() is false and permit does not read it.
- Ruled out: an unused implementation: this address is the proxy users call (89 transactions in the 90 days to the block); the implementation behind it is a separate address.
- Ruled out: a rechecked signature: a permit takes effect when submitted; nothing checks it again later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
