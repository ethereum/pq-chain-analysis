---
id: zklinkfastpool-bdc4dd4d-fixed-signer
format: 2
title: zkLink fast pool locks if two of its three fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if two of the three signers move their own accounts to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  name: ZklinkFastPool
  code: verified
  code_url: https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1423325
  whose: operator
  basis: held
activity:
  txs_90d: 482
impact: funds-locked
action: Keep at least two of the three pool signer keys without real code, or move the pool's funds out first.
evidence_level: source
checks:
- id: recover-eth
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  lines:
  - 135
  - 137
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: withdrawETH recovers each signature with ECDSA and requires an allowed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-erc20
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 226
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: fastTransferErc20 recovers each signature with ECDSA
  for:
  - evidence-1
  - what
- id: fixed
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  lines:
  - 92
  - 97
  has: signers = allowedSigners;
  says: the constructor stores the three signers; the only write to signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: s0
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0xa783ac7cb07f4750cacf51757bf51e27124faf6c'
  says: first signer
  for:
  - evidence-2
  - justification
  - what
- id: s1
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0x6b4c1234b4d58f014a401311aed28b4e8085f9eb'
  says: second signer
  for:
  - evidence-2
  - justification
  - what
- id: s2
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: signers(uint256)(address)
  args:
  - '2'
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: third signer
  for:
  - evidence-2
  - justification
  - what
- id: s3
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: signers(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there are only three signers
  for:
  - notes
- id: c0
  code: '0xa783ac7cb07f4750cacf51757bf51e27124faf6c'
  is: empty
  says: first signer has no code
  for:
  - notes
- id: c1
  code: '0x6b4c1234b4d58f014a401311aed28b4e8085f9eb'
  is: empty
  says: second signer has no code
  for:
  - notes
- id: c2
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: third signer has no code
  for:
  - notes
- id: fast-pay
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 302
  has: require(address(this).balance >= params.amount
  says: fast transfers pay zkLink from the pool's own balance
  for:
  - whose
- id: autoclaim
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 314
  has: IZkLink(to).withdrawPendingBalance(payable(address(this)), tokenId, pendingBalance);
  says: the pool claims the repaid balance back to itself
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-bdc4dd4d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: zkLink fast pool: payouts need 2 of 3 signers fixed in the constructor (live, no code), no setter,
    no ERC-1271, no direct path; the pool pays from its own USDT (whose = operator from the source lines). Locks
    once two signers take real code. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: A pool operator can submit the withdrawal or fast transfer after two distinct allowed signers' wallets vouch in that transaction. The caller need not be a signer."
related: []
---

## What happens

zkLink's fast pool pays out only with ECDSA signatures from two of three signers fixed at deployment. No function replaces them, and no path pays on a signer's direct call. Once two signers take real code its funds lock; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawETH](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) recovers each signature with ECDSA and requires an allowed signer; the others do the same.
- [The constructor](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) stores three signers that cannot be changed.

## Reviewer notes

### Mechanism

withdrawETH (ZklinkFastPool.sol 118-148), withdrawErc20, fastTransferErc20 and fastTransferETH each require at least two distinct signer addresses, recover every signature with ECDSA.recover, require it to equal the named signer and isAllowedSigner (line 135-137, 180, 226, 293). The signers array is set once in the constructor (line 97) to exactly three addresses; no function writes it. No function checks msg.sender, so a signer cannot act by direct call. At the block signers(0..2) are 0xa783ac7c..., 0x6b4c1234... and 0x22c89137..., all without code. Pool funds are the operator's fast-withdrawal liquidity: fastTransfer pays zkLink from the pool's balance and claims the pending balance back to the pool itself. isValidSignature accepts only signers[0], a separate ERC-1271 use. claimFromZklink sends only zkLink pending balances, not the pool's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer setter or upgrade: none in the source; no proxy (tool facts).
- Ruled out: a direct-call path: no msg.sender comparison in the payout functions.
- Ruled out: a fourth signer: signers(3) reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
