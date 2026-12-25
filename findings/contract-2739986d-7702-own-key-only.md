---
id: contract-2739986d-7702-own-key-only
format: 2
title: Sponsored-call account locks what it holds if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  code: bytecode
  code_url: https://etherscan.io/address/0x2739986db387fd2d1f4651dbd74d4b5e73ebb435#code
  copies: 5
  family: '0x03d81cf56a363984142badea6ce41a61512ca29d73585aa1a960f6b0f10a4ea9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the ETH and USDC out, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  is: delegation
  target: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  says: the account holds an EIP-7702 delegation to 0x7a96858d1118157d2c59615193e8e872707a4a79
  for:
  - action
  - justification
  - what
- id: logic-code
  code: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  is: contract
  bytes: 3826
  says: the delegate holds 3,826 bytes of code
  for:
  - what
- id: sponsor
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 33730e1730aab680245971603f9edeaa0c85ebeaaaaa14
  says: the code compares the caller with 0x0e1730aab680245971603f9edeaa0c85ebeaaaaa
  for:
  - what
- id: ecr
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 5b6001600160a01b03163014610d2b56
  says: the code compares a recovered address with the address it runs at
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: own-revert
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 70496e76616c6964207369676e6174757265
  says: the code holds the revert text Invalid signature
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 37810185815203925af1
  says: the code makes calls with calldata it copies and all remaining gas
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 63c273806303610011
  says: the last selector checked is c2738063; others jump to 0x11
  for:
  - what
- id: fallback
  bytecode: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  has: 361561001c57005b00
  says: the code at 0x11 stops
  for:
  - what
- id: no1271
  selector: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x7a96858d1118157d2c59615193e8e872707a4a79'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no isValidSignature(bytes,bytes)
  for:
  - what
- id: last-exec
  call: '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  fn: lastExecutionTime(address)(uint256)
  args:
  - '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  is: 1756205771
  says: the account's stored last execution time is 1756205771 (2025-08-26)
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0x2061e32012bb92addb6941626538bc26bfc6cebe66530227f236d957718d090e'
  to: '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  ok: true
  says: this transaction to the account succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  is: 2909895035877
  says: the account holds 0.0000029 ETH
  for:
  - action
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2739986db387fd2d1f4651dbd74d4b5e73ebb435'
  is: 29282
  says: the account holds 0.029282 USDC
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2739986d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic runs signed calls only when the signature
    recovers to the account itself, no ERC-1271; funds-locked as the account holds ETH. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b285eaa03c703591b3f3662acf95d231c52e87297be5769f7c2710b06aa53e11"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: sponsor-gated calls need the account own-key signature (no 1271), last use Aug 2025 stated, ETH and USDC balances match; no duplicate."
  claims: "be311f09a4f11c6671d6e3d49805b76196907d30d8995c680e04755a16913b41"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (15 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "ff21d20c8b1b5b758045b9f271df2d38944f0a9408d5f05012fd43eb6e204354"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "4aeb2934e5e78249446dc1cd1c91570a431d9520c74abe6e16cd862dab0e83d6"
related: []
---

## What happens

Its EIP-7702 logic runs calls that a fixed sponsor relays, only with an ECDSA signature from the account's own key. Its sponsored path was last used in August 2025. As real code, those signatures stop counting and its ETH and USDC lock; the delegation keeps working.

## Evidence

- [The account's logic](https://etherscan.io/address/0x7a96858d1118157d2c59615193e8e872707a4a79#code) runs calls only if the ECDSA signer is the account itself, and has no isValidSignature.
- [The last sponsored call](https://etherscan.io/tx/0x2061e32012bb92addb6941626538bc26bfc6cebe66530227f236d957718d090e) on 2025-08-26 ran with the account's own signature.

## Reviewer notes

### Mechanism

The account 0x2739986db387fd2d1f4651dbd74d4b5e73ebb435 holds an EIP-7702 delegation to 0x7a96858d1118157d2c59615193e8e872707a4a79 (3,826 bytes, unverified; its code hash matches the dossier). Two functions, c2738063 (calls with ETH) and 9b05ccaf (calls with a token fee), require the caller to be the sponsor 0x0e1730aab680245971603f9edeaa0c85ebeaaaaa, a timestamp within 300 seconds and a nonce not below the stored one. They hash the calls with the fee recipient 0x070b98555b40122cb8b01fcf6f550642f5f55555 under an EIP-191 prefix, recover the signer through the ecrecover precompile with all gas (OpenZeppelin ECDSA), require it to equal ADDRESS, else revert "Invalid signature", then run each call with all gas, store the nonce plus one and the time. The other selectors are views (sponsor, window, nonces, lastExecutionTime); any other call stops without effect. If the account took this logic as real code, EIP-8151 would return no address for its key, every sponsored call would revert, and the account could not send transactions itself, so its 0.0000029 ETH and 0.029282 USDC would stay. As a delegation it keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the logic's code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: another way out through the logic: no selector besides the two signed functions moves anything; unknown calls and empty calls stop.
- Ruled out: a rated finding: the signature is checked by the account's own logic for its own key, so a key holder must migrate before anything breaks: a migration notice.
- Ruled out: a copy row: the other accounts delegated to 0x7a96858d1118157d2c59615193e8e872707a4a79 are accounts of their own, and EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 6 -> 5, every account on the delegate at block 26,438,999 (#3670).
