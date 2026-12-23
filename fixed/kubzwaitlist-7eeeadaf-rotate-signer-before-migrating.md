---
id: kubzwaitlist-7eeeadaf-rotate-signer-before-migrating
format: 2
title: Kubz waitlist refund signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Refunds revert if the signer's account takes real code; the owner can swap the auction contract first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eeeadafb417d9627c49dbe91a4e0e48f167a536'
  name: KubzWaitlist
  code: verified
  code_url: https://etherscan.io/address/0xe57ec060c3865f05c17ac958eaf32f0939393e88#code
  proxy_of: '0xe57ec060c3865f05c17ac958eaf32f0939393e88'
  copies: 2
  family: 497cdea396272d552ba5b03783a1501c
  upgradeable: 'yes'
  admin: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
value:
  usd: 14388
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setOpaqueAuctionContract with a contract that reports a new signer before the signer's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe57ec060c3865f05c17ac958eaf32f0939393e88'
  file: contracts/KubzWaitlist.sol
  lines:
  - 79
  - 87
  has: ) == opaqueAuction.getSigner(),
  says: checkValidity requires the ECDSA-recovered address to equal the signer the auction contract reports
  for:
  - evidence-1
  - justification
  - what
- id: refund
  source: '0xe57ec060c3865f05c17ac958eaf32f0939393e88'
  file: contracts/KubzWaitlist.sol
  lines:
  - 105
  - 111
  has: checkValidity(signature, "waitlist-refund");
  says: refund calls checkValidity and then pays the caller its deposit
  for:
  - evidence-1
  - what
  - whose
- id: throw
  source: '0xe57ec060c3865f05c17ac958eaf32f0939393e88'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: OpenZeppelin ECDSA.recover reverts when the recovery returns the zero address
  for:
  - justification
  - what
- id: setter
  source: '0xe57ec060c3865f05c17ac958eaf32f0939393e88'
  file: contracts/KubzWaitlist.sol
  lines:
  - 115
  - 118
  has: function setOpaqueAuctionContract(address _opaqueAuction) external onlyOwner {
  says: the owner replaces the auction contract the signer is read from
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7eeeadafb417d9627c49dbe91a4e0e48f167a536'
  fn: owner()(address)
  is: '0x6C8Ee01F1f8B62E987b3D18F6F28b22a0Ada755f'
  says: the waitlist's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auctionsigner
  call: '0xd923af5d509042a3b24b711caaba8c408d4d4c23'
  fn: getSigner()(address)
  is: '0xABCDdc2312d1B91b0b1Ee811b922b2E80798B7C2'
  says: the auction contract the waitlist reads reports this signer
  for:
  - what
- id: signercode
  code: '0xabcddc2312d1b91b0b1ee811b922b2e80798b7c2'
  is: empty
  says: the signer is a plain account, with no code to answer ERC-1271
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7eeeadafb417d9627c49dbe91a4e0e48f167a536'
  is: '7973000000000000000'
  says: the waitlist holds 7.973 ETH
  for:
  - what
  - whose
- id: refunded-now
  call: '0x7eeeadafb417d9627c49dbe91a4e0e48f167a536'
  fn: refundedUserCount()(uint256)
  is: '589'
  says: 589 refunds have been paid at the block
  for:
  - what
- id: refunded-then
  call: '0x7eeeadafb417d9627c49dbe91a4e0e48f167a536'
  fn: refundedUserCount()(uint256)
  at: 17000000
  is: '589'
  says: the same count at block 17,000,000, so no refund since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7eeeadaf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kubz waitlist (refund needs a signature recovering to the signer the auction contract reports; that
    signer is a plain account; the owner replaces the auction contract with setOpaqueAuctionContract): dormant (refund
    count 589 at blocks 17,000,000 and 26,438,999; 7.97 ETH held), stated with checks. The auction proxy''s own
    setSigner (unverified) is not relied on. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidity recovers against opaqueAuction.getSigner (lines 79-87), setOpaqueAuctionContract onlyOwner rotates; signer and owner codeless; refund count and balance checks pass"
  claims: "25000853563432a35d0a97c6725c2220960da094bd8fa2dc8a1581f72eca058f"
related: []
---

## What happens

Waitlist refunds need a signature from the signer that the auction contract reports. That signer is a plain account; if it takes real code, refunds revert until the owner sets a new auction contract. The contract holds 7.97 ETH; its refund count has not moved since block 17,000,000.

## Evidence

- [checkValidity](https://etherscan.io/address/0xe57ec060c3865f05c17ac958eaf32f0939393e88#code) requires the ECDSA-recovered address to equal the auction's signer, and refund calls it.
- [setOpaqueAuctionContract](https://etherscan.io/address/0xe57ec060c3865f05c17ac958eaf32f0939393e88#code) lets the [owner](https://etherscan.io/address/0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f) point to another auction.

## Reviewer notes

### Mechanism

refund(signature) (KubzWaitlist.sol 105-112) needs a deposit, then checkValidity (74-89) recovers the signature over keccak256(msg.sender, "waitlist-refund") with OpenZeppelin ECDSA.recover and requires the result to equal opaqueAuction.getSigner(). There is no ERC-1271 branch. Under EIP-8151 a signer whose account has real code recovers to nothing, ECDSA.recover reverts, and no deposit can be refunded. The signer is read from the auction contract (storage slot 151 of the proxy, 0xd923...4c23), which reports 0xABCD...B7C2, a plain account with no code. The waitlist owner (0x6c8e...755f, an account with no code) can replace the auction contract with setOpaqueAuctionContract (115-118), so the signer can be rotated. The auction contract's own owner is the same account; its setSigner selector is present in its implementation but its source is not verified, so the card does not rely on it. Auction state is 3 (refunds open). Refunds so far: 589 of 1,222 entrants, 616 winners; the 7.973 ETH balance equals the 17 unrefunded non-winner deposits at the 0.469 ETH final price (not claimed on the card).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: checkValidity (79-87) has none.
- Ruled out: a direct path: refund always needs the signature; withdrawSales (125-134) pays only the owner and only above the refund reserve.
- Ruled out: the signer is already a contract: it has no code and nonce 0 at the block.
- Ruled out: an unused implementation: this is the proxy in use, with 589 recoveries of the signer in 2022-23 (study data); no calls in the last 90 days.
- Ruled out: another address runs the same code (the row stands for two); only this one is described.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
