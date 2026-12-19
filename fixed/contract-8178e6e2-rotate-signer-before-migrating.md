---
id: contract-8178e6e2-rotate-signer-before-migrating
format: 2
title: Referral claims stop if the signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims fail only once the signer's account takes real code; its admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  project: boostyfi
  code: bytecode
  code_url: https://etherscan.io/address/0x8178e6e263232dcff77d9fdb4e21d82003262ac2#code
  proxy_of: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  copies: 2
  family: e1a6bb3a80e92ab2a285c3ac9f2a64ed
  upgradeable: 'yes'
value:
  usd: 30
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000848dcef2efeb5d7cba9b194281193977b4bb32d5'
  says: the proxy runs the implementation at 0x848dcef2...32d5
  for:
  - evidence-1
- id: rec
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 60ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa15801561182a
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 5b6001549091506001600160a01b03808316911614610b2457604051638baa579f60e01b815260040160405180910390fd
  says: the recovered address is compared with storage slot 1, the signer, and the call reverts with InvalidSignature
    otherwise
  for:
  - evidence-1
  - justification
  - what
- id: claimpay
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 5b335f81815260026020526040812060018701905554610b4f916001600160a01b03909116908a61116056
  says: after the match the caller's nonce is incremented and the token is transferred to the caller
  for:
  - what
- id: no1271
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setsigner
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 5b6001546040516001600160a01b038085169216907f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb905f90a350600180546001600160a01b0319166001600160a01b
  says: setSigner emits SignerUpdated and writes the new signer into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setrole
  bytecode: '0x848dcef2efeb5d7cba9b194281193977b4bb32d5'
  has: 5b5f610bc181610d28565b6001600160a01b038216610be857
  says: setSigner first checks role 0 (DEFAULT_ADMIN_ROLE) of the caller and rejects the zero address
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  fn: signer()(address)
  is: '0x24315165fBC49b7f71309bb140e8eC3fEb7E4Aa4'
  says: the stored signer
  for:
  - evidence-2
  - what
- id: eoa
  code: '0x24315165fbc49b7f71309bb140e8ec3feb7e4aa4'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
- id: admin
  call: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x24315165fBC49b7f71309bb140e8eC3fEb7E4Aa4'
  is: true
  says: the signer account holds DEFAULT_ADMIN_ROLE, which can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usdt
  call: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  fn: usdt()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the token paid out is USDT
  for:
  - what
- id: paused
  call: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  is: 29900000
  says: the contract holds 29.9 USDT
  for:
  - notes
- id: domain
  call: '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - BoostyFi Referral
  - '1'
  - 1
  - '0x8178e6e263232dcff77d9fdb4e21d82003262ac2'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it BoostyFi Referral
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8178e6e2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoostyFi Referral proxy (unverified): USDT claims need one ECDSA signature from the stored signer
    (slot 1), no ERC-1271 path; the signer (no code, live) holds DEFAULT_ADMIN_ROLE and can call setSigner. LOW
    -> INFORMATIONAL PQ-17 (migration notice, not a voucher: the admin can already void claims by pausing or blacklisting),
    a candidate on bytecode evidence. Project boostyfi rests on the on-chain eip712Domain name, checked. Holds 29.9
    USDT. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the ECDSA recovery compared with the stored signer, setSigner under DEFAULT_ADMIN_ROLE held by a live plain key, and the project named by the on-chain eip712Domain. PQ-17 INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "c39652466e957e0629b207cf980a76b72235299fe1782d0527688ca5494f0db3"
related: []
---

## What happens

This BoostyFi referral contract pays USDT to a caller whose claim is signed by one stored signer key, recovered with ECDSA. If the signer's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The admin can replace the signer.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8178e6e263232dcff77d9fdb4e21d82003262ac2#code) recovers the claim signature with ecrecover and reverts unless it equals the stored signer.
- The [signer](https://etherscan.io/address/0x24315165fbc49b7f71309bb140e8ec3feb7e4aa4) is a key with no code that also holds the admin role allowed to call setSigner.

## Reviewer notes

### Mechanism

The address is an ERC-1967 (UUPS) proxy for unverified code at 0x848dcef2...32d5, read from its bytecode. claim(uint256,uint256,bytes) (selector 0x5eddd157) checks pause, a reentrancy guard, the blacklist and a deadline, builds an EIP-712 digest (domain 'BoostyFi Referral', version 1), recovers it with OpenZeppelin ECDSA (errors ECDSAInvalidSignature and ECDSAInvalidSignatureLength present; the precompile call forwards all gas, offset 0x181b), and at offset 0xaf3 compares the result with storage slot 1 (signer()), reverting with InvalidSignature (0x8baa579f) on mismatch. On success it increments nonces[msg.sender] and transfers USDT (usdt()) to the caller. setSigner (0x6c19e783, offset 0xbb7) checks DEFAULT_ADMIN_ROLE through _checkRole, rejects zero, emits SignerUpdated and writes slot 1. At the block the signer 0x2431...4aa4 has no code and holds DEFAULT_ADMIN_ROLE; the contract is not paused and holds 29.9 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no 0x1626ba7e or 0x20c13b0b; it uses OpenZeppelin ECDSA, not SignatureChecker.
- Ruled out: a gas amount fixed in the code: the ecrecover staticcall forwards GAS.
- Ruled out: a voucher another party relies on: the signer account also holds the admin role, so it can already void unclaimed claims without migrating (setSigner, pause, withdrawToken), which makes this a notice.
- Ruled out: an unused implementation: this is the proxy users call; it is initialized (EIP-712 name set, signer set) and not paused.
- Ruled out: a direct claim without a signature: claim requires the recovered address to equal the signer; withdrawToken is admin-only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
