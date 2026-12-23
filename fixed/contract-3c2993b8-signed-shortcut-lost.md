---
id: contract-3c2993b8-signed-shortcut-lost
format: 2
title: Holders of this token lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c2993b831528ec4db4e334d5c2d1914491e38b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c2993b831528ec4db4e334d5c2d1914491e38b4#code
  proxy_of: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  copies: 2
  family: b4d7b0f50cd148df650d6f2a9345f6a6
  upgradeable: 'yes'
  admin: '0xa19ad8ced0c41d90ba86863083c02374f835dff3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: proxy
  source: '0x3c2993b831528ec4db4e334d5c2d1914491e38b4'
  file: contracts/Erc1155/ERC1155CollectionProxy.sol
  lines:
  - 6
  - 7
  has: contract ERC1155CollectionProxy is ERC1967Proxy
  says: the address is a plain ERC-1967 proxy that delegates to its logic
  for:
  - what
- id: logic
  code: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  is: contract
  bytes: 10905
  says: the logic behind the proxy is deployed contract code
  for:
  - notes
- id: signedtx
  tx: '0x09bce1331c2360413d05e21c00d14ac47c29c8301f406e80738b92b46bda4219'
  to: '0x3c2993b831528ec4db4e334d5c2d1914491e38b4'
  ok: true
  says: a permit call to this proxy, sent by its own signer, succeeded
  for:
  - notes
- id: permitsel
  selector: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the logic exposes the ERC-2612 permit function
  for:
  - what
- id: approvesel
  selector: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  fn: approve(address,uint256)
  says: the logic exposes the direct approve function
  for:
  - what
- id: typehash
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard ERC-2612 Permit type
  for:
  - evidence-1
- id: signer
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 896001600160a01b0316816001600160a01b0316146111d3576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner unless the recovered address is the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 1626ba7e
  absent: true
  says: the logic never asks a holder with code through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 5b60003361091981858561136156
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitapprove
  bytecode: '0x407b565af4a25adccacf3eb0d43a0f37e1846861'
  has: 5b6111de8a8a8a61136156
  says: after its signer check permit sets the allowance through the same internal approve
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c2993b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-20 logic behind a verified proxy, read from its bytes: permit recovers with ECDSA
    and must match the owner, beside approve for the caller; not paused. Re-rated from LOW to INFORMATIONAL (PQ-19),
    a migration notice; a candidate at bytecode level. The refuter agreed after five reads; no correction by the
    reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: logic bytes show permit recovering with all gas and requiring the owner, no ERC-1271 (signer, recover, no1271); approve sets the same allowance (approve, permitapprove)"
  claims: "a1a79e7a6a0ac432704f303d8a6f75e765fb1eb94a58ba211f856862e5e38d42"
related: []
---

## What happens

This token, behind a proxy, lets a holder set an allowance by a permit signed with ECDSA, or by calling approve directly. If a holder's account takes real code, its permits stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x407b565af4a25adccacf3eb0d43a0f37e1846861#code) recovers the signer with ECDSA and requires the owner named in the call; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x407b565af4a25adccacf3eb0d43a0f37e1846861#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a verified ERC-1967 proxy that delegates to the unverified logic 0x407b565af4a25adccacf3eb0d43a0f37e1846861, read from its runtime bytecode at the block. The logic is an upgradeable ERC-20 with ERC-2612 permit (selector 0xd505accf, entry 0x0742, body 0x1091). permit reverts after the deadline (ERC2612ExpiredSignature), hashes the Permit typehash with the owner's nonce, recovers the signer through ECDSA tryRecover, which calls precompile 1 with all remaining gas (0x1f30), and reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument (0x118f-0x11b2). It then calls the internal approve at 0x1361. approve (0x095ea7b3, body 0x090b) calls the same internal approve with CALLER, so a holder sets the same allowance directly. The internal approve has no pause check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call passes GAS to precompile 1 (bytecode 0x1f2f-0x1f30).
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the logic's bytecode.
- Ruled out: a lock: approve needs no signature and sets the same allowance through the same internal function.
- Ruled out: use of the signed path here: a permit (selector 0xd505accf) sent by its own signer 0x00c31ce2b29aa7a965f6f7e3554bbd515ad3a61d succeeded at block 20,412,087; it is noted, not cited on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
