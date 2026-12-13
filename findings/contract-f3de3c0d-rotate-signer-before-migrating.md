---
id: contract-f3de3c0d-rotate-signer-before-migrating
format: 2
title: Quote signers of this swap router must name a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Dormant today; if reopened, works until a quote signer moves to real code, and the payer can store
  a new operator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3de3c0d654fda23dad170f0f320a92172509127#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd01b673cfc6441b0ab383327afaf3ad101945517'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Store an operator key with setOperator before the account that signs quotes moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 6020600060808360015afa
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 5b6000826001600160a01b0316826001600160a01b03161480614bea57506001600160a01b038084166000908152601f60205260409020548382169116145b15614bf757506001612bdc56
  says: the recovered address is accepted when it equals the given address or the address stored for it in the slot
    0x1f mapping
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payerarg
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 60408b0160208c01614f9256
  says: the quote path reads the address in the order's second field before the signature check
  for:
  - what
- id: setop
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 5b336000818152601f602090815260409182902080546001600160a01b0319166001600160a01b038616908117909155
  says: setOperator writes the caller's entry in the slot 0x1f operator mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setopsel
  selector: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  fn: setOperator(address)
  says: setOperator is in the code
  for:
  - evidence-2
- id: no1271
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271s
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: proxy-in-code
  bytecode: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  has: 70cbb871e8f30fc8ce23609e9e0ea87b6b222f58
  says: the router's code holds the approve proxy's address, through which its fills pull tokens
  for:
  - what
- id: claim-restricted
  call: '0x70cbb871e8f30fc8ce23609e9e0ea87b6b222f58'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x0000000000000000000000000000000000000001'
  - '0xf3de3c0d654fda23dad170f0f320a92172509127'
  - '1'
  from: '0xf3de3c0d654fda23dad170f0f320a92172509127'
  reverts_with: 'ApproveProxy: Access restricted'
  says: the approve proxy refuses to move tokens for this router
  for:
  - what
- id: approve-off
  call: '0x70cbb871e8f30fc8ce23609e9e0ea87b6b222f58'
  fn: allowedApprove(address)(bool)
  args:
  - '0xf3de3c0d654fda23dad170f0f320a92172509127'
  is: 'false'
  says: the approve proxy does not allow this router at the block
  for:
  - justification
  - what
- id: proxy-owner
  call: '0x70cbb871e8f30fc8ce23609e9e0ea87b6b222f58'
  fn: owner()(address)
  is: '0x95e0a5b305313ce82384f5f8b9054010c818973f'
  says: the approve proxy's owner is the contract 0x95e0a5b3
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3de3c0d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/justification: the router cannot fill any quote at the block, because the approve proxy
    0x70cb…2f58 refuses it (allowedApprove false); the card should say the quote path is dormant and reopens only
    if that proxy''s owner, the live manager contract 0x95e0…973f, calls addProxy for this router; path-closed:
    the card must state the dormancy and its reopening condition; severity INFORMATIONAL, pattern PQ-17 and the
    setOperator action otherwise hold (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified swap router: a signed quote passes only if ECDSA recovers the quote''s payer or the operator
    that payer stored (setOperator), no ERC-1271 in either selector form. PQ-17, INFORMATIONAL, dormant. Correction
    by the reader on the refuter''s objection: the card said the router fills quotes now, but its fills pull tokens
    through the approve proxy 0x70cbb871, which refuses it (allowedApprove false; claimTokens reverts Access restricted).
    I added those checks, rewrote What happens and the justification as dormant, and added the reopening condition
    (the proxy''s owner contract 0x95e0a5b3 allowing it again) as a question. A candidate on bytecode evidence.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result with the payer or its slot-0x1f operator, setOperator writes it for msg.sender; allowedApprove(router) is false, so the card's dormant state holds"
  claims: "b65ef350e9aaa325536fb36974b052856b25aef6bd53f792474245e46d6c216f"
related: []
---

## What happens

This unverified swap router accepts a signed quote only if ECDSA recovers the quote's payer or the operator that payer stored. It is dormant: fills pull tokens through an approve proxy that no longer allows it. If reopened, a signer with real code stops counting; a delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xf3de3c0d654fda23dad170f0f320a92172509127#code) recovers the quote signature and compares it with the payer or the payer's stored operator; it has no ERC-1271 path.
- In the same [code](https://etherscan.io/address/0xf3de3c0d654fda23dad170f0f320a92172509127#code), setOperator lets any account store the operator key that signs for it.

## Reviewer notes

### Mechanism

Unverified bytecode. The quote path reads the address in the second field of the order struct (calldata order+0x20) and the order's extension bytes (order+0x120), then calls an internal check (offset 0x47cf). That check takes r and vs from the extension, recovers the signer with a staticcall to the ecrecover precompile with all remaining gas (offset 0x4b94, after an s <= n/2 check), and accepts it (offset 0x4bac) when the recovered address equals that order address or equals operator[that address], a mapping at storage slot 0x1f. On a non-zero result the path stops; on success it pulls tokens through the approve proxy 0x70cbb871... (claimTokens, 0x0a5ea466). setOperator (offset 0x14e5) writes operator[msg.sender] in the same slot 0x1f mapping with no other check and emits OperatorChanged. A payer whose own account takes real code can still call setOperator directly and name a key that signs for it; an operator whose account takes real code is replaced the same way. At the block the router's fills cannot complete: they pull tokens with claimTokens on the approve proxy 0x70cbb871 (its address is in the router's code), which reverts with ApproveProxy: Access restricted because allowedApprove(router) is false; the proxy's owner is the contract 0x95e0a5b3 (found by the refuter).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither 1626ba7e nor its shifted form 0b135d3f is in the code.
- Ruled out: a fixed gas amount: the only ecrecover call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: uniswapV3SwapToWithPermit: the permit is checked by the token, not by this contract; the code has a single ecrecover call, on the quote path.
- Ruled out: a replay under EIP-8151 alone: the study's replay record holds no transaction for this address.
- Ruled out: a closed path: no pause function is in the selector list; whether makers still quote here is open (see questions).

### Questions

- Does any payer still sign quotes for this router? The dossier's latest signed-quote call (PMMV2Swap, tx 0x31eda17baad03e4acd76aadd723110517adb68e4293e79417008b4485cfe5063, November 2023) reverted, and the recent calls traced recovered nothing. Which payers stored an operator needs the OperatorChanged logs (topic 0xd58299b712891143e76310d5e664c4203c940a67db37cf856bdaa3c5c76a802c).
- Which team runs this router? It is unverified; its approve proxy 0x70cbb871e8f30fc8ce23609e9e0ea87b6b222f58 is a lead, not a name.
- Can the approve proxy's owner, the contract 0x95e0a5b305313ce82384f5f8b9054010c818973f, allow this router again (addProxy), which would reopen the quote path?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
