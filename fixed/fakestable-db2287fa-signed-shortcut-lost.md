---
id: fakestable-db2287fa-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path is lost; a holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  name: FakeStable
  code: verified
  code_url: https://etherscan.io/address/0xdb2287fabd0931a70676fee871e17adf50636ddc#code
  copies: 2
  family: 7177850fd92554b9a23248591d3a6e3c
  upgradeable: 'no'
  admin: '0x666666beb294980f3b5e22a271a86f38717aad66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Approve spenders by calling approve from the account itself, not by signing a permit, once that account
  takes real code.
evidence_level: bytecode
checks:
- id: live
  call: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd5a379bf51faf826e958e874644795fd253da28548d44ba8195e18069fd9f01b02e6970f2cd93b9b72f734a1a4eb52cf90f280c919ff80baa4a79184d2890564'
  is: 0x
  says: a permit signed by the owner's own key runs without error at the block, with nonce 0 and the deadline at
    its maximum
  for:
  - what
- id: supply
  call: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  fn: totalSupply()(uint256)
  is: 2100000000000
  says: the token has a non-zero total supply, so it has holders
  for:
  - what
- id: stub1271
  call: '0x2222222222222222222222222222222222222222'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub account answers the ERC-1271 magic value to any signature check
  for:
  - evidence-1
- id: refused
  call: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be89e46fc8db6071e74e66bcd0b9d75c9d3c91e40cf9523f2af94ada4eb10434d38b43210f94d9f4399470f6e547656e38b1275a195d63251f95bd3f483ca15df'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit for an account whose code vouches via ERC-1271, signed by another key, is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  has: 1626ba7e
  absent: true
  says: the token's code does not contain the ERC-1271 selector
  for:
  - what
- id: direct
  call: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: true
  says: an account that has code can still approve a spender by calling approve itself
  for:
  - action
  - justification
  - what
- id: srcname
  source: '0xdb2287fabd0931a70676fee871e17adf50636ddc'
  file: src/FakeStable.sol
  line: 12
  has: contract FakeStable is ERC20, ERC20Permit, Ownable {
  says: the contract is declared FakeStable
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db2287fa, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header: Code is stated verified, but the dossier read verified=false with no source; card should
    say bytecode and name USD Coin/USDC (the card was edited after this answer)'
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): token whose permit recovers with ECDSA only (ERC20Permit require(signer
    == owner), no ERC-1271 branch: a stub owner answering the magic value is refused); approve stays open to an
    account with code; the permit path is live. Reader correction: the gate read the contract name FakeStable from
    verified source while the card''s name was empty (the author''s submit ran while the source was unavailable):
    facts.name is now stated with a source check of the declaration line; the refuter''s objection that the header
    says unnamed while name() reads USD Coin is on the tool-written header, and the card makes no claim on the name;
    refuter answer kept as refute-before-edit.json.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ERC20Permit.sol:57 ECDSA.recover with no ERC-1271 branch (no1271, refused); live permit passes, supply 2.1e12, direct approve works; name FakeStable read at FakeStable.sol:12."
  claims: "7728d45e9caa04b05d615e267b11c5a777ce25dd6e44fa20a4e237cebe1f7c5d"
related: []
---

## What happens

The token's permit works today: a valid owner signature is accepted and the total supply is not zero. It recovers the signer with ecrecover and never asks an account that has code through ERC-1271. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- [Token code](https://etherscan.io/address/0xdb2287fabd0931a70676fee871e17adf50636ddc#code): permit for a signer with code that vouches via ERC-1271 reverts with an invalid-signature error.

## Reviewer notes

### Mechanism

live shows a valid owner signature passes permit. refused shows a stub account that answers the ERC-1271 magic value (stub1271) is still refused when another key signed, so the signature is checked by recovery only. no1271 shows the selector is absent. direct shows approve works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a permit path through ERC-1271: refused and no1271 show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
