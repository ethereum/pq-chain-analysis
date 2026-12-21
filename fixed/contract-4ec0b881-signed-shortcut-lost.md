---
id: contract-4ec0b881-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; that holder still approves directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b#code
  proxy_of: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders moving their accounts to real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004dce32e47d1565e950780b108278bbeb54871af2'
  says: the proxy's EIP-1967 implementation slot names the implementation whose code is read here
  for:
  - evidence-1
  - what
- id: initialized
  storage: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy was initialized: it is set up at this address'
  for:
  - what
- id: supply
  call: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens have been minted at the block
  for:
  - what
- id: paused
  call: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: impl-code
  code: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  is: contract
  bytes: 13986
  says: the implementation's runtime code is the 13,986 bytes read here
  for:
  - what
- id: proxy-src
  source: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Utils.sol
  line: 21
  has: bytes32 internal constant IMPLEMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
  says: the proxy reads its implementation from the EIP-1967 slot
  for:
  - what
- id: proxy-delegate
  source: '0x4ec0b8814c4e1b12d52f44325c2e51a03db2029b'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy runs the implementation's code on its own storage
  for:
  - what
- id: sel-permit
  selector: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - evidence-2
  - what
- id: sel-approve
  selector: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: typehash
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: deadline
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 83421115611ad15760405163313c8981
  says: permit's first guard is its deadline against the block time (ERC2612ExpiredSignature), an argument, not
    state
  for:
  - what
- id: sigcmp
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 14611bef576040516325c00723
  says: permit requires the recovered address to equal the owner argument, else ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: permit-path
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 611bfa8a8a8a611d6856
  says: after the signature check permit calls the internal approve routine 0x1d68
  for:
  - evidence-2
  - justification
  - what
- id: approve-path
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 33610a0c818585611d6856
  says: approve calls the same routine 0x1d68 with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-all-gas
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - action
- id: no1271
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is nowhere in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0x4dce32e47d1565e950780b108278bbeb54871af2'
  has: 0b135d3f
  absent: true
  says: nor is its half (0x0b135d3f, shifted left one bit by the compiler)
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4ec0b881, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): this initialized token proxy
    runs unverified UUPS code 0x4dce32e47d1565e950780b108278bbeb54871af2 whose permit checks ECDSA only; approve
    stays open. Live, not paused, no supply yet. The refuter agreed; the card check accepted; stays a candidate
    as bytecode evidence.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl-slot, sigcmp, no1271/no1271-shifted, permit-path and approve-path pass: permit recovers and compares with owner, no ERC-1271, approve reaches the same allowance routine; not paused"
  claims: "31cc90d03fcd734cf5d4fe2e5a880c7c574714d94f52fa01a429a2518ac377fa"
related: []
---

## What happens

This initialized token proxy runs code whose permit sets an allowance from a holder's ECDSA signature. Permit never asks ERC-1271, so a holder whose account takes real code loses it; an EIP-7702 delegation still works. Approve still works. Permit is live and not paused; no tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4dce32e47d1565e950780b108278bbeb54871af2#code), run by this proxy, compares the recovered address with the holder and never calls ERC-1271.
- [approve and permit](https://etherscan.io/address/0x4dce32e47d1565e950780b108278bbeb54871af2#code) end in the same allowance write.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation named in its EIP-1967 slot. In the implementation's bytecode, permit (selector 0xd505accf, entry 0x07ac, body 0x1aad) checks the deadline against the block time, builds the EIP-2612 struct hash with the permit typehash and the holder's nonce (incremented in the namespaced Nonces slot), hashes it with the EIP-712 domain, recovers the signer through the only call to the precompile (0x26da, all gas forwarded), compares the result with the owner argument (0x1bbf, else ERC2612InvalidSigner) and then calls the internal approve routine 0x1d68. approve (0x095ea7b3) calls the same routine 0x1d68 with the caller as owner (0x0a01). Routine 0x23d5 only rejects a zero owner or spender, writes the allowance and emits Approval; no pause check sits on either path. The only signed act is permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f nor the legacy 0x20c13b0b appears anywhere in the implementation's code.
- Ruled out: a fixed gas amount: the one precompile call forwards all remaining gas (GAS before STATICCALL at 0x26d9).
- Ruled out: another signed function: the recovery routine 0x2363 is reached only from permit (one reference, at 0x1ba4).
- Ruled out: a pause on permit: permit's path from 0x1aad to 0x1d68 and 0x23d5 has no pause read; pause affects transfers only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
