---
id: contract-bf96042d-rotate-signer-before-migrating
format: 2
title: Dice game COO must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the COO moves its own account to real code; the CEO can then set a new COO.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  code: decompiled
  code_url: code/0x6a915396ed9b1c0b06358291c00a9519f997c52d964d0fd09d22fcfc9b8eb5ae.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 25838
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the COO with setCOO before moving the COO account to real code; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: msg
  bytecode: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the code holds the revert text of the signature check
  for:
  - evidence-1
  - justification
  - what
- id: place
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: placeBet(uint256,uint256,uint256,uint256,bytes32,bytes32,uint8)
  says: placeBet is in the dispatcher
  for:
  - what
- id: settle
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: settleBet(uint256,bytes32)
  says: settleBet is in the dispatcher
  for:
  - what
- id: refund
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: refundBet(uint256)
  says: refundBet is in the dispatcher
  for:
  - what
- id: setcoo
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: setCOO(address)
  says: setCOO is in the dispatcher
  for:
  - action
  - evidence-1
  - justification
  - what
- id: coo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: cooAddress()(address)
  is: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  says: the COO at the block
  for:
  - justification
  - what
- id: ceo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: ceoAddress()(address)
  is: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  says: the CEO at the block
  for:
  - action
  - justification
- id: ceocode
  code: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  is: empty
  says: the CEO has no code
  for:
  - justification
- id: coocode
  code: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: empty
  says: the COO has no code
  for:
  - notes
- id: paused
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: paused()(bool)
  is: 'false'
  says: the game is not paused
  for:
  - what
- id: locked
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: lockedInBets()(uint256)
  is: '14192244584106369819'
  says: 14.19 ETH counted as open bets
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  is: '14318324298891615972'
  says: the game holds 14.32 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-bf96042d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified dice contract: placeBet needs the COO''s ECDSA signature; the CEO (live, no code) can
    replace the COO with setCOO; settling and refunds are direct COO calls with no signature: liveness. Moved to
    rotate-signer-before-migrating, PQ-17, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

Each new bet needs an ECDSA signature from the COO, a role the CEO can replace. If the COO's account takes real code, new bets stop; the COO still settles and refunds bets by direct calls. The game is not paused and holds 14.32 ETH, 14.19 ETH of it counted as open bets.

## Evidence

- [Bytecode](https://etherscan.io/address/0xbf96042d61937b1686b81557c3a92806f1727ecf#code) of placeBet compares the recovered signer with cooAddress, which setCOO replaces.

## Reviewer notes

### Mechanism

From the decompiled code: placeBet (selector 0x227ada37, payable) checks the commit block, recovers the signature with ecrecover and requires the result to equal cooAddress (storage slot 2), else reverts with 'ECDSA signature is not valid.'. It reads no caller. settleBet and refundBet require msg.sender == cooAddress and need no signature. setCOO, callable by the CEO, rewrites slot 2. The CEO and COO are accounts without code at the block; the COO is the only address recovered in the contract's 1,016 recorded recoveries.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a COO with code: placeBet compares the recovered address directly.
- Ruled out: a fixed signer: setCOO lets the CEO replace the COO.
- Ruled out: funds locked by the change: settleBet and refundBet are direct COO calls, withdrawBalance a direct CFO call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
