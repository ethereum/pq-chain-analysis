---
id: contract-d4d8c2ec-rotate-signer-before-migrating
format: 2
title: The stored signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed claims keep working until the signer's account takes real code; the owner can replace the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  code: bytecode
  code_url: https://etherscan.io/address/0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d#code
  copies: 1
value:
  usd: 92
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Store a fresh signer with the owner-only setter before that signer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: code-contract
  code: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  is: contract
  bytes: 8803
  says: the runtime code is present and 8,803 bytes
  for:
  - notes
- id: eip191
  bytecode: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes personal-message signatures (the \x19Ethereum Signed Message:\n32 prefix)
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code validates the signature's s value against the curve's half order before recovering it
  for:
  - evidence-1
  - what
- id: invalid-ticket
  bytecode: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  has: 1a5b9d985b1a59081d1a58dad95d
  says: the order claim reverts 'invalid ticket' when the signature check fails
  for:
  - evidence-1
  - what
- id: signer
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  fn: trustedSigner()(address)
  is: '0xbe77532d66858d8eae39fff5e8e97531842bead5'
  says: one signer address is stored at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-eoa
  code: '0xbe77532d66858d8eae39fff5e8e97531842bead5'
  is: empty
  says: 'the stored signer''s account holds no code: an ECDSA key controls it today'
  for:
  - evidence-3
  - justification
- id: rotate-owner
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  fn: setTrustedSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  says: a call from the stored owner to set a new signer does not revert
  is: ''
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  fn: setTrustedSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: must be owner
  says: any address but the stored owner is refused
  for:
  - evidence-2
  - what
- id: disabled-true
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  fn: disabled()(bool)
  is: true
  says: the disabled flag is set at the block, so the claim paths revert
  for:
  - what
- id: reopen-owner
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  data: '0x2e5288750000000000000000000000000000000000000000000000000000000000000000'
  from: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  says: a call from the stored owner to clear the flag does not revert
  is: ''
  for:
  - evidence-2
  - what
- id: reopen-other
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  data: '0x2e5288750000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: must be owner
  says: only the stored owner can clear the flag
  for:
  - evidence-2
- id: oracle-owner
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  data: '0x10996c500000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  reverts_with: disabled
  says: the payment-oracle-only entry needs no signature to reach its guard and reverts on the same flag
  for:
  - what
- id: sweep-owner
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  data: '0x35faa416'
  from: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  says: a call from the stored owner to sweep the whole ETH balance does not revert
  is: ''
  for:
  - whose
- id: sweep-other
  call: '0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d'
  data: '0x35faa416'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: must be owner
  says: only the stored owner can move the balance
  for:
  - whose
- id: owner-nonce
  nonce: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  is: 884
  says: the owner account has sent transactions and is not a dead address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4d8c2ec, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A ticket-order contract (unverified 8,803-byte bytecode): the claim entry (selector 0xf00d98bf) first
    requires slot 7''s disabled flag to be clear - it reads true at the block, so claims revert ''disabled'' today
    - then keccak-hashes the order struct, wraps it with the EIP-191 personal-message prefix (constant in the code),
    checks the signature''s s against the half order, and recovers with one staticcall to the ecrecover precompile
    given all remaining gas; the recovered address must equal the one stored signer (slot 2, read back 0xbe77532d66858d8eae39fff5e8e97531842bead5,
    a live codeless EOA, nonce 372, the address the study''s table saw recovered 6,098 times, last early 2022),
    else ''invalid ticket''. No ERC-1271 selector and no code-size branch in the helper, so an account that takes
    real code simply stops verifying. The path is dormant but reopenable, not closed: only the stored owner (0x02f086dbc384d69b3041bc738f0a8af5e49da181,
    live, nonce 884) can store a fresh signer (setTrustedSigner; another address reverts ''must be owner'') or clear
    the flag (selector 0x2e528875), both succeed in calls from the owner at the block; the owner is also the payment
    oracle and can mark orders paid with no signature (that path reaches its guard and reverts on the same flag)
    and sweep the whole 0.051 ETH balance, so nothing locks for good: the row''s LOW became INFORMATIONAL under
    the migration-notice rubric. The author read the whole path from bytecode, simulated the owner-only setters
    at the block and left two questions (who holds the signer key; how many paid orders remain unclaimed - the order
    book sits in storage mappings the card''s reads do not reveal). The refuter agreed after its own checks (the
    claim path''s flag-then-verify sequence, owner-only rotation and flag-clear, the oracle path carries no ecrecover,
    no ERC-1271 selector, no code-size branch, live owner); no correction was needed. whose stays empty: the balance''s
    ownership is not established on chain by the card''s own checks.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The mechanism holds from bytecode: the EIP-191 prefix constant and the secp256k1 half-order constant are in the 8,803-byte runtime code, the 'invalid ticket' revert string is present, and the stored signer reads back 0xbe77...ead5, a codeless EOA (signer, signer-eoa). The path state is stated from guards read at the block (step 6): the claim entry reverts while slot 7's disabled flag is set (disabled-true reads true), and the flag's only clearer is the owner (reopen-owner succeeds, reopen-other reverts 'must be owner'), so the signed path is dormant but reopenable, not closed for good; the setter is named in the notes. Rotation is likewise owner-only and works in a call from the owner (rotate-owner, rotate-other). The payment-oracle path needs no signature (oracle-owner reaches its guard), and the balance is owner-sweepable (sweep-owner, sweep-other), so nothing locks for good and INFORMATIONAL under the migration-notice rubric is right. The two open questions (who holds the signer key; how many paid orders remain) are stated as questions, not claims."
  claims: "436f23445196528d90d0aabef0fd1410e17562b05d9c34abb1847417a8cececf"
