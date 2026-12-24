---
id: swapbonddepository-c04c82c1-withdraw-needs-no-code
format: 2
title: 'Bond holders whose account has code cannot redeem their own SWAP bonds'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a holder moves its account to code; then its own call to redeem is refused.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b"
  name: "SwapBondDepository"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe992aaece64dc15746021bb0f568a3f5c9797d00"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Redeem before the account moves to code; for a holder that is refused, redeem from another whitelisted account.'
evidence_level: onchain
checks:
- id: gate
  source: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  file: contracts/BondDepository.sol
  line: 117
  has: require(!isContract(_addr), "Contract address");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  file: contracts/BondDepository.sol
  line: 363
  has: size := extcodesize(_addr)
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: wl
  source: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  file: contracts/BondDepository.sol
  line: 109
  has: require(whitelist[_msgSender()], "Not Whitelisted");
  says: only a whitelisted account can redeem
  for:
  - what
  - notes
- id: pay
  source: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  file: contracts/BondDepository.sol
  line: 306
  has: return sendTo( _recipient, info.payout ); // pay user everything due
  says: redeem sends the bond to its recipient, not to the caller
  for:
  - what
  - notes
- id: bond
  call: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  data: '0x1a36daed000000000000000000000000000000000000000000000000000000000000000200000000000000000000000039a9b9bbf216000b8a7c7d117737f0075ab8fce6'
  is: '0x000000000000000000000000000000000000000000000125480ff9edafbe138800000000000000000000000000000000000000000000000000000000004f1a0000000000000000000000000000000000000000000000000000000000621622e7000000000000000000000000000000000000000000000000000000000009f59d'
  says: 0x39a9b9bb has a bond of 5,410.09 SWAP
  for:
  - evidence-2
  - notes
- id: plain
  call: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  data: '0x1e9a695000000000000000000000000039a9b9bbf216000b8a7c7d117737f0075ab8fce60000000000000000000000000000000000000000000000000000000000000002'
  from: '0x39a9b9bbf216000b8a7c7d117737f0075ab8fce6'
  is: '0x000000000000000000000000000000000000000000000125480ff9edafbe1388'
  says: an account without code can redeem its bond
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  data: '0x1e9a695000000000000000000000000039a9b9bbf216000b8a7c7d117737f0075ab8fce60000000000000000000000000000000000000000000000000000000000000002'
  from: '0x39a9b9bbf216000b8a7c7d117737f0075ab8fce6'
  override:
    '0x39a9b9bbf216000b8a7c7d117737f0075ab8fce6':
      code: '0x00'
  reverts_with: Contract address
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xcc4304a31d09258b0029ea7fe63d032f52e44efe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b'
  is: 186772516901334496505744
  says: the contract holds 186,772.52 SWAP
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem refuses a coded caller and pays an uncoded one; bondInfo and percentVestedFor give seven vested bonds for six accounts, 186,772.52 SWAP; the whitelisted redeem is the repair."
  claims: "047e476526221078cd512e28e202a6ce59d6751945dc9119defbb5ecc340421f"
related: []
---

## What happens

This contract owes SWAP tokens to 6 accounts that bought bonds. It pays them in redeem, which only a whitelisted account without code can call. A holder whose account moves to code can no longer redeem its own bond; another whitelisted account can redeem it for the holder as a repair.

## Evidence

- [redeem](https://etherscan.io/address/0xc04c82c1d8931c95b164d2c58ca0cc09f8a2cc8b#code) refuses a caller that has code, with "Contract address".
- [A bond holder](https://etherscan.io/address/0x39a9b9bbf216000b8a7c7d117737f0075ab8fce6) with 5,410.09 SWAP due can redeem it today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem carries onlyWhitelisted and notContract on the caller, checks that the bond has vested, and sends the whole bond to the recipient the caller names. That is the repair: another whitelisted account can redeem a refused holder's bond for it. The holder can't do it itself, and nothing obliges the other account to. The owner can add an account to the whitelist with updateWhitelist.

At the block, 7 vested bonds are open, 186,772.52 SWAP in all, for 6 accounts; 5 of these accounts are whitelisted, and none of them has code. The contract holds 186,772.52 SWAP. SWAP has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x39a9b9bb, which has no code, can redeem its bond, and is refused once it has one byte of code.
- Every depositor and term in the contract's deposit calls was read from bondInfo and percentVestedFor at the block: seven fully vested bonds, 186,772.52 SWAP in all, for six accounts; five of those accounts are whitelisted. The contract holds 186,772.52 SWAP.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: the question is answered (the lead on #4710, 03:52 UTC): an exit counts only if the holder can use it itself, so the entry stays. The whitelisted redeem is named as the repair.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
