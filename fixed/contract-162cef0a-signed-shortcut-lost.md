---
id: contract-162cef0a-signed-shortcut-lost
format: 2
title: SQUEEK holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only holders who move to real code lose the signed permit; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  code: bytecode
  code_url: https://etherscan.io/address/0x162cef0a575523e8cb416522b6f85ad346533d0e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6bb9f7911d73930089b5b2fbb95148aab749363f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Call approve directly once your account takes real code; permit signatures from it stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  fn: name()(string)
  is: Squeek Chain
  says: the token's name read from the chain
  for:
  - what
- id: permit-sel
  selector: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - justification
  - what
- id: typehash
  bytecode: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: signer-eq
  bytecode: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  has: 14610ad2576040516325c0072360e11b
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered through the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no-1271
  selector: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x162cef0a575523e8cb416522b6f85ad346533d0e'
  fn: approve(address,uint256)
  says: a holder can approve a spender by a direct call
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
- who: r-162cef0a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Squeek Chain (SQUEEK) token: permit accepts only an ECDSA signature of the holder,
    no ERC-1271 path; approve works directly. A migration notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "23333c0ce01b2e095dfefef457c1231884fc3c73c3c66d0a1e558b7d0ae3ec73"
related: []
---

## What happens

The Squeek Chain token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A permit counts only if the recovered address is the holder; it never asks a holder's code. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x162cef0a575523e8cb416522b6f85ad346533d0e#code) reverts a permit whose recovered signer is not the holder, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly at block 26,438,999. permit (0xd505accf) reverts with ERC2612ExpiredSignature (0x62791302) past the deadline, hashes the EIP-2612 Permit typehash with the holder's nonce (mapping slot 7), builds the EIP-712 digest, and recovers it through the ecrecover precompile with a STATICCALL that forwards all gas (offset 0x1215, OpenZeppelin v5 tryRecover with the s-value bound). The recovered address is compared with the owner argument (offset 0xaa2); a mismatch reverts with ERC2612InvalidSigner (0x4b800e46), a match goes on to the internal approve. approve (0x095ea7b3) calls the same internal approve with the caller as owner and takes no signature. This is the OpenZeppelin ERC20Permit shape. The code has no other STATICCALL, no EXTCODESIZE and no ERC-1271 selector, so a holder with real code has no signed path. At the block the token's owner is 0x6bb9...363f, trading is enabled, and the token has no upgrade path (no proxy slot).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the code and there is no EXTCODESIZE or second STATICCALL.
- Ruled out: a fixed gas amount: the only STATICCALL forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a signature another party holds and acts on later: a permit is used in the same transaction it is submitted, and the holder can approve or revoke directly.
- Ruled out: a lost right: approve stays open to the holder by a direct call; trading is enabled at the block, and the trading switch applies to transfers whatever the approval path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
