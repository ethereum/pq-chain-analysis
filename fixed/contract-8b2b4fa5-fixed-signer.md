---
id: contract-8b2b4fa5-fixed-signer
format: 2
title: A builder-gated contract stops if its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer, also the owner, moves to real code; owner withdrawals need no signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  code: decompiled
  code_url: code/0xea409dfffb43b27be4332671cf846c493eb36174cdbe8869cb16c53460f642a8.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Deploy a new contract with another signer before 0x47da…7147 takes real code; withdrawETH still works from
  it.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  has: 7f00000000000000000000000047da8dba29f6ed62fcd95acdaaeda07d6a9471478116911603610ebe57
  says: the recovered address is compared with the immutable 0x47da…7147 and the call branches to revert on mismatch
  for:
  - justification
  - what
- id: cb
  bytecode: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  has: 7f000000000000000000000000fb74767c1ce1aada0a0e114441173b57f8c1571b6001600160a01b031614
  says: block.coinbase is compared with the immutable builder 0xfb74…571b
  for:
  - what
- id: sel
  bytecode: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  has: 63ebe43c8e
  says: the signed function's selector 0xebe43c8e is in the dispatcher
  for:
  - what
- id: owner
  storage: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  slot: '0x0'
  is: '0x00000000000000000000000047da8dba29f6ed62fcd95acdaaeda07d6a947147'
  says: slot 0, the owner the withdrawals check, is 0x47da…7147
  for:
  - action
  - justification
  - whose
- id: wd
  bytecode: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  has: 634782f779
  says: withdrawETH(address,uint256) is in the dispatcher
  for:
  - action
  - justification
  - whose
- id: wt
  bytecode: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  has: 6301e33667
  says: withdrawToken(address,address,uint256) is in the dispatcher
  for:
  - action
- id: eoa
  code: '0x47da8dba29f6ed62fcd95acdaaeda07d6a947147'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  is: '523090086853404'
  says: ETH held at the block
  for:
  - whose
- id: tx
  tx: '0x3d2816fafe7439bfd895dd45ec646e39e41177ff27038a6ed9d8626c48d9323b'
  to: '0x8b2b4fa53bf1e6b041ead123a994b08df5a5246a'
  ok: true
  says: a successful signed call to this contract
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8b2b4fa5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract: 0xebe43c8e, callable only by the hard-coded plain account 0xa18f...e7aa,
    also needs a signature from the fixed key 0x47da...7147 (also the owner); nothing skips it, so if that account
    takes code the function stops; the owner still withdraws directly, so nothing locks: a migration notice (PQ-17,
    not PQ-19: the owner cannot do the same trade directly). Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

Function 0xebe43c8e runs only in blocks built by 0xfb74…571b and needs an ECDSA signature by 0x47da…7147, a key fixed in the code. If that account takes real code the function stops for good; an EIP-7702 delegation keeps working.

## Evidence

- [A successful transaction](https://etherscan.io/tx/0x3d2816fafe7439bfd895dd45ec646e39e41177ff27038a6ed9d8626c48d9323b) to this contract shortly before the block.

## Reviewer notes

### Mechanism

Selector 0xebe43c8e requires block.coinbase == 0xfb74767c1ce1aada0a0e114441173b57f8c1571b (an immutable), checks a 65-byte signature with low s, recovers it with ecrecover and requires the result to equal the immutable 0x47da8dba29f6ed62fcd95acdaaeda07d6a947147, else reverts. No setter changes that immutable; setOperator writes slot 1 only. withdrawETH (0x4782f779) and withdrawToken (0x01e33667) require msg.sender == slot 0, which holds 0x47da…7147, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer: the recovered address is compared directly with the immutable.
- Ruled out: a setter for the signer: it is a PUSH32 immutable; slot 1 (setOperator) is a separate operator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
