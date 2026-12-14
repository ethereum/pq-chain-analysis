---
id: contract-a228a3ed-signed-shortcut-lost
format: 2
title: sAPR permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder moving to real code loses signed permit and keeps approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  code: bytecode
  code_url: https://etherscan.io/address/0xa228a3edf6401949396ea0047bc4ed0fef2985c0#code
  proxy_of: '0x5693d2dc2b51a38c07f0dfbdb86b49fb56859cae'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1869bfd77d61d5025471b095221e97388f6bb849'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use approve by a direct call instead of a signed permit before moving the holder's account to real code.
evidence_level: bytecode
checks:
- id: sym
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  fn: symbol()(string)
  is: sAPR
  says: the token's symbol is sAPR
  for:
  - what
- id: impl
  storage: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5693d2dc2b51a38c07f0dfbdb86b49fb56859cae'
  says: the proxy runs the logic at 0x5693d2dc2b51a38c07f0dfbdb86b49fb56859cae
  for:
  - evidence-1
- id: permitok
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  data: '0xd505accf00000000000000000000000090996d92825a3b849648da479265a9515110a66200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69556f71799bbaec145bf5be124905584fc114edb7a7d0bb9b3a953c6b87ab7f241d9872483de6e06c4aa9f97091122f92183812255dac267af77c27b53ccc3b'
  is: 0x
  says: permit succeeds for a valid signature by a fresh key (nonce 0, no deadline)
  for:
  - justification
  - what
  - whose
- id: permitother
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69556f71799bbaec145bf5be124905584fc114edb7a7d0bb9b3a953c6b87ab7f241d9872483de6e06c4aa9f97091122f92183812255dac267af77c27b53ccc3b'
  reverts_with: '0x4b800e46'
  says: the same signature for another holder reverts with an invalid-signer error
  for:
  - evidence-1
  - what
- id: permitstub
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69556f71799bbaec145bf5be124905584fc114edb7a7d0bb9b3a953c6b87ab7f241d9872483de6e06c4aa9f97091122f92183812255dac267af77c27b53ccc3b'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: a holder with code that answers the ERC-1271 magic value is still refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitcode
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  data: '0xd505accf00000000000000000000000090996d92825a3b849648da479265a9515110a66200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69556f71799bbaec145bf5be124905584fc114edb7a7d0bb9b3a953c6b87ab7f241d9872483de6e06c4aa9f97091122f92183812255dac267af77c27b53ccc3b'
  override:
    '0x90996d92825a3b849648da479265a9515110a662':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: permit still passes when the signer's address has code today, as it only compares the recovered address
  for:
  - what
- id: no1271
  selector: '0x5693d2dc2b51a38c07f0dfbdb86b49fb56859cae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  call: '0xa228a3edf6401949396ea0047bc4ed0fef2985c0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x5555555555555555555555555555555555555555'
  is: true
  says: approve by a direct call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a228a3ed, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit only checks the recovered address
    (a stub owner answering ERC-1271 is refused); live as read (permit executes); a direct approve works; unverified
    code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok passes, permitother and permitstub revert 0x4b800e46 (no ERC-1271 branch, no1271 absent), approve succeeds: permit is live, only the recovered address counts, direct approve remains (PQ-19)."
  claims: "e5b3737825e04ff4fb6c98f3fe9610d4b9904a0b14a30b14134587f4afd14617"
related: []
---

## What happens

sAPR is a token whose permit sets an allowance from a holder's signature; a valid one passes at the block. Permit compares the recovered address with the holder; a holder contract answering ERC-1271 is not asked. A holder whose account takes real code loses permit; a direct approve still works.

## Evidence

- [sAPR](https://etherscan.io/address/0xa228a3edf6401949396ea0047bc4ed0fef2985c0#code) runs unverified logic whose permit accepts only the recovered address as holder.

## Reviewer notes

### Mechanism

permitok: a signature by a fresh key passes for that key's address. permitother: the same signature for another holder reverts. permitstub: a holder address with code answering the ERC-1271 magic value still reverts, so no ERC-1271 branch is asked. permitcode: code at the signer's address does not stop it today. no1271: isValidSignature selector absent. approve: direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a paused or closed token: sym and permitok show permit executes now.
- Ruled out: an ERC-1271 branch: permitstub and no1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
