---
id: bawkpresale-bcf7d49c-rotate-signer-before-migrating
format: 2
title: Bawk presale refund signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Refunds stop if the signer moves to real code; the live owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  name: BawkPresale
  code: verified
  code_url: https://etherscan.io/address/0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400#code
  proxy_of: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  copies: 1
  upgradeable: 'yes'
  admin: '0x80d8b8c3c8daa578a73be5a716669761a0688ec9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the refund signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  line: 164
  has: return hashVal.recover(signature) == signer;
  says: the coupon is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: refundsig
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  lines:
  - 143
  - 151
  has: _checkValidity(requester, action, _coupon)
  says: refund pays only after the coupon check passes
  for:
  - evidence-1
  - what
- id: reserve
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  lines:
  - 96
  - 98
  has: "uint32 _amount\n    ) external payable nonReentrant onlyPresaleOpening {"
  says: reserve takes only an amount and ETH, no signature
  for:
  - what
- id: window
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  line: 135
  has: block.timestamp <= refundStartDate + MAX_REFUND_PERIOD,
  says: refunds are open only up to 30 days after refundStartDate
  for:
  - what
- id: setrefund
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  lines:
  - 188
  - 195
  has: refundStartDate = _refundStartDate;
  says: the owner sets a future refund start date
  for:
  - evidence-2
  - what
- id: setsigner
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  lines:
  - 202
  - 203
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: backend
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  line: 119
  has: Signature generated from the backend
  says: coupons come from the team's backend
  for:
  - action
- id: upgrade
  source: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  file: src/BawkPresale.sol
  line: 79
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the proxy
  for:
  - action
- id: no1271
  selector: '0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - what
- id: signer
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: signer()(address)
  is: '0x99e9a99ad5ef5acd685ccd4a7be70056a78868b4'
  says: the stored coupon signer
  for:
  - what
- id: signer-code
  code: '0x99e9a99ad5ef5acd685ccd4a7be70056a78868b4'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: owner()(address)
  is: '0x80d8b8c3c8daa578a73be5a716669761a0688ec9'
  says: the owner that can replace the signer and reopen refunds
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x80d8b8c3c8daa578a73be5a716669761a0688ec9'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x80d8b8c3c8daa578a73be5a716669761a0688ec9'
  is: 5
  says: the owner has sent transactions
  for:
  - justification
- id: start
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: presaleStartDate()(uint256)
  is: 1711555200
  says: the two-day sale started on 2024-03-27 and has ended
  for:
  - what
- id: refundstart
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: refundStartDate()(uint256)
  is: 0
  says: the refund window was never opened
  for:
  - what
- id: total
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: presaleTotal()(uint32)
  is: 286
  says: 286 units were reserved
  for:
  - what
- id: price
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: unitPrice()(uint256)
  is: 28000000000000000
  says: a unit costs 0.028 ETH
  for:
  - what
- id: withdrawn
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: totalWithdrawnSales()(uint256)
  is: 8008000000000000000
  says: the owner withdrew 8.008 ETH, all 286 units' sales
  for:
  - what
- id: users
  call: '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  fn: getPresaleUsersCount()(uint256)
  is: 74
  says: 74 buyers reserved
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcf7d49c6cfce0e2ed35d1c4338dfebc235e685b'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bcf7d49c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BawkPresale EIP-1967 proxy (added for removed implementation 0x39e53ae3): refund is the only
    signed path, checked by ECDSA against the stored signer (65-byte coupons, no ERC-1271 path); buying needs no
    signature and there is no claim. Refund dormant (refundStartDate never set); the live owner can reopen it, replace
    the signer and upgrade. Holds 0 ETH after the owner withdrew sales. Re-rated LOW to INFORMATIONAL (migration
    notice). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: refund coupon ECDSA vs stored signer, buy unsigned, refunds never opened, owner withdrew sales. Dormant PQ-17 INFORMATIONAL fits."
  claims: "fb7a664cdf7031d138181afffb96640e3d56a5b94042aa1f6d7450486dae27b4"
related: []
---

## What happens

This presale refunds its 74 buyers only with a coupon the stored signer signs with ECDSA; buying needs no signature. The sale ended in 2024, refunds never opened, and the owner withdrew all sales: it holds no ETH. If refunds reopen after the signer moves to real code, coupons fail.

## Evidence

- [refund](https://etherscan.io/address/0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400#code) pays a buyer only when the recovered coupon signer equals the stored signer.
- [setSigner](https://etherscan.io/address/0x39e53ae3bee9e9fcff1aba3cf6052c072b8c2400#code) lets the owner replace the signer; setRefundStartDate reopens refunds.

## Reviewer notes

### Mechanism

The proxy delegates to BawkPresale. reserve (lines 96-114) takes ETH during the two-day sale with no signature. refund (lines 120-154) needs the presale finished, a reservation, no earlier refund, and block.timestamp <= refundStartDate + 30 days; it then builds keccak256(abi.encode(requester, action)) and _checkValidity (lines 156-165) packs (r, s, v) and compares OpenZeppelin ECDSA.recover with the stored signer. No ERC-1271 path exists. At the block refundStartDate is 0, so the window check fails; setRefundStartDate (owner) can set a future date and reopen it. The proxy holds 0 ETH: presaleTotal 286 x unitPrice 0.028 ETH = 8.008 ETH, equal to totalWithdrawnSales, so the owner took all sales through withdrawSales. A reopened refund would pay only from ETH that arrives later. setSigner (owner) replaces the signer; _authorizeUpgrade is onlyOwner, so the owner can also upgrade. The owner is an EOA with nonce 5 and no pending owner. The signer 0x99e9a99a has no code and nonce 0; the source comment says coupons come from the team's backend.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _checkValidity uses ECDSA.recover only (line 164) and the implementation has no isValidSignature selector.
- Ruled out: a signed buy or claim path: reserve takes no signature and the contract has no claim function; refund is the only signed path.
- Ruled out: a path closed for good: the live owner can reopen refunds with setRefundStartDate and replace the signer; the refund path is dormant, not closed.
- Ruled out: the implementation 0x39e53ae3 is not used alone; this card is about the proxy, whose state was read through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
