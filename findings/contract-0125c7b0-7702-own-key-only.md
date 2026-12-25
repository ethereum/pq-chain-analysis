---
id: contract-0125c7b0-7702-own-key-only
format: 2
title: Account's own signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0125c7b060899508327352cbbbf122698132c728'
  code: decompiled
  code_url: code/0xf610437ef1776cb11c66b30b4aef31bfc6a2287676e70ce02f7282d0d84d1c2f.sol
  copies: 2
  family: '0xbb53abf1850dd1305e38e851917f3e3fe5e07bc6014f64694f1fd111a8b4f3a6'
value:
  usd: 43
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds or switch to logic with another key, before this account
  takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0125c7b060899508327352cbbbf122698132c728'
  is: delegation
  target: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: ecrec
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 606082015282805260015afa15610d5257
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b9061097491611391565b5061097e81610702565b159081610994575b5061098f575f90565b600190565b6001600160a01b0316301490505f61098656
  says: the signature check returns true only when the recovered address equals the account's own address (ADDRESS
    EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b638baa579f60e01b5f5260045ffd
  says: a signed call whose check fails reverts with InvalidSignature (0x8baa579f)
  for:
  - evidence-1
  - what
- id: isvalid
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 61096a565b15610181576020630b135d3f60e11b5b60
  says: isValidSignature returns 0x1626ba7e only when the same own-address check passes
  for:
  - evidence-1
- id: self1
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b50303303610407
  says: the unsigned execute mode requires the caller to be the account itself
  for:
  - action
  - evidence-2
  - what
- id: self4ab
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b91303303610407
  says: the batch function 0x4ab13716 requires the caller to be the account itself
  for:
  - evidence-2
  - what
- id: unauth
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b6282b42960e81b5f5260
  says: a caller other than the account is refused with Unauthorized (0x82b42900)
  for:
  - evidence-2
  - what
- id: reg
  bytecode: '0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d'
  has: 5b60405163babcc53960e01b8152336004820152909291906020816024817f000000000000000000000000f138116b2e2028c9c6ee9bc49d13791b168f8c8f6001600160a01b03165afa908115610d52575f91610ed5575b5015610ec6
  says: a signed call first asks the registry 0xf138...8c8f whether the caller is approved, and reverts if not
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0125c7b060899508327352cbbbf122698132c728'
  is: '1543546027230659'
  says: the account holds about 0.0015 ETH
  for:
  - evidence-3
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0125c7b060899508327352cbbbf122698132c728'
  is: '23001663'
  says: the account holds about 23 USDC
  for:
  - evidence-3
  - what
  - whose
- id: nonce
  nonce: '0x0125c7b060899508327352cbbbf122698132c728'
  is: 82
  says: the account has sent 82 transactions
  for:
  - evidence-3
- id: tx
  tx: '0x6975b1cc182b71537ffbdd37f873b4609c8413787b736a839d968cbb73f0a45a'
  to: '0x0125c7b060899508327352cbbbf122698132c728'
  ok: true
  says: a recent transaction to the account succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0125c7b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to unverified logic, judged from bytecode (candidate): every
    signed path counts only when ECDSA recovers the account''s own address, unsigned paths only when the account
    calls itself; no stored key, no outward ERC-1271. As a delegation it keeps working; as real code its 0.0015
    ETH and 23 USDC would stay. A migration notice: INFORMATIONAL PQ-20 (was LOW). No corrections by the reader;
    refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp, self1/self4ab, isvalid and deleg pass: delegate logic accepts only a signature recovering to ADDRESS or a self-call, no other key; PQ-20 fits; no other card for this address"
  claims: "615e80bcb98355ce7d0c7656e8f44653527a8d8def4dd48c4d0785e704b23683"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Signed calls run only when ECDSA recovers the account's own address; its ERC-1271 answer compares with it too. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "f95da19b8cec178560ec5a8b200e81d8ab794942d82c4a7494ff9ac579e5524a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "ee168e34ff61993886ff559407cc8d852171be7733b5d81f6d66de8cf52c8546"
related: []
---

## What happens

This account runs its logic through an EIP-7702 delegation, which keeps working. Calls run only on a signature that recovers to the account, or when it calls itself. As real code, its key would recover nothing and it could not send, so its funds would be locked.

## Evidence

- [Signed calls](https://etherscan.io/address/0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d#code) run only when ECDSA recovers the account's own address; its ERC-1271 answer compares with it too.
- [Unsigned calls](https://etherscan.io/address/0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d#code) run only when the account calls itself; signed ones also need a relayer a registry approves.
- The [account](https://etherscan.io/address/0x0125c7b060899508327352cbbbf122698132c728) delegates to this logic, holds about 0.0015 ETH and 23 USDC, and [was called recently](https://etherscan.io/tx/0x6975b1cc182b71537ffbdd37f873b4609c8413787b736a839d968cbb73f0a45a).

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x309fa75a8ae282f8fbb6e6ebbe733c2176cc6b9d (unverified, 6,837 bytes; read from the disassembly, the decompiler output used as a lead). execute(bytes32,bytes) (0xe9ae5c53) picks a mode: mode 1 requires CALLER == ADDRESS (0x0922) and runs the calls; modes 2 and 3 first ask the registry 0xf138...8c8f (selector 0xbabcc539) whether the caller is approved (0x0aad, 0x10e1), check a deadline and an unused nonce, build an EIP-712 digest and call 0x096a, which recovers the 65-byte signature through the precompile with all gas (0x178c) and returns true only when the result equals ADDRESS (0x0994); otherwise InvalidSignature (0x8baa579f, 0x0e99). The relayer is then refunded in ETH from the account. isValidSignature (0x1626ba7e) returns the magic value only when 0x096a is true (0x015a). 0x4ab13716 and cancelNonce require CALLER == ADDRESS (revert 0x82b42900). The logic reads storage only for used nonces, a reentrancy slot and the EIP-712 name and version: no owner or second key. As a delegation the account keeps recovering under EIP-8151. As real code its own address would recover nothing, so the signed modes revert, and EIP-3607 stops it sending, so the self-call path closes too: its ETH and tokens would stay. In use: nonce 82, and tx 0x6975b1cc (block 25,887,400) was sent by 0x61f3...6250, not the account, so it took a relayed signed mode, and succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the logic's outgoing static calls go only to the relayer registry (0xbabcc539), an L1-fee oracle address guarded by a code-size check, and the ecrecover precompile; no 0x1626ba7e call out, and no SLOAD of an owner.
- Ruled out: a direct path that survives migration: unsigned execution needs the account to call itself, which EIP-3607 stops once it has real code.
- Ruled out: breaks by itself: the precompile call forwards all gas (0x178c-0x178f) and the dossier lists no replays for this code, so nothing is shown to fail under the change with nobody migrating.
- Ruled out: an unused address: nonce 82 at the block, and a relayed transaction to it succeeded at block 25,887,400.
- Ruled out: other copies: two more addresses run this code; this card covers this account only, with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
