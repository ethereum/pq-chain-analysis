---
id: everrise-0cd022dd-signed-shortcut-lost
format: 2
title: EverRise holders lose signed transfers after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration disables signed transfers, not direct calls; both retain the token's transfer restrictions.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  name: EverRise
  code: verified
  code_url: https://etherscan.io/address/0x0cd022dde27169b20895e0e2b2b8a33b25e63579#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa366820f4781049e0f183697252bc6cbc4fcd9e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to switch from transferFromWithPermit to direct transfers before moving to real code, subject
  to transfer limits.
evidence_level: source
checks:
- id: signed
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 895
  - 915
  has: permit(sender, _msgSender(), amount, deadline, v, r, s);
  says: Signed transfer checks permit, transfers and consumes allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 1706
  - 1744
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: Private permit checks deadline and nonce-bound digest, recovers owner and approves without ERC-1271.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 860
  - 893
  has: _transfer(_msgSender(), recipient, amount);
  says: Direct transfer and approval/transferFrom do not require signatures.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: context
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 545
  - 548
  has: return payable(msg.sender);
  says: The token uses the actual caller.
  for:
  - evidence-2
- id: guards
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 1360
  - 1466
  has: require(amount <= _maxTxAmount || isIgnoredAddress || !_isTradingEnabled,
  says: Shared transfers enforce limits with owner/ecosystem exceptions and branch into trading, swap and liquidity
    logic.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  file: EverRise.sol
  lines:
  - 1028
  - 1032
  has: function setMaxTxAmount(uint256 txAmount) external onlyOwner
  says: Owner can change the transfer maximum.
  for:
  - what
- id: owner
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: owner()(address)
  is: '0xa366820f4781049e0f183697252bc6cbc4fcd9e1'
  says: Current owner authorized to change maximum.
  for:
  - what
- id: maximum
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: maxTxAmount()(uint256)
  is: 0
  says: Maximum ordinary transfer amount is zero.
  for:
  - what
- id: trading
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: isTradingEnabled()(bool)
  is: true
  says: Trading branch enforces maximum.
  for:
  - what
- id: cooldown
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: inTradingStartCoolDown()(bool)
  is: false
  says: Startup cooldown no longer applies.
  for:
  - notes
- id: swap
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: swapAndLiquifyEnabled()(bool)
  is: true
  says: Pair-bound transfers can use swap logic.
  for:
  - notes
- id: buyback
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: buyBackEnabled()(bool)
  is: false
  says: Buyback branch is disabled at the block.
  for:
  - notes
- id: transfer-call
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xa366820f4781049e0f183697252bc6cbc4fcd9e1'
  - 1
  from: '0x9295c3289a0d924c0437436fa9fca5e34cb8acb3'
  is: true
  says: Read-only direct transfer to owner succeeds despite ordinary maximum.
  for:
  - notes
- id: approve-call
  call: '0x0cd022dde27169b20895e0e2b2b8a33b25e63579'
  fn: approve(address,uint256)(bool)
  args:
  - '0xa366820f4781049e0f183697252bc6cbc4fcd9e1'
  - 1
  from: '0x9295c3289a0d924c0437436fa9fca5e34cb8acb3'
  is: true
  says: Direct approval succeeds without a signature.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0cd022dd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EverRise checks private permit through transferFromWithPermit; transfer and approval plus transferFrom
    avoid the signature while sharing transfer restrictions. Ordinary transfers are not active at the block under
    maxTxAmount; owner and ecosystem exceptions remain, and setMaxTxAmount can reopen them. Re-rated LOW to INFORMATIONAL
    PQ-19: account migration loses the signed shortcut rather than the direct act. Author and refuter agree; no
    correction required.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry recovers the holder before shared transfer logic; direct calls avoid recovery, and pinned reads establish the stated transfer restriction and exceptions."
  claims: "a8ee64dabce8118ed3733a25d3df8351c106a396f1008cc591ac61119b398898"
related: []
---

## What happens

EverRise's signed transfers stop for holders moving to real code; direct transfers retain the same limits. Ordinary transfers are not active at the block: the maximum is zero, with owner and ecosystem exceptions; the owner can change it with setMaxTxAmount.

## Evidence

- [transferFromWithPermit](https://etherscan.io/address/0x0cd022dde27169b20895e0e2b2b8a33b25e63579#code) checks the sender's signature before transferring tokens.
- [transfer](https://etherscan.io/address/0x0cd022dde27169b20895e0e2b2b8a33b25e63579#code) uses the caller's address without a signature; the same transfer limits apply.

## Reviewer notes

### Mechanism

The externally callable signed entry is transferFromWithPermit (895-915), not permit: permit is private (1706-1744). It checks the deadline, hashes the domain, owner, spender, value and incremented nonce, recovers the owner, and installs an allowance. It then calls _transfer and consumes that allowance. transfer and approve/transferFrom provide unsigned alternatives. _transfer checks nonzero distinct endpoints, positive amount, reentrancy state, maximum amount and trading/pair restrictions. At the block trading is enabled, cooldown is over, and maxTxAmount is 0: ordinary positive transfers cannot pass, but transfers involving the owner or ecosystem addresses are exempt. setMaxTxAmount is owner-only. Pair-to-owner transfer of one unit succeeds in a pinned read-only call, as does approval. Swap handling applies on pair-bound transfers; buyback is disabled. The shared transfer machinery includes balance subtraction, fees and liquidity tracking. No claim is made that arbitrary transfers succeed. EIP-7702 delegation remains exempt from the proposed real-code restriction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the entire private permit implementation uses ecrecover with no contract-signature branch.
- Ruled out: Permanently closed path: the maximum is zero but owner/ecosystem exceptions remain, and the owner-only setMaxTxAmount setter exists. A pair-to-owner direct transfer succeeds at the block.
- Ruled out: Standalone permit: permit is private; the public shortcut is transferFromWithPermit. The prior row description was incomplete.
- Ruled out: Fixed gas or demonstrated sender-gas failure: source uses Solidity ecrecover rather than a literal gas stipend; the dossier provides no replays. This notice does not claim execution under EIP-8151.
- Ruled out: Asset ownership: priced holdings are zero in the scaffold, but no claim about all assets held is made; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
