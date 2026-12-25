---
id: ethmagic-b592003f-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take ETH out of this investment contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb592003f9e25d28bc8d18b1a06cecdb989dac509"
  name: "ETHMagic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb592003f9e25d28bc8d18b1a06cecdb989dac509#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8eeb19a1dc0f2d7e40ac05f7292ea9482d00e28c"
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  file: ETHMagic.sol
  line: 359
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  file: ETHMagic.sol
  line: 358
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  file: ETHMagic.sol
  line: 568
  has: userAddress.transfer(money);
  says: the exit pays the user
  for:
  - what
  - notes
- id: plain-stake
  call: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  data: '0xf4d508ec00000000000000000000000090ad8fcb4d41ec267f726ee2e9e524a71641dbad00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000058d15e17628000000000000000000000000000000000000000000000000000000d529ae9e860000000000000000000000000000000000000000000000000000058d15e17628000000000000000000000000000000000000000000000000000000d529ae9e8600000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000005d99c8890000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000008343833383636313300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000083838383838383838000000000000000000000000000000000000000000000000'
  says: 0x90ad8fcb has 1.02875 ETH on record
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  data: '0xbe040fb0'
  from: '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  data: '0xbe040fb0'
  from: '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad'
  override:
    '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad': &id001
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  is: 4999999999999999
  says: the contract holds 0.005 ETH
  for:
  - whose
  - notes
- id: also-1
  call: '0xb592003f9e25d28bc8d18b1a06cecdb989dac509'
  data: '0x959499b6'
  from: '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad'
  override:
    '0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad': *id001
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse coded callers; admin getBalance noted; no other user payout."
  claims: "1c7de5642106cbc03883784625d2672219d2add63cad793682967c39dde49f1d"
related: []
---

## What happens

This investment contract pays users back in redeem and pays their profits in withdrawProfit. Both refuse a caller that has code. A user whose account moves to code can no longer take ETH out.

## Evidence

- [redeem](https://etherscan.io/address/0xb592003f9e25d28bc8d18b1a06cecdb989dac509#code) refuses any caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x90ad8fcb4d41ec267f726ee2e9e524a71641dbad) that has 1.02875 ETH on record can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit both compare the caller with tx.origin and read its code size, and pay the caller what is on record for it, or what the contract holds when that is less. An admin can also take ETH out with getBalance; nothing obliges it to pay a user.

At the block, 2 users have 1.03875 ETH of released investments and profits on record; none of them has code. The contract holds 0.005 ETH and pays at most what it holds. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x90ad8fcb, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and what the contract's own view says it can take out and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
