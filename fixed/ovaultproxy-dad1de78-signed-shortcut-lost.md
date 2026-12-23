---
id: ovaultproxy-dad1de78-signed-shortcut-lost
format: 2
title: OVault delegation by signature stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Delegation by signature needs the signatory's own ECDSA signature; a direct delegate call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdad1de783b5cfecb3b106e3cb21b1368d51d3d43'
  name: OVaultProxy
  code: verified
  code_url: https://etherscan.io/address/0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e#code
  proxy_of: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  copies: 1
  admin: '0x39128bafade5586ea3bffd101627227d2db9e52c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate by signature before moving their account to real code; after that, call delegate
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0xdad1de783b5cfecb3b106e3cb21b1368d51d3d43'
  is: contract
  bytes: 1450
  says: the address runs a 1,450-byte proxy
  for:
  - name
- id: impl-call
  call: '0xdad1de783b5cfecb3b106e3cb21b1368d51d3d43'
  fn: implementation()(address)
  is: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  says: the proxy's implementation() returns the OVault code read here
  for:
  - proxy_of
- id: src-delegate
  source: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  file: contracts/OVault/OVault.sol
  line: 687
  has: function delegate(address delegatee) external isActive {
  says: the vault has a direct delegate call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-sig
  source: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  file: contracts/OVault/OVault.sol
  line: 700
  has: function delegateBySig(
  says: the vault has a signed delegation entry point
  for:
  - action
  - what
- id: src-recover
  source: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  file: contracts/OVault/OVault.sol
  line: 713
  has: address signatory = ECDSA.recover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: src-nonce
  source: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  file: contracts/OVault/OVault.sol
  line: 714
  has: 'require(nonce == nonces[signatory]++, "OVault::delegateBySig: invalid nonce");'
  says: the nonce is the recovered signatory's
  for:
  - notes
- id: src-delegates
  source: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  file: contracts/OVault/OVault.sol
  line: 716
  has: return _delegate(signatory, delegatee);
  says: the recovered signatory is the account that delegates
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e'
  has: 5afa
  says: the recovery call forwards all gas (GAS then STATICCALL)
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdad1de783b5cfecb3b106e3cb21b1368d51d3d43'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dad1de78, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The OVaultProxy delegates to the verified OVault: delegateBySig recovers the signatory with ECDSA
    and delegates for that account, while delegate(address) does the same for the caller with no signature. PQ-19,
    INFORMATIONAL: a holder whose account takes real code loses delegateBySig, delegate keeps working, so nothing
    is locked. The refuter agreed with no objection and confirmed the signed path is live (vault not paused) with
    a real signature.'
- who: "reader-91"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The OVaultProxy 0xdad1de78 delegates to the verified OVault 0xb23ac4e9; delegateBySig recovers the signatory with ECDSA and delegates for the recovered account, and delegate(address) does the same for the caller with no signature. Neither ERC-1271 selector is present, the recovery forwards all gas, and the signed path is live (vault not paused). PQ-19 INFORMATIONAL with delegate as the live alternative."
  claims: "fb4839df9442f3b3946bc9fdb492db507ffe4f4b4986bffff3cdef4e127f3627"
related: []
---

## What happens

The vault delegates votes by a signed message or by a direct call. delegateBySig recovers the signatory with ECDSA and delegates for that account. A holder whose account takes real code loses delegateBySig; delegate keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e#code) recovers the signatory with ECDSA and delegates for the recovered account.
- [delegate](https://etherscan.io/address/0xb23ac4e9aa85e3efc93488a7aa17dde3b3751c6e#code) delegates for the caller with no signature.

## Reviewer notes

### Mechanism

The address is the OVaultProxy 0xdad1de78...; its implementation() is the verified OVault 0xb23ac4e9..., which runs here through the proxy. delegateBySig builds an EIP-712 digest over the delegatee, nonce and expiry, recovers the signatory with ECDSA.recover, checks the nonce and expiry, and calls _delegate(signatory, delegatee); delegate(address) does the same for the caller with no signature. The implementation has no ERC-1271 selector, and the recovery is called with GAS.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another contract checks: delegateBySig recovers and uses the signature in the same call.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the implementation.
- Ruled out: A stored signer: the recovered address is the account whose nonce is spent and whose votes move.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
