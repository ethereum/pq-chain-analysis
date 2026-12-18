---
id: contract-d1b1c2c1-fixed-signer
format: 2
title: Bid escrow signer must release open bids before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key, fixed in the code, moves its account to real code; the key holder can
  act first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code
  copies: 1
  admin: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign cancelBid or claimBid for every open bid before the fixed signer account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  has: 5190507351d87492c2fef5a0edf6e23208d9a02c61b0d08b
  says: the recovered address is loaded and compared with the fixed constant
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: cancelBid(uint64,bytes32,bytes32,uint8)
  says: cancelBid takes a signature
  for:
  - action
  - what
- id: claim
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: claimBid(uint64,bytes32,bytes32,uint8)
  says: claimBid takes a signature
  for:
  - action
  - what
- id: owner
  call: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: owner()(address)
  is: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the owner is the same key
  for:
  - action
  - justification
  - what
- id: signer
  code: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: empty
  says: the signer has no code today
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  is: '8016613176194833'
  says: the escrow holds about 0.008 ETH
  for:
  - what
- id: deposit
  bytecode: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  has: '3481600101819055'
  says: 'the ETH sent with a bid (CALLVALUE) is added to that bid''s stored amount: the balance is bidders'' deposits'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d1b1c2c1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the escrowed ETH is bidders'' deposits (payable makeBid/upBid store msg.value per bid);
    the card should say users'' funds (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bid escrow (about 0.008 ETH of bidders'' deposits): bids leave only through cancelBid
    or claimBid with a signature from one address fixed in the code (also the owner, no code); payouts forward all
    gas. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected that whose is the bidders''; the reader set
    it with a bytecode check. Candidate: which bids are open needs the bid logs.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bidder submits the cancel or claim after calling the fixed signer''s account first, whose code vouches for the release signature it made; the payout calls forward all remaining gas, so nothing else locks'
related: []
---

## What happens

This bid escrow holds about 0.008 ETH and pays it out through cancelBid and claimBid, which require a signature recovered to one address fixed in the code. That address is also the owner and has no code today; once its account takes real code, no bid can leave. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. At pc 0xe30 a STATICCALL (all gas) to the precompile recovers an address, which is compared (EQ) with PUSH20 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b at 0xe4e. The three value CALLs forward all gas: 0x4cd sends a bid's stored amount to the caller, 0xade sends the caller the amount less a fee, 0xb9c sends the fee to the same constant address. Selectors: makeBid, upBid, cancelBid, claimBid, setFee, owner, transferOwnership, renounceOwnership, feep; no withdraw or rescue. The owner functions write the owner and the fee only. owner() returns the same address, an account with no code and nonce 65. Not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a 2,300-gas payout: all three CALLs pass GAS, so recipients need not accept a 2,300-gas transfer.
- Ruled out: an owner rescue: no selector beyond the nine listed; owner functions set fee and owner only.

### Questions

- Which bids are open at block 26,438,999: the bid events (topics 0x5490faf8f3fade1fe6ae0c690f702dea4ad6adb122b7a1abaa94f0b06bf46afd, 0x16cf607719589521944f66bf6186ef4ca4872ae1298bd3b364dfc686eafeac5b and the bid-creation event) from this address need reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
