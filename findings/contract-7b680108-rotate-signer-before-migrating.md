---
id: contract-7b680108-rotate-signer-before-migrating
format: 2
title: Signer key needs replacing before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: The signed function stops if the stored signer's account moves to real code; the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b6801086c33c2b904194f2f11513eef03aabcd7#code
  copies: 1
  admin: '0x15a671db9eda4581c23377d000aab45f948b1377'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the stored signer with setSigner before that key's account moves to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  is: contract
  bytes: 22717
  says: the address runs 22,717 bytes of real contract code at the block
  for:
  - notes
- id: dispatch
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 6335f8c35e1461033c57
  says: the dispatcher sends selector 0x35f8c35e to the signed function
  for:
  - evidence-1
  - what
- id: guards
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b6006546001600160a01b03163303610fc95760075460a01c60ff166108da57
  says: the signed function reverts unless the caller is the relayer in slot 6 and the paused bit of slot 7 is clear
  for:
  - what
- id: ecdsa
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b90615643565b9092919261567d565b6007546001600160a01b0390811691160361336a57
  says: a signature is recovered with plain ECDSA and the call reverts unless it equals the signer in slot 7
  for:
  - evidence-1
  - justification
  - what
- id: usersig
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b9190823b614c9457
  says: the first signature check branches on the signing account's code size, to ERC-1271 when it has code
  for:
  - notes
- id: erc1271
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 1626ba7e
  says: the code holds the ERC-1271 isValidSignature selector, used for the first signature only
  for:
  - notes
- id: signer
  call: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: signer()(address)
  is: '0x65aa5c9daea5d73ca91778294184241b791873cf'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: paused
  call: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: relayer
  call: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: relayer()(address)
  is: '0x65aa5c9daea5d73ca91778294184241b791873cf'
  says: the relayer at the block is the same account as the stored signer
  for:
  - what
- id: signergetter
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 6007546040516001600160a01b039091168152602090f3
  says: signer() returns the address held in slot 7
  for:
  - notes
- id: setsigner
  selector: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: setSigner(address)
  says: the code dispatches setSigner(address)
  for:
  - evidence-2
- id: setsig
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b610e69612fe3565b6001600160a01b0316801561089b57600780546001600160a01b03191682179055
  says: setSigner runs the owner check, refuses zero and writes the new signer into slot 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b6002546001600160a01b031633036110815756
  says: the owner check reverts unless the caller is the account in slot 2
  for:
  - action
  - evidence-2
  - what
- id: ownergetter
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 6002546040516001600160a01b039091168152602090f3
  says: owner() returns the address held in slot 2
  for:
  - notes
- id: owner
  call: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: owner()(address)
  is: '0x15a671db9eda4581c23377d000aab45f948b1377'
  says: the owner who may call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setrelayer
  selector: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  fn: setRelayer(address)
  says: the code dispatches setRelayer(address)
  for:
  - notes
- id: setrel
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 5b610db9612fe3565b6001600160a01b0316801561089b57600680546001600160a01b03
  says: setRelayer runs the owner check, refuses zero and writes slot 6
  for:
  - notes
- id: setpaused
  bytecode: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  has: 9161048a612fe3565b6104968160075461213c565b600755
  says: the pause setter runs the owner check and rewrites slot 7
  for:
  - notes
- id: keycode
  code: '0x65aa5c9daea5d73ca91778294184241b791873cf'
  is: empty
  says: the stored signer's account has no code at the block, so it still signs here today
  for:
  - what
- id: keynonce
  nonce: '0x65aa5c9daea5d73ca91778294184241b791873cf'
  min: 15
  says: the stored signer's account has sent at least 15 transactions
  for:
  - notes
- id: txseen
  tx: '0xd7915e63b76edac00f715c3a78ac34ae751a07b2d26bfee638523ea870aed774'
  to: '0x7b6801086c33c2b904194f2f11513eef03aabcd7'
  ok: true
  says: a transaction to this address that succeeded
  for:
  - evidence-3
- id: rtoday
  replay: '0x1ecfc1f8e84cf39ab07bb7cc5ae7ae89d18e0f24cfd0610b724fdbab0815f8a1'
  run: today
  ok: true
  says: a real transaction that reaches this code succeeds in the replay engine today
  for:
  - notes
- id: r8151
  replay: '0x1ecfc1f8e84cf39ab07bb7cc5ae7ae89d18e0f24cfd0610b724fdbab0815f8a1'
  run: eip8151
  ok: true
  says: the same transaction still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b680108, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: the signed function, sent only by the relayer, recovers
    a signature with ECDSA and compares it with the stored signer, which the owner replaces with setSigner; not
    paused at the block, and the relayer is the signer''s own account. Re-rated from LOW to INFORMATIONAL (PQ-17),
    a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed function compares ECDSA with the stored signer (ecdsa, signer); owner-only setSigner (setsig, onlyowner); not paused, relayer read (paused, relayer)"
  claims: "df5ee103f5196890fbd1688d5eb9b06614a4addf9c5d73993a41832f6cceb694"
related: []
---

## What happens

Its signed function is live and not paused; only the relayer may send it, with an ECDSA signature by the stored signer, the same account. If that account moves to real code, the check fails and the function stops; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- [Runtime code](https://etherscan.io/address/0x7b6801086c33c2b904194f2f11513eef03aabcd7#code): the signed function recovers a signature with ECDSA and reverts unless it equals the stored signer.
- [Runtime code](https://etherscan.io/address/0x7b6801086c33c2b904194f2f11513eef03aabcd7#code): setSigner, open to the owner only, writes a new stored signer.
- [A transaction](https://etherscan.io/tx/0xd7915e63b76edac00f715c3a78ac34ae751a07b2d26bfee638523ea870aed774) to this address that succeeded at block 26,385,777.

## Reviewer notes

### Mechanism

No verified source; read from the runtime code at the block. Selector 0x35f8c35e takes a reentrancy lock, then reverts unless the caller is the relayer in slot 6 and the paused flag (slot 7, bit 160) is clear. It then checks two signatures. The first is of an address taken from the call, through SignatureChecker: ECDSA when that address has no code, an ERC-1271 isValidSignature call when it has code. The second is recovered with plain ECDSA (the code's one call to the precompile) and must equal the signer in slot 7 (signer()), else it reverts; this key has no ERC-1271 path. At the block paused() is false and relayer() and signer() both read 0x65aa5c9daea5d73ca91778294184241b791873cf, an account with no code and 15 transactions, so the path is live. setSigner (owner only, slot 2 = owner(), 0x15a671db9eda4581c23377d000aab45f948b1377) refuses zero and writes slot 7. setRelayer writes slot 6 and setPaused flips the paused flag, both owner only, so the owner can reopen either guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the stored signer: the ERC-1271 call in the code serves only the first signature, of the address named in the call; the signer's signature goes to plain ECDSA and a slot-7 comparison.
- Ruled out: a break at activation with nobody migrating: a real transaction of this code succeeds in the replay engine today and under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