related: []
---

## What happens

A ticket order is claimed with a signature from one stored signer address. If that account takes real code, signed claims stop until the owner sets a new signer. Claims are off at the block: a disabled flag is set, which the owner can clear; the payment oracle can also act without a signature.

## Evidence

- The runtime [code](https://etherscan.io/address/0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d#code) verifies a personal-message signature and rejects a wrong one with 'invalid ticket'.
- From the stored owner, [setting a new signer and clearing the flag](https://etherscan.io/address/0xd4d8c2ec916e0d8f955d42ea7f91248d52e91b7d#code) succeed in a call; another address is refused.
- The stored signer at the block is [0xbe77…ead5](https://etherscan.io/address/0xbe77532d66858d8eae39fff5e8e97531842bead5), an account with no code.

## Reviewer notes

### Mechanism

Runtime code at the address: 8,803 bytes, unverified. Storage slot 2 holds one signer address, returned by the two getters (selectors 0x19bfb5ff, 0xf74d5480). The order-claim entry (selector 0xf00d98bf) first requires slot 7's low byte to be zero (it is 1 at the block, so it reverts 'disabled'), then passes the stored signer, the caller and four order fields to an internal verifier: it keccak-hashes an order struct, wraps it with the '\x19Ethereum Signed Message:\n32' prefix, hashes again and recovers with a staticcall to precompile 0x01 with all remaining gas (no fixed 3,000); the recovered address must equal the stored signer or the call reverts 'invalid ticket'. A public view (selector 0x9730d49e) runs the same check without state changes. The owner (slot 1 = 0x02f086dbc384d69b3041bc738f0a8af5e49da181, also stored as the payment oracle in slot 3) can store a new signer (selector 0x56a1c701; any other address reverts 'must be owner'), clear the flag (selector 0x2e528875), mark an order paid directly (selector 0x10996c50, payment-oracle-only, no signature on the way), and sweep the whole ETH balance (selector 0x35faa416). The stored signer 0xbe77532d66858d8eae39fff5e8e97531842bead5 is an EOA (nonce 372 at the block) and is the address the study's public table saw recovered 6,098 times, last at block 13,591,061 (early 2022); this address had 0 calls in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: selector 0x1626ba7e is absent from the runtime code, and the verifier only compares the recovered address with the stored one.
- Ruled out: a fixed 3,000-gas recovery: the precompile call forwards all remaining gas, so nothing here fails for everyone under the change by itself.
- Ruled out: closed for good: no - an owner-only call clears the disabled flag (it succeeds from the stored owner, an EOA with nonce 884), so the path can be reopened.
- Ruled out: a second, signatureless claim path: the payment-oracle-only entry (0x10996c50) marks an order paid directly, so 'signed claims stop' names only the signed path.
- Ruled out: signature-rechecked: the contract checks the signature while the caller claims; nobody holds it beforehand, so this stays a migration notice.
- Ruled out: not in use: the address keeps its own state (owner, signer, flag, prices), is no proxy or implementation, and no other address runs this code (the family holds one address).

### Questions

- Who holds the signer key (0xbe77…ead5): the action goes to the stored owner, who can replace the key.
- How many paid orders remain unclaimed at the block: the order book sits in storage mappings whose keys the card's reads do not reveal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
