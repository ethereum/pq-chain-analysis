---
id: contract-e1813a8d-fixed-gas-recovery
format: 2
title: 'This betting game: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  code: bytecode
  code_url: https://etherscan.io/address/0xe1813a8da9027e3d5c2d714cb7cde74350117a81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Retire this game and tell players not to bet: a draw completes only if Provable answers and warms the signer.'
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 60405188815287602082015286604082015285606082015260208160808360006001610bb8f1
  says: the recovery routine writes hash, v, r, s to free memory and calls precompile 0x01 with a constant 3,000
    gas, output to the same buffer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifysig
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 61197a8b601b878761226f56
  says: the signature check calls the fixed-gas recovery routine (v = 27; a second call at 0x1a07 uses v = 28)
  for:
  - evidence-1
  - justification
  - what
- id: proof-fails
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 611879565b15156111ca576000985061121f56
  says: the proof verification returns false when the signature check fails
  for:
  - evidence-1
  - justification
- id: callback-revert
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 5b61042e828585610429610bc9565b610c72565b905080151561043c57600080fd
  says: the callback runs the proof verification and reverts when it returns false
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback-selector
  selector: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the oracle's callback with a proof
  for:
  - evidence-1
- id: payout
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 600a546000908152600c602052604090205460075481151561061457fe5b04
  says: distributePrizes divides the pot by the number of bets on the drawn number, and fails when that number is
    zero
  for:
  - what
- id: bet-adds
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: '600880546001019081905560078054340190'
  says: bet counts the bet and adds the bettor's ETH to the pot
  for:
  - whose
- id: winner-unset
  call: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  fn: numberWinner()(uint256)
  is: 0
  says: no number has been drawn
  for:
  - what
- id: bets-zero
  call: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  fn: numberOfBets()(uint256)
  is: 0
  says: no bets are open in the current round
  for:
  - what
- id: total-zero
  call: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  fn: totalBet()(uint256)
  is: 0
  says: the pot is empty
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: no-proxy
  storage: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oracle-a-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the oracle's first known callback sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: oracle-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: it has sent none since
  for:
  - what
- id: oracle-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the oracle's second known callback sender was at 63,418 in August 2021
  for:
  - what
- id: oracle-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: it was at 63,426 in January 2022
  for:
  - what
- id: oracle-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent none since January 2022
  for:
  - what
- id: cb-sender
  bytecode: '0xe1813a8da9027e3d5c2d714cb7cde74350117a81'
  has: 122f565b600160a060020a031633600160a060020a031614151561046b57
  says: the callback compares the caller with the cbAddress() result and stops when they differ
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-e1813a8d, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified betting game (disassembly): the oracle callback''s proof check recovers a signature
    with a fixed 3,000 gas, below EIP-8151''s 3,200 minimum, so every callback reverts after activation; prizes
    need a drawn number, the only other exit; no selfdestruct, owner function or proxy. PQ-14 with no update path
    is CRITICAL whatever it holds (re-rated from HIGH). Holds 0 bets and 0 ETH today; the refuter showed a full
    round can still be filled, so bets can be locked. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode check shows the 3,000-gas recovery on the callback's proof path; no proxy, no upgrade; PQ-14 with no update path is CRITICAL by rule"
  claims: "64d4ea033d9aa7faa328d545b132e945e4cb00b76d779981e127b0de30a14904"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (0x0448-0x046a) checks CALLER against subroutine 0x122f, which makes the only cbAddress() call; both callback selectors reach it, so only Provable's sender draws"
  claims: "59720131354239cf7c44e4129e658c89887eeaf212970db5b7599e7bc49cddbe"
related: []
---

## What happens

This betting game's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and a full round's bets would stay. Provable's known senders are silent since early 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xe1813a8da9027e3d5c2d714cb7cde74350117a81#code) gives the recovery a fixed 3,000 gas, and the callback reverts when the proof check fails.

## Reviewer notes

### Mechanism

Unverified Solidity 0.4 code built on the Oraclize (Provable) random-number API. __callback(bytes32,string,bytes) (selector 0x38bbfa50, body at 0x0325) checks the proof starts with 'L','P',1, then runs the proof verification at 0x0c72 and reverts when it returns false (0x042e-0x043b). The verification calls verifySig (0x1879) at 0x11b7 and returns false when it fails (0x11bb-0x11c9). verifySig calls the recovery routine 0x226f with v=27, then v=28, and compares the low 20 bytes of the output word with the address of the expected public key. Routine 0x226f writes the hash, v, r, s at the free-memory pointer and calls precompile 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL), output to the same buffer; on failure the buffer still holds the hash, so the comparison fails. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, every callback reverts and numberWinner is never set. The pot (totalBet, slot 7, added in bet at 0x05c9) leaves only through distributePrizes (0x05e4), which divides totalBet by the count of bets on numberWinner; with numberWinner 0 that count is zero and the division hits INVALID. The sender check (msg.sender == cbAddress) comes after the proof check (0x044f-0x046a).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty, upgradeTo is absent, the tool found no DELEGATECALL; the disassembly has no SELFDESTRUCT and no owner function, so there is no rescue or refund path.
- Ruled out: a handled failure: the success flag of the 3,000-gas call is dropped by verifySig, which compares only the output word; a failed call fails the proof and the callback reverts.
- Ruled out: an ERC-1271 path: the signer is the oracle's ledger and session keys; no code-size branch exists in the verification.
- Ruled out: the path being closed for good: anyone can bet (bet is payable, 0.1 ETH minimum, 10 bets per round), and a sender the oracle has not listed could still call back, so the game is idle rather than closed; the card states the oracle's silence.
- Ruled out: copies: the dossier lists none and no dependents.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
