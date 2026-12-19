---
id: waitlist-74699d5f-rotate-signer-before-migrating
format: 2
title: Waitlist refunds stop if the auction's signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can first point the waitlist at a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  name: Waitlist
  code: verified
  code_url: https://etherscan.io/address/0x2d1066dc59c767082b6b01adec8f03dea3b7aab9#code
  proxy_of: '0x2d1066dc59c767082b6b01adec8f03dea3b7aab9'
  copies: 7
  family: 11591c5eff841ce1b4c2068524a631bf
  upgradeable: 'yes'
  admin: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
value:
  usd: 18046
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Point the waitlist at an auction contract reporting a new signer before the signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x2d1066dc59c767082b6b01adec8f03dea3b7aab9'
  file: contracts/Waitlist.sol
  lines:
  - 79
  - 86
  has: ) == blindAuction.getSigner(),
  says: the recovered address must equal the signer the auction reports
  for:
  - evidence-1
  - justification
  - what
- id: refund
  source: '0x2d1066dc59c767082b6b01adec8f03dea3b7aab9'
  file: contracts/Waitlist.sol
  lines:
  - 105
  - 112
  has: checkValidity(signature, "waitlist-refund");
  says: a refund needs the signer's signature and pays the depositor the final price
  for:
  - what
  - whose
- id: setauction
  source: '0x2d1066dc59c767082b6b01adec8f03dea3b7aab9'
  file: contracts/Waitlist.sol
  lines:
  - 115
  - 118
  has: function setBlindAuctionContract(address _blindAuction) external onlyOwner {
  says: the owner can replace the auction contract that names the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  fn: owner()(address)
  is: '0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f'
  says: the owner of the waitlist
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  nonce: '0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f'
  is: 2429
  says: the owner is an account that has sent transactions
  for:
  - action
- id: signer
  call: '0x4f011b623eda3b7ad64c0ee506812dc1b98e1a33'
  fn: getSigner()(address)
  is: '0xa974c24cde3b8519566311c5c3e7b8ea74fea05b'
  says: the signer the auction reports
  for:
  - what
- id: price
  call: '0x4f011b623eda3b7ad64c0ee506812dc1b98e1a33'
  fn: getFinalPrice()(uint256)
  is: 5000000000000000000
  says: each refund is 5 ETH
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  is: 10000000000000000000
  says: the waitlist holds 10 ETH
  for:
  - what
  - whose
- id: entered
  call: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  fn: getUsersCountEnteredWaitlist()(uint256)
  is: 106
  says: 106 depositors entered
  for:
  - what
  - whose
- id: winners
  call: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  fn: winnersCount()(uint256)
  is: 5
  says: 5 of them won
  for:
  - what
  - whose
- id: refunded
  call: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  fn: refundedUserCount()(uint256)
  is: 99
  says: 99 of the 101 others have been refunded
  for:
  - what
  - whose
- id: earlier
  call: '0x74699d5fb553afed0360a6a266981dcd98d9dfa4'
  fn: refundedUserCount()(uint256)
  is: 99
  at: 15700000
  says: the same 99 refunds had run by block 15,700,000 (October 2022)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74699d5f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Waitlist proxy (verified implementation): a depositor''s 5 ETH refund needs a signature that
    ECDSA recovers to the signer its auction contract reports (getSigner), no ERC-1271; the owner, live, can point
    it at another auction with setBlindAuctionContract, and the auction has its own setSigner. A signer that takes
    real code stops refunds: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact funds-locked
    (the 10 ETH held is exactly the two unpaid refunds, which withdrawSales holds back). Dormant: 99 refunds ran
    by late 2022 and none since; the auction has ended. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund needs ECDSA.recover == blindAuction.getSigner() (Waitlist.sol:79-86,105-112) and setBlindAuctionContract (115-118) swaps the signer; the node reads 10 ETH, 106/5/99 and state 3"
  claims: "00713c668bc793044c4e20ecd48abb07b4b12ccffb9ae4450ebe7f0ea7cc92e5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositors lose refunds signed by the auction's signer; the owner replaces that signer by pointing the waitlist at a new auction with setBlindAuctionContract, a plain onlyOwner call that recovers no signature (Waitlist.sol 115-118, check setauction), and the owner is a live account, so it can act after its signer has code."
related: []
---

## What happens

This waitlist refunds a depositor's 5 ETH only with a signature from the signer its auction contract reports. It holds 10 ETH, the refunds of two depositors; 99 refunds ran by late 2022 and none since. If the signer's account takes real code, refunds fail; an EIP-7702 delegation keeps working.

## Evidence

- [checkValidity](https://etherscan.io/address/0x2d1066dc59c767082b6b01adec8f03dea3b7aab9#code) compares the ECDSA-recovered address with the auction's getSigner().
- [setBlindAuctionContract](https://etherscan.io/address/0x2d1066dc59c767082b6b01adec8f03dea3b7aab9#code) lets the owner switch the auction contract, and with it the signer.

## Reviewer notes

### Mechanism

refund (Waitlist.sol 105-112) needs the auction ended, a deposit, no earlier refund, and checkValidity (74-89): ECDSA.recover of the signed hash of (msg.sender, 'waitlist-refund') must equal blindAuction.getSigner(). It then sends getFinalPrice() (5 ETH) by call. The auction at 0x4f011b623eda3b7ad64c0ee506812dc1b98e1a33 reports state 3 (ended) and signer 0xa974c24cde3b8519566311c5c3e7b8ea74fea05b, an account with no code and nonce 0. setBlindAuctionContract (115-118, onlyOwner) replaces the auction, hence the signer; the owner is an EOA with nonce 2429. withdrawSales (125-134) reserves (non-winners - refunded) x price: 106 entered, 5 winners, 99 refunded, so 10 ETH is reserved and the owner cannot withdraw it.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: checkValidity has none (lines 74-89).
- Ruled out: an owner exit for the reserved refunds: withdrawSales subtracts the unrefunded depositors' reserve (lines 125-134), leaving 0 of the 10 ETH.
- Ruled out: a signer setter on the auction contract: selectors setSigner(address) and updateSigner(address) are not in its proxy code; its implementation was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
