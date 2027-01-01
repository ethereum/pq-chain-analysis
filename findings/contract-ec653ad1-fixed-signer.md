---
id: contract-ec653ad1-fixed-signer
format: 2
title: "Bidders' ETH locks if this escrow's fixed signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, an open bid's ETH locks; no function replaces the key or returns a bid without it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  code: bytecode
  code_url: https://etherscan.io/address/0xec653ad12e24a5c5b4adc216da809c4db2fb02d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Settle every bid with cancelBid or claimBid before the fixed signer's account moves to real code."
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  has: '6000600182858888'
  says: the signature routine calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  has: 50733ab9e9c755476e6b560330e732fd3457a295a04f
  says: the recovered address is compared with the fixed constant 0x3ab9e9c7...a04f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  bytecode: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  has: '3481600101819055'
  says: 'the ETH sent with a bid (CALLVALUE) is added to that bid''s stored amount: the balance is bidders'' deposits'
  for:
  - what
  - whose
- id: make
  selector: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  fn: makeBid(uint256,uint64,bytes32,bytes32,uint8)
  says: makeBid takes a signature
  for:
  - what
- id: up
  selector: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  fn: upBid(uint256,uint64,uint64,bytes32,bytes32,uint8)
  says: upBid takes a signature
  for:
  - what
- id: cancel
  selector: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  fn: cancelBid(uint64,bytes32,bytes32,uint8)
  says: cancelBid takes a signature
  for:
  - action
  - what
- id: claim
  selector: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  fn: claimBid(uint64,bytes32,bytes32,uint8)
  says: claimBid takes a signature
  for:
  - action
  - what
- id: owner
  call: '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  fn: owner()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the owner is the same address as the fixed signer
  for:
  - action
  - what
- id: signer
  code: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
  - what
- id: nonce
  nonce: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: 49
  says: 'the signer key has sent 49 transactions: a live key'
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec653ad12e24a5c5b4adc216da809c4db2fb02d7'
  is: '0'
  says: the escrow holds no ETH at the block
  for:
  - what
- id: "who-sends"
  call: "0xec653ad12e24a5c5b4adc216da809c4db2fb02d7"
  data: "0x51ae257c000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "bad-signature"
  override: {"0xec653ad12e24a5c5b4adc216da809c4db2fb02d7": {"stateDiff": {"0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e1": "0x000000000000000000000000000000000000000000000000016345785d8a0000"}}}
  says: "with an open bid written into storage, any account can send the cancellation, and it stops at the signature check"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
related: []
reviews:
- who: r-ec653ad1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow: makeBid, upBid, cancelBid and claimBid all require ECDSA recovery equal to
    the constant signer 0x3ab9…a04f (also the owner), which nothing can replace; ecrecover gets all gas. Migration
    notice PQ-17 INFORMATIONAL, impact liveness (0 ETH, no calls in 90 days), re-rated from HIGH. Bytecode evidence,
    stays candidate. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a bytecode or node check: ecrecover is compared with the constant signer, all four bid functions are present, the signer is the owner with no code and nonce 49, and the escrow holds 0 ETH. No other card covers this contract."
  claims: "6fd1c91899b94875ec99775b60399a147c08667f0af83eb1485242026dbce176"
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp bytecode, bid selectors, owner, signer code, nonce 49, zero balance and bad-signature revert checked; fixed signer, no setter, unfixed fits."
  claims: "0bd9803016b5487d811735a95f2a2bc61e76e65e4e7e9e1f464235fc68b614a3"
---

## What happens

This escrow takes ETH with a bid and gives it back or pays it out only on a signature from one key in its code. If that key's account takes real code, the ETH of an open bid locks for good and bidders can't make the key vouch. The owner has no way to return it. It holds no ETH today.

## Evidence

- The [contract code](https://etherscan.io/address/0xec653ad12e24a5c5b4adc216da809c4db2fb02d7#code) compares the recovered address with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The routine at pc 0xc65 hashes the call's arguments with CALLER, then a STATICCALL to precompile 0x01 with all gas (pc 0xccd) recovers an address, which is compared (EQ) with PUSH20 0x3ab9e9c755476e6b560330e732fd3457a295a04f at pc 0xceb. makeBid (pc 0x7ae), upBid (0x2a7), cancelBid (0x3ee) and claimBid (0x90b) jump to it and revert with a message when it returns false. makeBid and upBid add CALLVALUE to the bid's stored amount (pc 0x81f). The three value CALLs forward all gas (0x4cc, 0xa2b to the caller; 0xae9 sends the fee to the same constant address). The nine selectors are makeBid, upBid, cancelBid, claimBid, setFee, feep, owner, transferOwnership and renounceOwnership; the owner functions write only the owner and the fee (10 at the block), so no function replaces the signer. owner() returns the same address, an account with no code and nonce 49. Not a proxy. Same code idiom as the escrow at 0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e, with another signer. Amended text: bidders send the key's signature and lose the ETH of an open bid when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated CRITICAL (#6011): cancelBid and claimBid are the only ways out and both need the key; nothing can be updated. What it holds today does not change the rating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the only signature routine recovers with the precompile and compares with the constant; no isValidSignature call is in the code.
- Ruled out: a gas fault under EIP-8151 alone: the recovery STATICCALL and all three value CALLs pass GAS, so nothing fixes a gas amount.
- Ruled out: an owner path that replaces the signer or moves bid funds: the owner functions set the fee and the owner only; the signer is a code constant.
- Ruled out: funds locked today: the escrow holds 0 ETH at block 26,438,999, so a migration now would stop the service but lock nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
