---
id: contract-bb478e8f-rotate-signer-before-migrating
format: 2
title: Red packet claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the claim signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc160563c84db443aeb7257828b429224683231bf'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the claim signer with setClaimSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: claimSigner()(address)
  is: '0xede0d86e11a65c748e82186a4465240300743f0e'
  says: the stored claim signer key
  for:
  - justification
  - what
- id: signer-code
  code: '0xede0d86e11a65c748e82186a4465240300743f0e'
  is: empty
  says: the claim signer's account has no code yet
  for:
  - notes
- id: owner
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: owner()(address)
  is: '0xc160563c84db443aeb7257828b429224683231bf'
  says: the owner that can set the claim signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xc160563c84db443aeb7257828b429224683231bf'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0xc160563c84db443aeb7257828b429224683231bf'
  min: 1
  says: the owner has sent a transaction
  for:
  - notes
- id: rotate-ok
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  data: '0xfed80d43000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc160563c84db443aeb7257828b429224683231bf'
  is: ''
  says: setClaimSigner called by the owner succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-refused
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  data: '0xfed80d43000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setClaimSigner called by anyone else reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
- id: sel-claim
  selector: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: claim(uint256,uint256,uint256,uint256,uint256,bytes)
  says: the code has the signed claim function
  for:
  - evidence-1
  - what
- id: sel-set
  selector: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: setClaimSigner(address)
  says: the code has setClaimSigner
  for:
  - evidence-3
- id: err-sig
  bytecode: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  has: 638964e19b
  says: the code pushes the InvalidClaimSignature error, raised when the recovered address is not the claim signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  has: 5afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
- id: no1271
  bytecode: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  has: 1626ba7e
  absent: true
  says: there is no ERC-1271 path for a signer with code
  for:
  - notes
- id: claim-tx
  tx: '0x7dd5bcd90a22f542f4ca8a813e6c44e7d36338b791f4258a96c4e7c2bf7cf1b3'
  to: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  ok: true
  says: a signed claim on packet 6 succeeded
  for:
  - evidence-2
  - what
- id: claim-paused
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: claimPaused()(bool)
  is: false
  says: claims are not paused
  for:
  - notes
- id: create-paused
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  fn: createPaused()(bool)
  is: false
  says: packet creation is not paused
  for:
  - notes
- id: packet1
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  data: '0xd0a9e0c00000000000000000000000000000000000000000000000000000000000000001'
  is: 00000000000000000000000005d773dbdaf554ed5721313c12e6da153275af61000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006a8ed771000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
  says: 'packet 1: creator 0x05d773dbdaf554ed5721313c12e6da153275af61, USDC, 1,000,000 units left, expiry 2026-08-26'
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  is: 1000000
  says: the contract holds 1 USDC
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  is: 0
  says: the contract holds no USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: refund
  call: '0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa'
  data: '0x1402b17a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: ''
  says: refundExpired(1) by an unrelated caller succeeds, with no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb478e8f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): a RedPacket contract (same
    family as 0x046370c6) pays claims only when ecrecover returns the stored claimSigner (no ERC-1271 path); the
    owner, a live account, replaces it with setClaimSigner. Its 1 USDC sits in expired packet 1, which anyone can
    refund to its creator. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claims need ecrecover to return the stored claim signer with no ERC-1271 path, and setClaimSigner works for the live owner and is refused for others. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "0c3853f20e59ce1ea13a0742c32069652cb9d6829bfc94e00146db314fae588e"
related: []
---

## What happens

This red packet contract pays a claimer from a packet when one stored claim signer key signs it. If that key's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation still works. Packet 1 is expired with 1 USDC left, which anyone can return to its creator.

## Evidence

- [The contract's code](https://etherscan.io/address/0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa#code) has claim, which reverts with InvalidClaimSignature when the signer does not match.
- [A claim](https://etherscan.io/tx/0x7dd5bcd90a22f542f4ca8a813e6c44e7d36338b791f4258a96c4e7c2bf7cf1b3) with a signed claim succeeds through this path.
- [setClaimSigner](https://etherscan.io/address/0xbb478e8f7a9d015f55d550fb59be2e63fec2f6aa#code) accepts a new signer from the owner and refuses other callers.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler. claim(packetId, amount, a, b, deadline, signature) (selector 0xc60722f3) checks the packet is live and not expired, the deadline, that the caller is not the packet's creator and the per-wallet and per-id flags, builds an EIP-712 digest (domain RedPacket, version 1, CLAIM_TYPEHASH), recovers the signer with the ecrecover precompile (one STATICCALL forwarding all gas, at 0x15f4), and compares it with the claimSigner kept in storage slot 4; on a mismatch it reverts with InvalidClaimSignature (0x8964e19b). On a match it transfers the amount of the packet's token to the caller. setClaimSigner (0xfed80d43) is onlyOwner (OwnableUnauthorizedAccount 0x118cdaa7) and writes slot 4. refundExpired (0x1402b17a) has no caller check and sends a packet's remainder to its creator after expiry, with no signature. The owner 0xc160563c84db443aeb7257828b429224683231bf is an account without code that has sent a transaction. Claims and creation are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the one STATICCALL forwards all remaining gas (GAS then STATICCALL).
- Ruled out: a rated re-checked signature: a claim signature is issued for the claimer to use at once, and a packet's creator gets the remainder back after expiry without it, so nothing relied on is lost.
- Ruled out: a closed path: claimPaused and createPaused are both false, and new packets can be created.
- Ruled out: other tokens held: USDT, the other packet token, is at 0 and the ETH balance is 0; packets 2 to 6 have nothing left.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
