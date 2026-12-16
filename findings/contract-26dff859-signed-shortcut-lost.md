---
id: contract-26dff859-signed-shortcut-lost
format: 2
title: Uninitialized token accounts that take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for an account that takes real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  code: bytecode
  code_url: https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#code
  copies: 4
  family: ce30eaafde3176fd56312005912c797a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their account to real code; permit then stops.
evidence_level: bytecode
checks:
- id: code
  code: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  is: contract
  bytes: 8270
  says: the address holds the 8,270-byte implementation code at the block
  for:
  - notes
- id: not-proxy
  storage: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the address is not a proxy: its EIP-1967 implementation slot is zero'
  for:
  - notes
- id: init-slot
  storage: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the Initializable flag in slot 0 is zero: this implementation was never initialized here'
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: name()(string)
  is: ''
  says: 'the token name is empty at this address: it was never initialized'
  for:
  - evidence-3
- id: symbol-empty
  call: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: symbol()(string)
  is: ''
  says: 'the token symbol is empty at this address: it was never initialized'
  for:
  - evidence-3
- id: supply-zero
  call: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply is zero at this address
  for:
  - evidence-3
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  is: 0
  says: this address holds no ETH at the block
  for:
  - notes
- id: proxy-impl
  storage: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000026dff85900f72c6de3cdca738b4538104e2b4f60'
  says: the proxy 0xa5a175e44828fe9d7eb1e4346ab4b75354c74268 names this address as its implementation
  for:
  - notes
- id: proxy-init
  storage: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy''s own Initializable flag in slot 0 is one: it is initialized at its own address'
  for:
  - notes
- id: proxy-name
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: name()(string)
  is: Attribute Point
  says: 'the proxy has its own token name: Attribute Point'
  for:
  - notes
- id: proxy-symbol
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  fn: symbol()(string)
  is: 'AP '
  says: 'the proxy has its own token symbol: AP'
  for:
  - notes
- id: init-selector
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: __APToken_init()
  says: the code has the no-argument initializer __APToken_init() at selector 0xccda155d
  for:
  - notes
- id: init-open
  call: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  data: '0xccda155d'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: calling the initializer from an arbitrary sender succeeds at the block
  for:
  - evidence-3
  - justification
  - what
- id: init-closed-proxy
  call: '0xa5a175e44828fe9d7eb1e4346ab4b75354c74268'
  data: '0xccda155d'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Initializable: contract is already initialized'
  says: the same initializer call on the initialized proxy reverts as already initialized
  for:
  - notes
- id: permit-sel
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit signed shortcut at selector 0xd505accf
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: approve(address,uint256)
  says: the code has the direct approve function at selector 0x095ea7b3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  has: 6020604051602081039080840390855afa
  says: the runtime code contains the standard ecrecover staticcall sequence
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x26dff85900f72c6de3cdca738b4538104e2b4f60'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-26dff859, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the implementation''s OpenZeppelin 4 initializer is not disabled - slot 0 is 0, not
    255 - and __APToken_init() (0xccda155d) succeeds from any sender at the block on 0x26dff85900f72c6de3cdca738b4538104e2b4f60,
    while the same call on the initialized proxy reverts ''Initializable: contract is already initialized''; anyone
    can set this address up, so it is not an implementation that can never be used on its own and the row should
    stay a finding (migration notice, INFORMATIONAL) for the permit (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token code at 0x26dff85900f72c6de3cdca738b4538104e2b4f60: 8,270 bytes, evidence bytecode
    (no verified source). Slot 0 (OpenZeppelin 4 Initializable version) is 0, not 255; __APToken_init() (selector
    0xccda155d) succeeds from an arbitrary sender at the block (returns 0x), while the same call on the initialized
    proxy 0xa5a175e44828fe9d7eb1e4346ab4b75354c74268 reverts ''Initializable: contract is already initialized''.
    The code has permit (0xd505accf) and approve (0x095ea7b3), no ERC-1271 selector, and contains the standard ecrecover
    staticcall sequence. At the block name and symbol are empty, totalSupply is 0, the address holds no ETH and
    is not a proxy. LOW -> INFORMATIONAL PQ-19, liveness: an account that takes real code loses permit, while an
    EIP-7702 delegation keeps working and direct approve still works. Resolved the refuter''s objection: the draft
    was a removal claiming the implementation was never initialized and unusable; the refuter showed the initializer
    is open, so the card is now a finding (candidate, bytecode evidence) stating the uninitialized state and the
    open initializer. No second refuter was started for the same objection; the corrected draft was accepted.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the code has permit, approve and __APToken_init selectors, the ecrecover staticcall sequence and no ERC-1271 selector; slot 0 is zero and __APToken_init succeeds from any sender, while the initialized proxy rejects it; state is uninitialized with zero supply and no ETH."
  claims: "a4ebae9d97716b01d8843aa544f39775c3cd1157cf570d4f611e7cc6444f27c7"
related: []
---

## What happens

This token is uninitialized at the block: supply is zero and anyone can call __APToken_init() to set it up. Its permit checks an ECDSA signature; an account that takes real code loses permit, while direct approve still works and an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#code) has the permit selector and the ecrecover call, and no ERC-1271 isValidSignature selector.
- The [code](https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#code) has a direct approve function beside permit.
- The [token](https://etherscan.io/address/0x26dff85900f72c6de3cdca738b4538104e2b4f60#readContract) is uninitialized with zero supply; __APToken_init() succeeds from any sender at the block.

## Reviewer notes

### Mechanism

The address runs 8,270 bytes of unverified code at the block (no verified source). Its selectors include permit (0xd505accf), approve (0x095ea7b3) and __APToken_init() (0xccda155d); neither ERC-1271 isValidSignature selector is present, and the runtime code contains the standard ecrecover staticcall sequence. Slot 0 (the OpenZeppelin 4 Initializable version) is 0, not 255, and __APToken_init() called from an arbitrary sender at the block succeeds (returns 0x), while the same call on the initialized proxy 0xa5a175e44828fe9d7eb1e4346ab4b75354c74268 reverts 'Initializable: contract is already initialized'. Anyone can therefore set this address up as a token with name Attribute Point and symbol AP . Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation keeps working, and direct approve remains open. At the block the address is not a proxy (EIP-1967 implementation slot zero), name and symbol are empty, totalSupply is 0, and it holds no ETH. The proxy is a separate row.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code
- Ruled out: a fixed-gas recovery: the code's ecrecover staticcall forwards gas
- Ruled out: a closed or dormant path: __APToken_init() succeeds from any sender at the block
- Ruled out: use only through the proxy: this address has an open initializer and can be set up on its own; the proxy is a separate row

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
