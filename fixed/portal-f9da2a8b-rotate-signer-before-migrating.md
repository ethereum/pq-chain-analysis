---
id: portal-f9da2a8b-rotate-signer-before-migrating
format: 2
title: MatrixDAO portal stops taking investments if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9da2a8bde276155549d0dfa4247ba2dcb318d16'
  name: Portal
  project: matrixdao
  code: verified
  code_url: https://etherscan.io/address/0x49460ce0230406d1547bcd7eae0ca171b7f431e7#code
  proxy_of: '0x49460ce0230406d1547bcd7eae0ca171b7f431e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4fbb1e753f8f708c5e2342f2cef28c97362e883d'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Point the signer at a key that stays an ECDSA key, with setSigner, before moving the signer's account to
  real code.
evidence_level: source
checks:
- id: recover1
  source: '0x49460ce0230406d1547bcd7eae0ca171b7f431e7'
  file: contracts/Portal.sol
  line: 195
  has: ECDSAUpgradeable.recover(hash, signature) == signer,
  says: investPoolOne requires the ECDSA-recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x49460ce0230406d1547bcd7eae0ca171b7f431e7'
  file: contracts/Portal.sol
  line: 262
  has: ECDSAUpgradeable.recover(hash, signature) == signer,
  says: investPoolTwo requires the ECDSA-recovered address to be the stored signer
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x49460ce0230406d1547bcd7eae0ca171b7f431e7'
  file: contracts/Portal.sol
  lines:
  - 409
  - 411
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x49460ce0230406d1547bcd7eae0ca171b7f431e7'
  file: contracts/Portal.sol
  line: 27
  has: '@dev MatrixDAO Investment Portal'
  says: the verified source names the contract MatrixDAO's investment portal
  for:
  - project
  - what
- id: signer
  call: '0xf9da2a8bde276155549d0dfa4247ba2dcb318d16'
  fn: signer()(address)
  is: '0xb20270aeeb91244ab29dda9adfcb22df20ba82d4'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf9da2a8bde276155549d0dfa4247ba2dcb318d16'
  fn: owner()(address)
  is: '0xb20270aeeb91244ab29dda9adfcb22df20ba82d4'
  says: the owner, who can call setSigner, is the signer's own account
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0xb20270aeeb91244ab29dda9adfcb22df20ba82d4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: inv6
  call: '0xf9da2a8bde276155549d0dfa4247ba2dcb318d16'
  fn: investment(uint256)(uint256,uint256,uint64,uint64,uint64,uint64,uint256,uint256)
  args:
  - 6
  is:
  - 0
  - 99600000
  - 1667209380
  - 1667468220
  - 1667641020
  - 1667727420
  - 0
  - 0
  says: round 6's second pool ended at 1667727420 (2022-11-06)
  for:
  - notes
- id: inv8
  call: '0xf9da2a8bde276155549d0dfa4247ba2dcb318d16'
  fn: investment(uint256)(uint256,uint256,uint64,uint64,uint64,uint64,uint256,uint256)
  args:
  - 8
  is:
  - 0
  - 100000000
  - 1667209560
  - 1667210160
  - 1667210220
  - 1667641260
  - 300000
  - 0
  says: round 8's second pool ended at 1667641260 (2022-11-05)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f9da2a8b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the known rounds did not close in November 2022; round 26''s second pool ended on 2022-12-22
    (round 20 on 2022-12-07), so the card should say its known rounds closed in December 2022 (the card was edited
    after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the MatrixDAO Portal proxy (verified) admits an investor
    only with a pass signed by its stored ECDSA signer; owner and signer are the same plain account (nonce 24),
    which can replace the key with setSigner and add rounds. Correction from the refuter''s objection: the card
    said the known rounds closed in November 2022, but rounds 20 and 26 ran into December; since not every round
    could be listed, the sentence is removed.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signed path compares the ECDSA-recovered address with one stored key and has no ERC-1271 path, and a live owner can replace that key. A PQ-17 notice at INFORMATIONAL."
  claims: "497c4ee21640f961017a65b1c6a4b7d4103c342aabdcb1091b84b3e95fc9735b"
related: []
---

## What happens

MatrixDAO's investment portal lets an investor join a round only with a pass its signer key signs with ECDSA. If that key's account moves to real code, investing stops; an EIP-7702 delegation keeps working.

## Evidence

- [investPoolOne and investPoolTwo](https://etherscan.io/address/0x49460ce0230406d1547bcd7eae0ca171b7f431e7#code) accept an investment only when the recovered address equals the stored signer.
- [setSigner](https://etherscan.io/address/0x49460ce0230406d1547bcd7eae0ca171b7f431e7#code) lets the owner replace the signer; owner and signer are the same account, which has no code.

## Reviewer notes

### Mechanism

The proxy runs Portal. investPoolOne (lines 182-197) and investPoolTwo (lines 251-264) hash the portal address, round id, caller and chain id, recover the signer with ECDSAUpgradeable.recover and require it to equal the stored signer; otherwise the call reverts. setSigner (lines 409-411, onlyOwner) replaces the stored signer. At the block signer() and owner() are both 0xb20270aeeb91244ab29dda9adfcb22df20ba82d4, an account with no code and nonce 24; the same account owns the ProxyAdmin. Rounds 3, 5, 6 and 8 exist; the last pool ends at timestamp 1667727420 (2022-11-06). The owner can open a new round with addInvestment, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: both functions call ECDSAUpgradeable.recover only (lines 195, 262).
- Ruled out: refunds and settlement: refundPoolTwo and settlePoolTwo (lines 299-362) take no signature, so investors' committed funds do not depend on the signer.
- Ruled out: the investor's optional USDC permit (lines 212-222, 274-284): skipped when v is 0, and an investor can approve directly; it is USDC's own path, not this contract's.
- Ruled out: unused implementation: the address is the proxy in use, with owner and signer set at the block; the implementation disables its initializers in its constructor (line 91).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
