---
id: contract-ddc6625f-rotate-signer-before-migrating
format: 2
title: Radcoin V2 signed claims stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed claims fail once the signer's account takes real code; the operator can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddc6625feca10438857dd8660c021cd1088806fb'
  code: bytecode
  code_url: https://etherscan.io/address/0xddc6625feca10438857dd8660c021cd1088806fb#code
  proxy_of: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  copies: 2
  family: 80caea2b9c4eb61b78d14c5f972b116e
  upgradeable: 'yes'
  admin: '0xb840eb0fa03c21d52ef88e982919d0a9808a403a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 967
impact: liveness
action: Replace the claim signer with setSigner before moving that key's account to real code.
evidence_level: executed
checks:
- id: signer
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: signer()(address)
  is: '0x7d2cfa227528ecd2a375bfb190854bfe42f3e420'
  says: the stored signer is the address the real claim's signature recovered
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x7d2cfa227528ecd2a375bfb190854bfe42f3e420'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: tx-ok
  tx: '0xd94f30b98a1dd0b16872807ab44bee1abf69406b68a5f5ba1d9b0287ebe7a7f5'
  to: '0xddc6625feca10438857dd8660c021cd1088806fb'
  ok: true
  says: a signed claim (claimRadcoinSigned) to this address succeeded
  for:
  - evidence-1
  - what
- id: mint-log
  logs: '0xddc6625feca10438857dd8660c021cd1088806fb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26373579
  to: 26373579
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000007b95bb35796cf74ad034ef656a82ce18158ad7e'
  has: 000000000000000000000000000000000000000000000003330551a64e4daaac
  says: that claim minted 59.0167 RAD from zero to the claimer
  for:
  - evidence-1
  - what
  - whose
- id: replay-today
  replay: '0xd94f30b98a1dd0b16872807ab44bee1abf69406b68a5f5ba1d9b0287ebe7a7f5'
  run: today
  ok: true
  says: the replay reproduces the real claim
  for:
  - what
- id: replay-code
  replay: '0xd94f30b98a1dd0b16872807ab44bee1abf69406b68a5f5ba1d9b0287ebe7a7f5'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: replay-delegated
  replay: '0xd94f30b98a1dd0b16872807ab44bee1abf69406b68a5f5ba1d9b0287ebe7a7f5'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the claim still succeeds
  for:
  - what
- id: set-ok
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xff76aec6a91003efd97eb8e2d3ecc7dfe46d347c'
  is: 0x
  says: setSigner(address) succeeds when the operator calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x07b95bb35796cf74ad034ef656a82ce18158ad7e'
  reverts_with: 'RadlistV2: caller is not the operator'
  says: setSigner reverts for a caller that is not the operator
  for:
  - evidence-2
  - justification
  - what
- id: operator
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: operator()(address)
  is: '0xff76aec6a91003efd97eb8e2d3ecc7dfe46d347c'
  says: the operator at the block
  for:
  - action
  - evidence-2
  - what
- id: operator-live
  nonce: '0xff76aec6a91003efd97eb8e2d3ecc7dfe46d347c'
  min: 685
  says: the operator is an account that sends transactions
  for:
  - action
- id: no-1271
  selector: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function, so a signer with code is not asked another way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ddc6625f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Radcoin V2: signed claims mint only for the stored signer''s ECDSA signature; replay fails with
    signer code, works with 7702; the operator (live EOA) can setSigner. PQ-17 INFORMATIONAL. Permit added as its
    own row. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls, decompiled lead and replays show the signed claim needs the stored signer (EOA); replay fails with code, passes with 7702; operator (live EOA) can setSigner. PQ-17 INFORMATIONAL fits. Trace refused by the gateway."
  claims: "0e752bd3adeea6b51df809532dfcd300b2332ce8208d1dbd38a08019a167d01d"
related: [contract-ddc6625f-signed-shortcut-lost]
---

## What happens

Radcoin V2 mints RAD to a claimer when its stored signer key signs the claim. If that key's account takes real code, the claim reverts; an EIP-7702 delegation keeps working. Its operator can replace the key with setSigner.

## Evidence

- [A real claim](https://etherscan.io/tx/0xd94f30b98a1dd0b16872807ab44bee1abf69406b68a5f5ba1d9b0287ebe7a7f5) signed by the stored signer mints 59.02 RAD; replayed with real code at that signer, it reverts.
- [setSigner](https://etherscan.io/address/0xddc6625feca10438857dd8660c021cd1088806fb#code) succeeds when the operator calls it and reverts for any other caller.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation is unverified and was read from a decompilation and from calls. claimRadcoinSigned (selector 0xc0a2fa92) takes a recipient, an NFT contract (Radbro V2), token ids, amounts and a signature, recovers the signer with ecrecover and accepts it when it equals the stored signer(), then mints the sum of the amounts. In the claim of block 26,373,579 the signature recovers 0x7d2c...e420, which is signer() at the block, and 59.0167 RAD (the sum of the two non-zero amounts) is minted to the caller. The study's replay of that transaction succeeds under EIP-8151 and with an EIP-7702 delegation at the signer, and reverts with real code at the signer. setSigner (0x6c19e783) is gated by an operator-or-owner check (revert reason 'RadlistV2: caller is not the operator'); operator() and owner() are both the EOA 0xff76...347c, which has sent 685 transactions. The proxy's admin is a ProxyAdmin owned by the same EOA, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the replay with real code at the signer reverts, and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a direct path without a signature: claimRadcoin (0x3f3a418c) exists and runs for an NFT holder, but takes no amounts; whether it pays what the signed claim pays is not established, so the card does not call it an alternative.
- Ruled out: a closed path: signer() is set to an EOA without code, and the signed claim was used successfully at block 26,373,579, about two weeks before the block.
- Ruled out: the token's permit (0xd505accf) also recovers a signature, that of the holder; it is a separate issue of the holders' own signatures, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
