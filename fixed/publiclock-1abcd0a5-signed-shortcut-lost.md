---
id: publiclock-1abcd0a5-signed-shortcut-lost
format: 2
title: Unlock lock key managers whose accounts take real code lose signed refunds
status: confirmed
severity: INFORMATIONAL
justification: Only the signed cancel-for-another path stops; the key manager can still cancel and refund by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  name: PublicLock
  label: 'created by Unlock Protocol: Unlock Contract'
  code: verified
  code_url: https://etherscan.io/address/0xec1a297adf79b5128540cef25a6e4dc6cd0f758c#code
  proxy_of: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  copies: 97
  family: 1a5ef08095596901c81be1170d03d847
  upgradeable: 'no'
value:
  usd: 4782
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell key managers to cancel keys with cancelAndRefund directly once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  file: PublicLock.sol
  lines:
  - 2841
  - 2848
  has: ) == _keyManager, 'INVALID_SIGNATURE'
  says: the off-chain approval is recovered with ecrecover and must equal the key manager
  for:
  - evidence-1
  - justification
  - what
- id: signedfn
  source: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  file: PublicLock.sol
  lines:
  - 2951
  - 2958
  has: consumeOffchainApproval(
  says: cancelAndRefundFor runs the signature check
  for:
  - justification
  - what
- id: direct
  source: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  file: PublicLock.sol
  lines:
  - 2935
  - 2937
  has: onlyKeyManagerOrApproved(_tokenId)
  says: cancelAndRefund is open to the key manager by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refund
  source: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  file: PublicLock.sol
  line: 3048
  has: _transfer(tokenAddress, _keyOwner, refund);
  says: the refund goes to the key owner
  for:
  - what
- id: version
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: publicLockVersion()(uint256)
  is: '7'
  says: the address runs PublicLock version 7
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  is: '2650000000000000000'
  says: the lock holds 2.65 ETH
  for:
  - notes
- id: supply
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: totalSupply()(uint256)
  is: '53'
  says: 53 keys were sold
  for:
  - what
  - whose
- id: price
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: keyPrice()(uint256)
  is: '50000000000000000'
  says: a key costs 0.05 ETH; 53 x 0.05 = 2.65 ETH held
  for:
  - whose
- id: last-key-expiry
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: keyExpirationTimestampFor(address)(uint256)
  args:
  - '0x7a4c31742f8f3f8724b46d3cc474cecba7ef6829'
  is: '1629228516'
  says: the latest-expiring key (id 53) expired on 2021-08-17
  for:
  - what
- id: last-key-invalid
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: getHasValidKey(address)(bool)
  args:
  - '0x7a4c31742f8f3f8724b46d3cc474cecba7ef6829'
  is: 'false'
  says: the latest-expiring key is no longer valid
  for:
  - what
  - whose
- id: alive
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: isAlive()(bool)
  is: 'true'
  says: keys can still be bought
  for:
  - what
- id: beneficiary-manager
  call: '0x1abcd0a592e6a389d30a075222b61ce62d3d704c'
  fn: isLockManager(address)(bool)
  args:
  - '0x7a39dbd5aebd44213fe2fb04a4d04c421eb057f1'
  is: 'true'
  says: the beneficiary is a lock manager
  for:
  - notes
- id: withdraw-to-beneficiary
  source: '0xec1a297adf79b5128540cef25a6e4dc6cd0f758c'
  file: PublicLock.sol
  lines:
  - 1664
  - 1684
  has: _transfer(_tokenAddress, beneficiary, amount);
  says: withdraw sends the balance to the beneficiary
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1abcd0a5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: every key has expired (the last in 2021), so the 2.65 ETH (53 x 0.05 ETH) is the beneficiary''s
    withdrawable revenue: value.whose should be operator; The card should state the dormancy: no valid key and no
    calls in 90 days; a new key purchase would reopen the path (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PublicLock v7 clone (implementation 0xec1a297a, verified): a key manager whose account takes
    real code can no longer sign a cancelAndRefundFor approval (ecrecover only, lines 2841-2848) but still cancels
    directly (cancelAndRefund, onlyKeyManagerOrApproved): Re-rated from LOW to INFORMATIONAL PQ-19. The refuter''s
    objections are corrected: the card now says it is dormant (all 53 keys expired by 2021-08-17; keys still on
    sale) and whose = operator (the 2.65 ETH is key sales that withdraw pays the beneficiary).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing source and call checks: cancelAndRefundFor needs the key manager's ecrecover signature, while cancelAndRefund stays open by a direct call, so PQ-19 migration-notice INFORMATIONAL with impact liveness fits; whose operator is backed (expired keys, 53 x 0.05 ETH, withdraw to beneficiary)."
  claims: "d41172b920454ea94c00088b76fefe9c38f0d2ff2c8c759bd46baa01ce0879cd"
related: []
---

## What happens

This lock lets anyone cancel a key and refund its owner with the key manager's ECDSA-signed approval. A key manager with real code can no longer sign it but still cancels directly; a 7702 delegation keeps working. It is dormant: all 53 keys expired, though keys can still be bought.

## Evidence

- [consumeOffchainApproval](https://etherscan.io/address/0xec1a297adf79b5128540cef25a6e4dc6cd0f758c#code) requires the ECDSA-recovered address to equal the key manager; cancelAndRefund needs no signature.

## Reviewer notes

### Mechanism

The address is a clone of PublicLock version 7 (publicLockVersion returns 7). cancelAndRefundFor runs the consumeOffchainApproval modifier, which recovers the signer with the ecrecover builtin (all gas forwarded, no fixed amount) over the eth-signed hash of getCancelAndRefundApprovalHash(keyManager, msg.sender) and requires it to equal _keyManager; it then cancels the key and _cancelAndRefund sends the refund to the key owner. cancelAndRefund does the same act when called by the key manager or an approved address (onlyKeyManagerOrApproved). The lock holds 2.65 ETH (tokenAddress is zero, so refunds are in ETH) and 53 keys at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 97 addresses run this code.
- Ruled out: an ERC-1271 path: consumeOffchainApproval has none (lines 2833-2852).
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin, which forwards all gas.
- Ruled out: another recovery: the ECDSA library's recover is defined but the modifier is the only caller of ecrecover in use (line 2842).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
