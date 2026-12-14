---
id: contract-f4c4621b-rotate-signer-before-migrating
format: 2
title: Mints stop once the voucher signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A mint needs one stored key's signature; when that account takes real code the owner must rotate
  it or minting stops.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  code: bytecode
  code_url: https://etherscan.io/address/0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Rotate the signer with setSigner before its account takes real code; after that, every mint reverts until
  it is rotated.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  is: contract
  bytes: 23770
  says: 'this address runs its own code: a contract of 23,770 bytes at the block'
  for:
  - notes
- id: get-signer
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: getSigner()(address)
  from: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
  is: '0x7e7637cb290d06673059e0ad4d53b32ebfa348fa'
  says: called from the owner, getSigner() returns 0x7e7637cb..., the address every real mint recovers
  for:
  - what
- id: signer-slot
  storage: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  slot: '0x0e'
  is: '0x000000000000000007087e7637cb290d06673059e0ad4d53b32ebfa348fa2710'
  says: 'slot 0x0e holds 0x7e7637cb... at bits 16-176: the mint signer is stored in the contract'
  for:
  - what
- id: signer-code
  code: '0x7e7637cb290d06673059e0ad4d53b32ebfa348fa'
  is: empty
  bytes: 0
  says: the signer account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x7e7637cb290d06673059e0ad4d53b32ebfa348fa'
  is: 0
  says: the signer has never sent a transaction, so its key is presumed live
  for:
  - notes
- id: owner-code
  code: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
  is: empty
  bytes: 0
  says: the owner is an EOA, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
  min: 1
  says: 'the owner''s key is live: it has sent transactions'
  for:
  - evidence-2
- id: setter-owner
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
  is: 0x
  says: the owner can replace the stored signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-not-owner
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can replace the stored signer
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with code is never asked another way
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: replay-today
  replay: '0x2a93ea06895ef9015139f6ed8b4dbc7187ea0a5eb9124acdb2b058cb7bdc3f2f'
  run: today
  ok: true
  says: the real mint call succeeds today
  for:
  - notes
- id: replay-signer-code
  replay: '0x2a93ea06895ef9015139f6ed8b4dbc7187ea0a5eb9124acdb2b058cb7bdc3f2f'
  run: eip8151_signer_code
  ok: false
  says: 'with code at 0x7e7637cb... the same mint call fails: the recovery no longer returns the signer'
  for:
  - action
  - justification
  - what
- id: replay-eip8151
  replay: '0x2a93ea06895ef9015139f6ed8b4dbc7187ea0a5eb9124acdb2b058cb7bdc3f2f'
  run: eip8151
  ok: false
  says: the same mint call also fails under EIP-8151 alone, on its sender's gas limit
  for:
  - notes
- id: replay-tight
  replay: '0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec'
  run: eip8151
  ok: false
  says: a second real mint call fails under EIP-8151 alone, with nobody migrating
  for:
  - notes
- id: compare-control
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  data: '0xdabbdac40000000000000000000000006d3acae715fd579f92d6bd3e0c91b6580ecaa28e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000009cf1ae83d7138a179d277a12263bb66f4542b2330000000000000000000000007e7637cb290d06673059e0ad4d53b32ebfa348fa0000000000000000000000000000000000000000000000000000000000000aec0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000038500000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af07b5000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041922dd86105467fd950e9ab269db834e2fdc9b2b87d5f99f6f3b0dfcd5142db760c33aef64db9aa15b2654783aa67f098692e79746ab4403ca340af4eb29292b81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9cf1ae83d7138a179d277a12263bb66f4542b233'
  at: 26370502
  is: 0x
  says: the real mint calldata succeeds one block before the block that mined it, so it reaches the signature check
  for:
  - notes
