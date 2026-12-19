---
id: contract-7b70d421-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b70d421a2946a89a75864638b720278335c6039'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b70d421a2946a89a75864638b720278335c6039#code
  copies: 2
  family: cd10dedffafa60d91c07e84165b9c250
  upgradeable: 'no'
  admin: '0x66522f25035c3fafd2c6d950a506fda457e06344'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that approve by a direct call still works
  for them.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x7b70d421a2946a89a75864638b720278335c6039'
  data: '0xd505accf00000000000000000000000087f598c60f97f5f7834be2ede366313c99a2ff71000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c10f608194fd5ee709f726d865ac99de4cb0cb575fa7fd3379f29bfd1e5e0897b0548184c6650bcb8f5fe5b3c9703b8c9550b49a297fdbcd7049bf098e431b1c0'
  is: 0x
  says: a permit signed by the key of 0x87f598c60f97f5f7834be2ede366313c99a2ff71 for that address succeeds
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0x7b70d421a2946a89a75864638b720278335c6039'
  data: '0xd505accf00000000000000000000000066522f25035c3fafd2c6d950a506fda457e06344000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c10f608194fd5ee709f726d865ac99de4cb0cb575fa7fd3379f29bfd1e5e0897b0548184c6650bcb8f5fe5b3c9703b8c9550b49a297fdbcd7049bf098e431b1c0'
  reverts_with: '0x4b800e46'
  says: 'the same signature with another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x7b70d421a2946a89a75864638b720278335c6039'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x87f598c60f97f5f7834be2ede366313c99a2ff71'
  is: true
  says: a holder can approve by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x7b70d421a2946a89a75864638b720278335c6039'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271-shifted
  bytecode: '0x7b70d421a2946a89a75864638b720278335c6039'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b70d421, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified token HUMAN.MD TEST (TEST): permit, its only signed function, counts a signature only
    when ecrecover returns the owner (shown by eth_calls with a test key), no ERC-1271 in either form; approve works
    by direct call, also from an account with code. PQ-19, INFORMATIONAL; a candidate on bytecode evidence. Kept;
    the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call at the block: a holder-signed permit succeeds, the same signature for another owner reverts ERC2612InvalidSigner; approve by direct call returns true; no ERC-1271 selector"
  claims: "6a695739a074ea42e7afba32f1340ffe48803e252b40b2c5805985c94617e045"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit, which counts only when the recovered address is the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x7b70d421a2946a89a75864638b720278335c6039#code) accepts a signature from the holder's own key and reverts with ERC2612InvalidSigner when the recovered address is not the named owner.
- The [contract code](https://etherscan.io/address/0x7b70d421a2946a89a75864638b720278335c6039#code) has no ERC-1271 check, and approve answers a holder's direct call.

## Reviewer notes

### Mechanism

Unverified code, 12,882 bytes, not a proxy. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (selector d505accf) behaves as OpenZeppelin ERC20Permit: it builds the EIP-712 digest with the domain separator and the owner's nonce, recovers the signer with ecrecover and reverts with ERC2612InvalidSigner(recovered, owner) unless they are equal; then it sets the allowance. Shown by two eth_calls at the block: a permit signed by a fresh test key for that key's own address returns successfully; the same signature with another owner reverts with selector 4b800e46 and the recovered address. approve(address,uint256) returns true for a direct call. No ERC-1271 selector (1626ba7e, nor its shifted form 0b135d3f) is in the code, so an owner whose account has real code cannot use permit under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a lost right: approve by a direct call returns true, so only the signed path is lost.
- Ruled out: a fixed gas amount or a later re-check of a signature someone already holds: permit uses the signature in the same call; the dossier lists no replay that fails under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
