---
id: contract-6c3fb358-fixed-signer
format: 2
title: Price adapter stops for good if its fixed co-signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the co-signer moves its own account to real code; the key is a constant in fixed code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc#code
  copies: 3
  family: 54bd98588ad6c299c248d8964bc0a668
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 879
impact: liveness
action: Keep co-signer key 0x35c55561 free of real code, or have the core's owner upgrade the core to a new adapter
  first.
evidence_level: executed
checks:
- id: caller
  bytecode: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  has: 7f0000000000000000000000000d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc6001600160a01b0316330361045957
  says: 0xac22bd8c reverts unless the caller is the constant core 0x0d716ca9
  for:
  - evidence-1
  - what
- id: signer
  bytecode: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  has: 7f00000000000000000000000035c55561f08c4a3549817ab6e1a6a9093c2c955c81169116036103b857
  says: the recovered address is compared with the constant 0x35c55561 and the call reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  has: 015282805260015afa
  says: the recovery is a STATICCALL to address 1 forwarding all gas
  for:
  - what
- id: no1271
  bytecode: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer-get
  call: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  data: '0x8c72c54e'
  is: '0x00000000000000000000000035c55561f08c4a3549817ab6e1a6a9093c2c955c'
  says: the adapter reports 0x35c55561 as its signer
  for:
  - justification
- id: core-get
  call: '0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc'
  data: '0xf2f4eb26'
  is: '0x0000000000000000000000000d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  says: the adapter reports 0x0d716ca9 as its core
  for:
  - what
- id: signer-empty
  code: '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: empty
  says: the co-signer has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: 0
  says: the co-signer key has never sent a transaction
  for:
  - notes
- id: upd-tx
  tx: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  to: '0x9a9b06a185e170034db45437ef18e6cbdb181594'
  ok: true
  says: a Safe transaction updating the core's prices succeeded
  for:
  - evidence-2
- id: recent-tx
  tx: '0x068c6bf09f8ea9ea20874d46dc0253170870c1dd67a6907c16e0cf409224bad9'
  to: '0x9a9b06a185e170034db45437ef18e6cbdb181594'
  ok: true
  says: another price update through the same Safe succeeded
  for:
  - notes
- id: replay-code
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: eip8151_signer_code
  ok: false
  says: with real code at 0x35c55561 the update reverts under EIP-8151
  for:
  - evidence-2
  - what
- id: replay-del
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at 0x35c55561 the update still succeeds
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the update succeeds as sent
  for:
  - notes
- id: proxy
  storage: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  says: the core is an EIP-1967 proxy of 0x9d307cdd
  for:
  - action
- id: upg
  selector: '0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  fn: upgradeToAndCall(address,bytes)
  says: the core's implementation has the UUPS upgrade function
  for:
  - action
- id: owner
  call: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  fn: owner()(address)
  is: '0x919bf7ba0795bb7e69d6920864ecb3861a2359dd'
  says: the core's owner is 0x919bf7ba
  for:
  - action
- id: upgraded-later
  storage: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008ee36ecdcf6af8a42c09554cc03c415554a20b42'
  at: 26538999
  says: the core's implementation changed after the block, so its owner can and does upgrade it
  for:
  - action
- id: safe-owners
  call: '0x9a9b06a185e170034db45437ef18e6cbdb181594'
  fn: getOwners()(address[])
  is:
  - '0x278e38f27e3553e624a8ec3249ccdd654f237c20'
  - '0x4a6d92e9d102b0ad69b3b53c0bfc9641092635ac'
  - '0xe8d16f2cf7bcc778155a7fc15bb93faba70aad07'
  - '0x69cfa4e6ac1b3d80bfff86dc66d9d685056146a0'
  - '0xdbbabdd8cc18668a48f3f6e93b19e71cb2c14de8'
  says: the updating Safe's owners do not include 0x35c55561
  for:
  - notes
- id: core-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  is: '5419770639'
  says: the core that relies on this adapter holds about 5,419.77 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c3fb358, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card names the core''s ~5,420 USDC but not whose it is or what a stop of price updates
    does to it; it should say both or drop what-3 (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified price adapter for core 0x0d716ca9: accepts reports only from the core and only when
    ECDSA recovers the constant key 0x35c55561 (no setter, no ERC-1271); replays show real code at the key breaks
    it and a delegation does not. A key-holder migration notice: INFORMATIONAL PQ-17 (re-rated from LOW), candidate
    with the key holder and an adapter switch on the core open. Reader correction on the refuter''s objection (whose
    not stated): the sentence on the core''s USDC was dropped.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: caller, signer, rec and no1271 hold in the bytecode: reports from the core pass only if ecrecover yields the constant 0x35c55561"
  claims: "925cb781b70b9e2818e136ca99cc2e57ee74ce97799a418542577f2b5d92067e"
related: []
---

## What happens

This adapter checks price reports for the core 0x0d716ca9 and accepts one only if it is signed with ECDSA by key 0x35c55561, a constant in its code. If that account takes real code, it refuses every report; an EIP-7702 delegation keeps working.

## Evidence

- [The adapter](https://etherscan.io/address/0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc#code) accepts calls only from the core and compares the recovered signer with constant 0x35c55561.
- [A real price update](https://etherscan.io/tx/0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8) reverts in a replay with real code at 0x35c55561 and succeeds with a delegation there.

## Reviewer notes

### Mechanism

Unverified 1,817-byte code with no storage reads. Function 0xac22bd8c reverts (0x7bfa4b9f) unless CALLER is the constant core 0x0d716ca9. It decodes a report (int64, int32, int64[6], uint64 time, bytes signature), reverts unless the time is inside the window the core passes (0x560f23c7) and the first int64 is positive, builds an EIP-712 digest with the constant domain separator 0x5c91b815 and type hash 0x9b66d7f0, recovers it with a STATICCALL to address 1 that forwards all gas, and reverts (0x4510bc7d) unless the result equals the constant 0x35c55561; on success it returns the decoded values. 0x8c72c54e returns the signer and 0xf2f4eb26 the core. The core is an EIP-1967 UUPS proxy owned by contract 0x919bf7ba, which upgraded it after the block. Price updates reach the core from Safe 0x9a9b06a1 (2 of 5); 0x35c55561 is not among its owners, has no code and has sent no transaction (nonce 0), so it is an off-chain signing key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: the code holds no isValidSignature selector, and the replay with code at the signer reverts.
- Ruled out: A break with nobody migrating: the recovery forwards all gas, and the replay of the same update under EIP-8151 alone succeeds.
- Ruled out: A replaceable signer: the signer is pushed as a constant and the code reads no storage; the address is not a proxy.
- Ruled out: A replay that blames another check: the replay puts code only at 0x35c55561, which is neither a Safe owner of 0x9a9b06a1 nor the core; the Pyth-style payload inside each report is signed by other keys.
- Ruled out: A dormant path: the dossier shows 552 recoveries of 0x35c55561 by this address in the two weeks to block 26,438,812, and update 0x068c6bf0 at block 26,344,002 succeeded.
- Ruled out: Copies: the study counts 3 addresses with this code; the dossier names none, so they were not read.

### Questions

- Who holds key 0x35c55561 (the team or an outside price service), and can the core switch to a new adapter by a setting, without an upgrade? The core's storage layout is not verified, and the adapter address was not found as a constant in the core's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
