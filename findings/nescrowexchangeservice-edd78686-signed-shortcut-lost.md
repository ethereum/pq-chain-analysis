---
id: nescrowexchangeservice-edd78686-signed-shortcut-lost
format: 2
title: "Nescrow ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  name: NescrowExchangeService
  code: verified
  code_url: https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code
  copies: 2
  family: 36c3693a72ab7f2fb91148670eb2f1ab
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
- id: trade-maker
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 252
  has: == addresses[0]);
  says: the order signature must be the maker's
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 255
  has: == addresses[1]);
  says: the trade signature must be the taker's
  for:
  - evidence-1
  - what
- id: transfer-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 117
  has: require(fromUser == signer);
  says: the transfer signature must be the sender's
  for:
  - evidence-1
  - what
- id: tips-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 101
  has: require(fromUser == signer);
  says: the tips transfer signature must be the sender's
  for:
  - evidence-1
  - what
- id: wadmin-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 133
  has: require(user == signer);
  says: the admin withdrawal signature must be the user's
  for:
  - evidence-1
  - what
- id: withdraw-body
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 144
  has: function withdraw(address token, uint256 amount) public {
  says: the direct withdrawal
  for:
  - action
  - evidence-2
  - what
- id: withdraw-lock
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 147
  has: require(tradesLocked[msg.sender] > block.number);
  says: withdraw needs the caller to have locked trades
  for:
  - evidence-2
  - justification
  - what
- id: lock-set
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 220
  has: tradesLocked[user] = block.number + 20000;
  says: tradesLock opens the window for the caller
  for:
  - action
  - what
- id: withdraw-send
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 151
  has: require(msg.sender.send(toTokenAmount(address(0), amount)));
  says: ETH leaves by send
  for: [action, justification, what, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: Delegation still recovers. Real code needs a prior vouch in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-edd78686, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NescrowExchangeService: trade requires the maker''s and taker''s ecrecover signatures (NescrowExchangeService.sol
    252, 255), and transfer (117), transferTips (101) and withdrawAdmin (133) require the depositor''s; no ERC-1271
    selector in the runtime code. withdraw (144) pays the caller''s own balance without a signature after the caller
    calls tradesLock (147, 220), so a depositor with real code keeps a direct exit; its ETH payout is msg.sender.send
    (151), a 2,300-gas transfer, hence impact funds-locked as on the filed IDEX-style exchange 0x01330204 card.
    INFORMATIONAL PQ-19. Draft written by the reader; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade checks maker and taker ecrecover at 252 and 255, transfer, transferTips and withdrawAdmin the depositor at 117, 101 and 133; withdraw at 144 pays the caller after tradesLock, ETH by send at 151"
  claims: "047d48ade4497b3de8130bc40d4c8138981e36fc60595993ab9c7b765819a3fd"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "8b38ba48753a2e0a5a5ea7b977db2f7b93881c9182d83e30041a71d8d67d22be"
related: []
---

## What happens

withdraw pays while the caller's lock is open. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code) requires the maker's and the taker's recovered signatures and is limited to admins; [transfer](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code), transferTips and withdrawAdmin likewise need the depositor's signature.
- [withdraw](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code) pays the caller its own balance with no signature while its trade lock remains open.

## Reviewer notes

### Mechanism

withdraw pays while the caller's lock is open. ETH leaves by send. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
