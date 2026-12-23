---
id: contract-2179e6fd-signed-shortcut-lost
format: 2
title: Chef Doge token permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code, and approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1#code
  copies: 2
  family: 00f7c663ee92d864fcc1e04b2989787c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name-call
  call: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  fn: symbol()(string)
  args: []
  is: COGE
  says: the token's symbol is COGE
  for:
  - what
- id: permit-sel
  selector: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: 60015afa15610ab4
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: '84810361039757'
  says: permit compares the recovered address with the owner argument and branches to a revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: 6325c0072360e11b
  says: the mismatch branch reverts with ERC2612InvalidSigner (0x25c00723 shifted left one bit is 0x4b800e46)
  for:
  - notes
- id: no1271
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271-oz
  bytecode: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - what
- id: approve-call
  call: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can approve by calling directly, without a signature
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2179e6fd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Chef Doge (COGE) token (bytecode evidence, candidate): a standard EIP-2612 permit
    that recovers the holder''s ECDSA signature, with all gas forwarded and no ERC-1271 selector in either form,
    beside a direct approve. A holder whose account takes real code loses only permit: a migration notice under
    PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and reverts ERC2612InvalidSigner unless owner; neither 1626ba7e nor 0b135d3f present (absent:true); direct approve call returns true"
  claims: "e3e2ebe6568212763d0bb173decfd6aed37293e5ff4c4b80161b8293f873a148"
related: []
---

## What happens

The Chef Doge (COGE) token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit, as no ERC-1271 path exists; approve still works, and an EIP-7702 delegation keeps permits working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2179e6fd39c799b84eabbd2fe6147f3d2e4608c1#code) of permit recovers the signer with ecrecover, reverts unless it equals the owner, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code. permit (selector 0xd505accf) checks the deadline, hashes the EIP-2612 Permit struct (typehash 0x6e71edae...), builds the EIP-712 digest, and calls the ecrecover precompile with all remaining gas (PUSH1 1 GAS STATICCALL at pc 0x1d7f). The result is compared with the owner argument (DUP5 DUP2 SUB JUMPI at pc 0x384); on mismatch it reverts with ERC2612InvalidSigner (0x4b800e46, pushed as 0x25c00723 shifted left). On a match it writes the allowance and emits Approval. approve (0x095ea7b3) sets the same allowance for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its shifted form 0x0b135d3f appears in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher recovery price does not break it.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no delegatecall.
- Ruled out: a replay: the dossier lists none for this code family, so no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
