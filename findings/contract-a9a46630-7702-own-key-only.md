---
id: contract-a9a46630-7702-own-key-only
format: 2
title: Delegated account's signed paths stop if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving the account to real code breaks it; the current EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9a46630b51abb8fb33de9c9cf4d04b537154e75'
  code: bytecode
  code_url: https://etherscan.io/address/0xa9a46630b51abb8fb33de9c9cf4d04b537154e75#code
  copies: 279
  family: '0xfa89a5586cdac3b61801a85b17321d0dfba3b3346aea58833261cda6782b0f16'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out and use logic with another key, before the account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa9a46630b51abb8fb33de9c9cf4d04b537154e75'
  is: delegation
  target: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  says: the account holds only an EIP-7702 delegation to the delegate code
  for:
  - action
  - justification
  - what
  - whose
- id: ecr
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 5f600187876040516020016109f6
  says: the delegate code encodes a hash, v, r and s and sends them to precompile 1 (ECDSA recovery)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 163073ffffffffffffffffffffffffffffffffffffffff1614
  says: the delegate code compares the recovered address with its own address (the account), three times
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 1626ba7e
  absent: true
  says: the delegate code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 20c13b0b
  absent: true
  says: the delegate code holds no legacy isValidSignature selector
  for:
  - what
- id: eip8151-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
  - notes
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa9a46630b51abb8fb33de9c9cf4d04b537154e75'
  is: '8723023541345375'
  says: the account holds 0.0087 ETH
  for:
  - what
- id: eip3607-ref
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: dispatch-five
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 806311e7c58e14610058578063874988d8146100805780639aebfad6146100a85780639e625f6c146100d0578063bf104f48146100f85761005456
  says: the logic dispatches exactly five entries
  for:
  - what
  - notes
- id: signer-cmp-1
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 163073ffffffffffffffffffffffffffffffffffffffff1614610ac557
  says: signed path 1 compares the recovered signer with ADDRESS (the account) and reverts otherwise
  for:
  - what
  - notes
- id: signer-cmp-2
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 163073ffffffffffffffffffffffffffffffffffffffff1614610d2c57
  says: signed path 2 compares the recovered signer with ADDRESS (the account) and reverts otherwise
  for:
  - what
  - notes
- id: signer-cmp-3
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 163073ffffffffffffffffffffffffffffffffffffffff1614610f1c57
  says: signed path 3 compares the recovered signer with ADDRESS (the account) and reverts otherwise
  for:
  - what
  - notes
- id: e13-entry
  bytecode: '0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54'
  has: 5b61030f8888888888888888610e1356
  says: entry 0x9aebfad6 runs the routine at 0x0e13, which holds the third signer compare, before it acts
  for:
  - notes
- id: forged-9e625f6c
  call: '0xa9a46630b51abb8fb33de9c9cf4d04b537154e75'
  data: '0x9e625f6c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only admin
  says: the entry holding the whole-balance ETH send, called with a forged signature, is refused
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a9a46630, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Delegated account''s signed paths stop if the account takes real code. This account runs EIP-7702
    delegate code whose signed paths recover an ECDSA signature and check that the signer is the account itself.
    If the holder''s account takes real code, those paths stop working; the delegation keeps working. Keep the EIP-7702
    delegation, or move the funds out and use logic with another key, before the account takes INFORMATIONAL PQ-20
    (candidate), kept from the old entry. Refuter agree.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code recovers a signer and compares it with its own address; its bytecode is unverified. All 5 checks re-ran ok on the node at block 26,438,999."
  claims: "164cadf674caa0341ea8db4a9c4d785e6f68d4a1a9317f516b755a4fe26eb933"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dispatch-five, signer-cmp-1..3 and e13-entry pass; disassembly at the block: 9e625f6c/bf104f48 compare signer with ADDRESS before any CALL, 11e7c58e/874988d8 only forward"
  claims: "e7e8670f061d377a385cd3ec777b61b98885c1555b0642cd04d288519930e117"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (5 ok); the only change is impact: value.usd is $16 (a header fact from the dossier, not re-read), so the lead's #3785 ruling makes it funds-locked."
  claims: "6c4fa37adb807a9ddd72440c3ee6e833baade88dd1547782945f0797acdfcd39"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 25 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "92fc565593be5177b76f0215b66d15f3675699efbc2183a6ba604e6bccddb806"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 279, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "941d4e3c33b47ab9c2375c905f8af3c9fcce6834c6f6c8e01d121b6c78ca923f"
related: []
---

## What happens

This account runs EIP-7702 delegate code whose signed paths recover an ECDSA signature and check that the signer is the account itself. If the holder's account takes real code, those paths stop working and it cannot send, so its 0.0087 ETH would lock; the delegation keeps working.

## Evidence

- [The delegate code](https://etherscan.io/address/0xeb96daa7a587ea46ead1a2c2ed596cddd279ce54#code) recovers a signer and compares it with its own address; its bytecode is unverified.

## Reviewer notes

### Mechanism

The account holds only an EIP-7702 delegation to 0xeb96...ce54 (unverified, 8,706 bytes). Read from its disassembly: three sites encode (hash, v, r, s) and call precompile 1, then compare the recovered address with ADDRESS (the account itself). Under EIP-8151 ecrecover returns nothing for an account with real code, so those paths would revert; a delegation still recovers. The one recovery in the study's trace for this address (tx 0xca81...c28a) is the protocol's EIP-7702 authorisation signature, not this code.

### Checks

- Header facts: this address alone, at block 26,438,999; 280 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the delegate code.
- Ruled out: a fixed-gas or rated issue: no gas amount is fixed for the recovery site read (GAS is forwarded); an exit for another key: the logic has five entries (dispatch-five); 0x11e7c58e and 0x874988d8 only forward to the other accounts they are given, and the three that act for this account each compare the recovered signer with the account (signer-cmp-1 to 3, e13-entry); the whole-balance send refuses a forged signature (forged-9e625f6c).
- Ruled out: calls in the last 90 days: the dossier lists none; the account is delegated but dormant.
- Copies (#3670): 279 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 280 -> 25, in use (#3670).
- 2026-12-20: impact set to funds-locked (was liveness): holds $16 by value.usd; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 25 -> 279, every account on the delegate at the block (#4188).
