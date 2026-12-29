---
id: coinpayer-aebfd94f-fixed-signer
format: 2
title: Coinpayer payments stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  name: Coinpayer
  code: verified
  code_url: https://etherscan.io/address/0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing wallet free of real code, or deploy a new contract with another signer before it moves.
evidence_level: source
checks:
- id: const
  source: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  file: contracts/coinpayer.sol
  line: 250
  has: address constant hotwallet = address(0xF2054f0361EFB713047ab7bB748FCF049AbE3A55);
  says: the signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - whose
- id: hash
  source: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  file: contracts/coinpayer.sol
  lines:
  - 271
  - 272
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: receiver, id and amount are hashed and the signer recovered with ecrecover
  for:
  - evidence-1
  - what
- id: require
  source: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  file: contracts/coinpayer.sol
  lines:
  - 274
  - 275
  has: require(signer == hotwallet, "bad-signer");
  says: a payment reverts unless the recovered signer is hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  file: contracts/coinpayer.sol
  lines:
  - 280
  - 286
  has: '(success,) = hotwallet.call{ value : f}("");'
  says: the fee goes to the operator's hotwallet
  for:
  - whose
- id: noset
  source: '0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4'
  file: contracts/coinpayer.sol
  lines:
  - 289
  - 292
  has: function setFee(uint256 _feep) external onlyOwner {
  says: the only owner function changes the fee, not the signer
  for:
  - justification
- id: deleg
  code: '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  is: delegation
  target: '0x00a109589193f935ed65c882619d18af6dbe3bbe'
  says: the signing wallet holds an EIP-7702 delegation at the block, not real code
  for:
  - action
  - what
- id: "who-sends"
  tx: "0x25e95d8aff17e41d515c024479fd1d1aef0fc44d36c4bcc9dda24096846ea6b8"
  to: "0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-aebfd94f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coinpayer (verified): purchase pays only when the recovered signer is the constant hotwallet,
    which no function replaces; hotwallet holds an EIP-7702 delegation, which still recovers. Re-rated MEDIUM ->
    INFORMATIONAL PQ-17 (migration notice: the hot wallet must move its account to code; holds no ETH). Candidate:
    whether it is still used (logs only). Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires ecrecover to equal constant hotwallet (coinpayer.sol:250,271-275); only setFee is owner-settable; hotwallet holds a 7702 delegation"
  claims: "527b33d712b0b3880c61f76fa61b47b0acfd73afb9937c3f634487d352b29edf"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires ecrecover == constant hotwallet (lines 250, 271-275); only setFee is owner-settable, no proxy; hotwallet holds a 7702 delegation now; buyers lose, unfixed third-party"
  claims: "890bbb9b86236af4b20e590ca64ceeab40e448fe06b2a1fe81fb25489158f005"
related: []
---

## What happens

Coinpayer forwards a payment to a receiver only when a fixed wallet signed the receiver, payment id and amount. If that wallet's account takes real code, every payment reverts; it holds an EIP-7702 delegation today, which keeps working. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [purchase](https://etherscan.io/address/0xaebfd94f19c5d3a30fff37b95e78a773a3d370b4#code) recovers the signer and requires it to equal the constant hotwallet.

## Reviewer notes

### Mechanism

purchase(_buyID, _receiver, _timestamp, r, s, v) (coinpayer.sol lines 260-287) checks the deadline and that the id is unused, hashes receiver, id and msg.value, recovers with ecrecover and requires the signer to equal the constant hotwallet 0xF2054f03... (line 250). It then marks the id used, sends msg.value minus a fee to the receiver and the fee to hotwallet. The only owner function is setFee (lines 289-292); nothing replaces hotwallet and the contract has no proxy. At the block, hotwallet carries an EIP-7702 delegation, so it still recovers under EIP-8151; only real code would stop it. Amended text: buyers need the key's signature and lose the payment when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path: purchase has none, and the only other non-Ownable function is setFee (lines 289-292).
- Ruled out: a replaceable signer: hotwallet is a constant (line 250) also present in the runtime bytecode; setFee only changes the fee.
- Ruled out: the key already being real code: its code is an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all available gas.
- When it was last used is not read; it keeps no money, since each payment is passed on in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