- id: compare-override
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  data: '0xdabbdac40000000000000000000000006d3acae715fd579f92d6bd3e0c91b6580ecaa28e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000009cf1ae83d7138a179d277a12263bb66f4542b2330000000000000000000000007e7637cb290d06673059e0ad4d53b32ebfa348fa0000000000000000000000000000000000000000000000000000000000000aec0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000038500000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af07b5000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041922dd86105467fd950e9ab269db834e2fdc9b2b87d5f99f6f3b0dfcd5142db760c33aef64db9aa15b2654783aa67f098692e79746ab4403ca340af4eb29292b81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9cf1ae83d7138a179d277a12263bb66f4542b233'
  at: 26370502
  override:
    '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000070811111111111111111111111111111111111111112710'
  reverts_with: SIGNATURE_IS_INVALID
  says: 'with only slot 0x0e''s signer changed, the same call reverts SIGNATURE_IS_INVALID: the check requires the
    stored signer'
  for:
  - evidence-1
  - what
- id: compare-bytes
  bytecode: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  has: 600e60029054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661167761165f6120f4565b836116699061520b565b6129d690919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff16146116cd57
  says: the mint reads slot 0x0e, masks it to an address and compares the recovered signer
  for:
  - evidence-1
- id: balance-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4c4621b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: question: it can be settled, so it should not be filed as a question - getSigner() from the owner
    is 0x7e7637cb..., the address every real mint recovers, and replacing only the stored signer in the real mint
    call makes it revert SIGNATURE_IS_INVALID, so mint''s trailing bytes do carry a signature checked against the
    stored signer.; the card should be a PQ-17 notice: the mint (0xdabbdac4) accepts a voucher only when it recovers
    to the stored signer 0x7e7637cb (slot 0x0e), which the owner 0x9431... (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The mint 0xdabbdac4 checks the trailing signature of its calldata: it reads the stored signer
    from slot 0x0e, recovers the signer and reverts SIGNATURE_IS_INVALID unless it equals that address; getSigner()
    from the owner returns 0x7e7637cb..., the address every real mint recovers, and replacing only the stored signer
    makes the same calldata revert. The owner 0x94310e76..., a live EOA, can rotate it with setSigner. PQ-17 INFORMATIONAL,
    liveness: once the signer''s account has code every mint reverts until the owner rotates it. The author had
    left this a question; the refuter settled it with a state-override call and a replay, so it becomes a card.
    Its sibling PQ-18 row for the same address is already in the lane.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint at 0xf4c4621b reads the voucher signer from slot 0x0e, masks it to an address, and reverts SIGNATURE_IS_INVALID unless the recovered signer equals it; getSigner() from the owner returns that address, replacing only the stored signer makes the same real calldata revert, and the owner can call setSigner while nobody else can. The replay record shows the real mint failing with code at the signer and under EIP-8151. PQ-17 INFORMATIONAL with a live owner able to rotate."
  claims: "53aa51f4ac9a0e426210907d0a7aadfabb6a406ee7120aa209ee5829722b2dbc"
related: []
---

## What happens

The mint accepts a voucher only when its signature recovers to the stored signer. The owner can replace that signer with setSigner. Once the signer's account has code, every mint reverts SIGNATURE_IS_INVALID until the owner rotates it.

## Evidence

- [the mint](https://etherscan.io/address/0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a#code) reads the signer from slot 0x0e and reverts SIGNATURE_IS_INVALID when the call's signature recovers to another address.
- [setSigner](https://etherscan.io/address/0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a#code) is callable only by the owner, a live key.

## Reviewer notes

### Mechanism

The mint 0xdabbdac4 (selector in the deployed code) checks the trailing signature of its calldata: it reads slot 0x0e at byte offset 2, masks the word to an address, recovers the signer and reverts SIGNATURE_IS_INVALID unless it equals that stored address. Called from the owner, getSigner() returns 0x7e7637cb..., which is the address every real mint recovers; replacing only the stored signer makes the same real mint calldata revert SIGNATURE_IS_INVALID. The owner 0x94310e76... is a live EOA and setSigner(address) is gated on it. Neither ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another party checks: the mint reads the stored signer and compares the recovered address itself.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code, so a signer with code is never asked another way.
- Ruled out: A dead owner: the owner has sent transactions and setSigner succeeds from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
