---
id: delegatedwallet-ed190058-7702-own-key-only
format: 2
title: Account logic that takes a call signed by the account's own key
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the signature check compares the recovered address with the account running
  the code.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  name: DelegatedWallet
  code: verified
  code_url: https://etherscan.io/address/0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account's delegation to this logic, or move to logic with another key, before the account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  file: src/DelegatedWallet.sol
  line: 7
  has: contract DelegatedWallet {
  says: the contract's declared name
  for:
  - name
- id: sig
  source: '0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  file: src/DelegatedWallet.sol
  line: 37
  has: if (opHash.recover(userSig) != address(this)) {
  says: the signature check compares the recovered address with the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  is: '0'
  says: the address's ETH balance reads 0
  for:
  - notes
- id: own
  call: '0x1ef506d8bdf739eb9bbde9108ccbd38158ffb50b'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c20b61ed814abf9c8e6d2c0cd8dbd6fae7dd7443ff1531dac08b0958550e3288292bf954304418cef24914e641b2d6d63acb6999818180c26549e26c7b0e78be1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x1ef506d8bdf739eb9bbde9108ccbd38158ffb50b':
      code: '0xef0100ed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: with the delegation given to a throwaway account, an empty batch signed by that account's own key is accepted
  for:
  - action
  - what
- id: other
  call: '0x1ef506d8bdf739eb9bbde9108ccbd38158ffb50b'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c9c57489c723a858e5dec517ef9c0cfe2cb05a8879eac5af56b457286ddb27c65288b4056451b75368202217a396a20e89ff07aebb8e491c9a6154ae577b76841b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x1ef506d8bdf739eb9bbde9108ccbd38158ffb50b':
      code: '0xef0100ed19005884e2d5ea58a2e41c04c6e2e7921e42fc'
  reverts_with: '0x5cd5d233'
  says: the same call signed by another key reverts with the contract's BadSignature error (selector 0x5cd5d233)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xed190058, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: title''s ''only'' is backed by line 37 and two differentials, not a whole-function source
    check; acceptable since execute is the sole auth path in the source read, but a check over lines 22-40 would
    back it (the card was edited after this answer)'
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: A migration notice: the signature check compares the recovered address with
    the account running the code.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording: title''s ''only'' is backed by line 37 and two differentials, not a whole-function source check;
    acceptable since execute is the sole auth path in the source read, but a check over lines 22-40 would back it.
    The wording the refuter or reviewer remarked on was fixed by the author after that answer and the reviewer accepts
    it later, so no new refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sig reads line 37 (recover != address(this)); own and other differentials on a delegated throwaway account show own key accepted, another key reverts BadSignature; bal 0."
  claims: "cae1898f860e672acc6f11d2d5d7d246dfb12d46115048540afcd009f6fec900"
related: []
---

## What happens

This code checks that a signature recovers to the address it runs at. An account given the delegation accepts a call signed by its own key and reverts for one other key.

## Evidence

- [The signature check](https://etherscan.io/address/0xed19005884e2d5ea58a2e41c04c6e2e7921e42fc#code) compares the recovered address with the address the code runs at.

## Reviewer notes

### Mechanism

sig reads the signature check line. own and other call an account given the delegation with an empty batch: own passes for its own key, other reverts for a second key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: bal reads the address's ETH balance as 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
