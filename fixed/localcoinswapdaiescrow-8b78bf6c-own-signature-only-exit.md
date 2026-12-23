---
id: localcoinswapdaiescrow-8b78bf6c-own-signature-only-exit
format: 2
title: 'LocalCoinSwap escrow: traders with real code lose dispute signing'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves to real code; the owner can still pay out a trade directly.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  name: LocalCoinSwapDaiEscrow
  code: verified
  code_url: https://etherscan.io/address/0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83#code
  copies: 1
  upgradeable: 'no'
  admin: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out open trades of parties whose accounts take real code with transferToken from the owner key.
evidence_level: source
checks:
- id: sig
  source: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  file: LocalCoinSwapDaiEscrow.sol
  line: 661
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: party
  source: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  file: LocalCoinSwapDaiEscrow.sol
  line: 206
  has: require(_signature == _buyer || _signature == _seller
  says: the dispute needs the buyer's or seller's signature
  for:
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  file: LocalCoinSwapDaiEscrow.sol
  lines:
  - 689
  - 694
  has: _tokenContract.transfer(_transferTo, _value);
  says: the owner can move any token held
  for:
  - action
  - justification
- id: owner
  call: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  fn: owner()(address)
  is: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
  says: owner is set
  for:
  - action
  - justification
- id: ownercode
  code: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
  is: empty
  says: owner is a key
  for:
  - notes
- id: bal
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  is: '38542867439078220000'
  says: DAI held
  for:
  - what
  - whose
- id: fees
  call: '0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83'
  fn: feesAvailableForWithdraw()(uint256)
  is: '38542867439078220000'
  says: all DAI held is fees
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
- who: r-8b78bf6c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalCoinSwap DAI escrow: resolveDispute is arbitrator-only and needs a buyer''s or seller''s
    ECDSA signature (no ERC-1271); the live owner moves any DAI with transferToken; the 38.54 DAI held is all fees,
    no trade open: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-16. Refuter agreed.'
related: []
---

## What happens

The arbitrator resolves a disputed DAI trade only with an ECDSA signature by its buyer or seller. A trader whose account takes real code can no longer give that signature; an EIP-7702 delegation keeps working. At the block it holds only the operator's 38.54 DAI of fees and had no calls in 90 days.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x8b78bf6c12e35b9dfee7a97eb8899eef615a0b83#code) recovers the signer with ecrecover and requires the buyer or the seller.

## Reviewer notes

### Mechanism

resolveDispute (lines 191-228) is onlyArbitrator and recovers an ecrecover signature over (tradeID, INSTRUCTION_RESOLVE) that must equal the buyer or the seller (line 206). recoverAddress (line 661) is plain ecrecover. The owner's transferToken (lines 689-694) moves any DAI held without a signature. DAI balance equals feesAvailableForWithdraw, so no escrowed trade is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Escrowed user funds at the block: the DAI balance equals feesAvailableForWithdraw (38.54 DAI), so none.
- Ruled out: An ERC-1271 path: recoverAddress is plain ecrecover.
- Ruled out: Trade creation needs the relayer's signature (line 124); the relayer is a live EOA the owner can replace with setRelayer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
