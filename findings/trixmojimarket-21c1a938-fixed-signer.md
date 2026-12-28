---
id: trixmojimarket-21c1a938-fixed-signer
format: 2
title: 'TrixmojiMarket: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers and sellers lose the signed sale and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  name: TrixmojiMarket
  code: verified
  code_url: https://etherscan.io/address/0x21c1a938d06f87a039abfc48d1ccb459f55b1685#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  file: trixmoji/contracts/TrixmojiMarket.sol
  line: 87
  has: require(digest.recover(signature) == verifier, "invalid verifier");
  says: _approve recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  file: trixmoji/contracts/TrixmojiMarket.sol
  line: 46
  has: verifier = verifier_; creator = creator_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  fn: verifier()(address)
  is: '0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4'
  says: A signer fixed at deployment is 0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xad892c26b94ebc5d806b109cf7dddc4df5e8a77620f5564fd30c52da61effd24'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  file: 'trixmoji/contracts/TrixmojiMarket.sol'
  line: 104
  has: 'require(a.kind == 0 && a.duration == 0 && a.buyer == msg.sender && msg.sender != a.seller, "invalid purchase");'
  says: 'the signed approval names the caller as buyer'
  for:
  - what
  - justification
  - notes
- id: guard-1
  source: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  file: "trixmoji/contracts/TrixmojiMarket.sol"
  line: 83
  has: "require(a.deadline >= block.timestamp && a.deadline <= block.timestamp + 5 minutes, \"approval expired\");"
  says: "the deadline of an approval"
  for: [notes]
- id: guard-2
  source: '0x21c1a938d06f87a039abfc48d1ccb459f55b1685'
  file: "trixmoji/contracts/TrixmojiMarket.sol"
  line: 106
  has: "require(offer.price > 0 && offer.price == a.amount && offer.nonce == a.nonce && msg.value == a.amount, \"listing changed\");"
  says: "a purchase needs a standing listing"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers and sellers need the key's signature and lose the signed sale; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4e12946e6e79dd6d34f7d49e3bf3379bec79012afed06c9f3a4f3276351d0154"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the cited transaction ran the signed function; _approve tests only the 5-minute deadline and the deposit block, and the source has no owner or pause"
  claims: "1c0229be0f2be716a712e498dce02d9e73d9d4ae64c8ed54a6341e1bc91609a4"
related: []
---

## What happens

TrixmojiMarket checks an ECDSA signature in _approve and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Buyers and sellers can't make the key vouch.

## Evidence

- [_approve](https://etherscan.io/address/0x21c1a938d06f87a039abfc48d1ccb459f55b1685#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x21c1a938d06f87a039abfc48d1ccb459f55b1685#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x5f5d…72c4](https://etherscan.io/address/0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_approve (trixmoji/contracts/TrixmojiMarket.sol, line 82) recovers a signer on line 87 and tests it on line 87 against a signer fixed at deployment (verifier() returns 0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4). Neither isValidSignature selector is in the code, so that account is never asked. verifier is written on line 46 of trixmoji/contracts/TrixmojiMarket.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Buyers and sellers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: it did in the transaction cited (check `signed-tx`). Beside the signature, _approve tests only a deadline at most 5 minutes ahead and the block of the deposit it is for. buy also needs a standing listing, startAuction an item without a running auction. The contract has no flag, cap, pause or owner.
- The contract last recovered a signature on record on 2026-11-09, recovering 0x5f5d…72c4; 18 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
