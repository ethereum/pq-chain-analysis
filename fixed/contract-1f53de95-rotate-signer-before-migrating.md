---
id: contract-1f53de95-rotate-signer-before-migrating
format: 2
title: Payment-link keys must not move to real code while their links are open
status: candidate
severity: INFORMATIONAL
justification: Only open link claims stop; the creator can cancel any open link and take the escrow back.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  code: decompiled
  code_url: code/0x08eb43ea4f4fbbcbc7f0558233d7342b47f366696126f384d827b728905691dc.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Cancel an open link with cancel and create a new one before its link key moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  has: 610c63575060028401546001600160a01b03838116911614155b15610c845760405163079bd12560e31b
  says: the recovered address is compared with link slot+2 and a mismatch reverts 0x3cde8928
  for:
  - what
- id: no1271
  bytecode: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  has: 1626ba7e
  absent: true
  says: see id
  for:
  - what
- id: claimsel
  bytecode: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  has: 63ecbd45af
  says: see id
  for:
  - what
- id: link1
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x393b6df30000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006b1f19c9000000000000000000000000066931a63774a135a5a449d042bc77cb697958d1000000000000000000000000e978f22157048e5db8e5d07971376e86671672b20000000000000000000000004e29b9a5c277371c676d919f2e208f07c92996750000000000000000000000000000000000000000000000000000000000000000b5d4bf9c18f2afb05e5540dc81f3957f3b20675745ff000000000000000105000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000340179e515249d7b240758faa2b38b10fbb95d6e51be5bd0e67841e47dba410cd2a621d962b7f6a6b37e206446bc932544e698bdb7000000000000000000000000'
  says: link 1 is claimed (4) and its stored signer is 0x4e29b9a5
  for:
  - evidence-1
  - what
- id: link2
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x393b6df30000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b1f1a9b000000000000000000000000066931a63774a135a5a449d042bc77cb697958d1000000000000000000000000e978f22157048e5db8e5d07971376e86671672b2000000000000000000000000ab9ca1a87789347f0240fb46b885353dc1133df500000000000000000000000000000000000000000000000000000000000000005829ff0e6db2b17580bfbc71b55ce794bad751c9a9ff0000000000000001050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000003e01786daab0028124eb507ed930f7b5324bf00a675fce66ab21abe1cce288dffe03aa3d084bbc6d7fd95a39c75aa7c71288db2b9cb17b5bea463ce77198440000'
  says: link 2 is open (1), signer 0xab9ca1a8
  for:
  - action
- id: link3
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x393b6df30000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006b1f1be3000000000000000000000000066931a63774a135a5a449d042bc77cb697958d1000000000000000000000000e978f22157048e5db8e5d07971376e86671672b2000000000000000000000000c463bf803c0531b81c08a5cc5d53007a5f5adbd10000000000000000000000000000000000000000000000000000000000000000dced3a6ec64047ea11baafb81da3dc0e1d3ce9fef4ff0000000000000001050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000003d01cb5ed22c40d9e8c874b0d40531da02295650f001c7cf2727732b26158314cb3439d2f812195931f2ae25f61d97e094096551a03eaba2ac63347b2711000000'
  says: link 3 is claimed, stored signer 0xc463bf80
  for:
  - notes
- id: claim1
  tx: '0x7a3143dc7542d9b46a97a1a2e5ac8f9bde35b13689f3b4101536eadc0293e534'
  to: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  ok: true
  says: claim of link 1 by 0xa206.., recovering 0x4e29.. (dossier signers seen)
  for:
  - evidence-1
  - what
- id: claim3
  tx: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  to: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  ok: true
  says: claim of link 3 by 0xa206.., recovering 0xc463..
  for:
  - notes
- id: cancelok
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x40e58ee50000000000000000000000000000000000000000000000000000000000000002'
  from: '0x066931a63774a135a5a449d042bc77cb697958d1'
  is: 0x
  says: the creator cancels open link 2 without a signature
  for:
  - action
  - justification
  - what
- id: cancelno
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x40e58ee50000000000000000000000000000000000000000000000000000000000000002'
  from: '0xa20660c6774b7d88f0177e520fc66a43357e5d96'
  reverts_with: '0x618f86680000000000000000000000000000000000000000000000000000000000000002'
  says: only the creator can cancel
  for:
  - justification
- id: sig2
  code: '0xab9ca1a87789347f0240fb46b885353dc1133df5'
  is: empty
  says: see id
  for:
  - notes
- id: sig2nonce
  nonce: '0xab9ca1a87789347f0240fb46b885353dc1133df5'
  is: '0'
  says: see id
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-1f53de95-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified link-claim contract: a claim reverts unless the recovered address equals the link''s
    stored signer (no ERC-1271); the creator can cancel an open link with no signature or timeout and create a new
    one, so the signer can already take back what a recipient relies on without migrating: by AGENTS.md a migration
    notice, not a rated recheck. Moved to rotate-signer-before-migrating (PQ-17), INFORMATIONAL (candidate). The
    claim replay''s EIP-8151 failure is left to the filed 1f53de95-sender-gas-limits card (cause unconfirmed). The
    first refuter answered the author''s questions; a second round agreed.'
related: []
---

## What happens

These payment links pay a confidential-token escrow to a recipient when the link's own stored key signs the claim with ECDSA. If a link key's account takes real code, that link can no longer be claimed; an EIP-7702 delegation keeps working. The creator can still cancel it.

## Evidence

- [Claim of link 1](https://etherscan.io/tx/0x7a3143dc7542d9b46a97a1a2e5ac8f9bde35b13689f3b4101536eadc0293e534) recovered the link's stored key.

## Reviewer notes

### Mechanism

Unverified code. The claim (0xecbd45af) needs link status open and an unexpired deadline, recovers the signer over an EIP-712 claim digest, and reverts 0x3cde8928 unless the recovered address equals the link's stored signer. No ERC-1271 selector is present. cancel (0x40e58ee5) lets the creator alone close an open link and refund the escrow, with no signature and no timeout. Links 2, 4 and 5 are open at the block; link 2's key has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated recheck: the creator can cancel an open link without a signature, so no party is left holding a signature it cannot replace.
- Ruled out: the claim replay's failure under EIP-8151: not cited, it may be the sender gas limit filed separately.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
