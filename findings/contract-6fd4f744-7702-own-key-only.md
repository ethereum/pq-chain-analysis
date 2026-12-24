---
id: contract-6fd4f744-7702-own-key-only
format: 2
title: Account's funds lock if it takes this own-key logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  code: bytecode
  code_url: https://etherscan.io/address/0x6fd4f744cdc9e447e05493700609f72c7663cfcc#code
  copies: 5
  family: '0xce486a5c37aaaa1029075d1c4051b29d752fe781a333dd015be53d6a499d182a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  is: delegation
  target: '0x52a6576eb3ac661f459cb294168ee99a4922a07c'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0x52a6576eb3ac661f459cb294168ee99a4922a07c
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: stub
  code: '0x52a6576eb3ac661f459cb294168ee99a4922a07c'
  is: contract
  bytes: 508
  says: the delegate is a 508-byte contract
  for:
  - what
- id: beacon
  call: '0x52a6576eb3ac661f459cb294168ee99a4922a07c'
  fn: beacon()(address)
  is: '0x95e43bf1aa7a0bac2991fff608f2cd0ded83c04e'
  says: the stub reads its implementation from beacon 0x95e43bf1aa7a0bac2991fff608f2cd0ded83c04e
  for:
  - what
- id: impl
  call: '0x95e43bf1aa7a0bac2991fff608f2cd0ded83c04e'
  fn: implementation()(address)
  is: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  says: the beacon's implementation is 0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183
  for:
  - what
- id: logic
  code: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  is: contract
  bytes: 10569
  says: the logic is 10,569 bytes of unverified code
  for:
  - justification
  - what
- id: ec
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: 163014611c8956
  says: the signature helper compares the recovered address with ADDRESS and branches to a revert on mismatch
  for:
  - action
  - evidence-1
  - what
- id: bad
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: 682130b229b4b3b732b960b91b
  says: the mismatch revert carries the reason BadSigner
  for:
  - evidence-1
  - what
- id: cmprev
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: 306001600160a01b0390911603610f0757
  says: revokeAllowancesWithSignature compares the recovered address with ADDRESS and branches to a revert
  for:
  - evidence-1
  - what
- id: cmp1271
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: '16300361172457'
  says: the ERC-1271 check compares the recovered address with ADDRESS and branches to its failure return
  for:
  - evidence-1
  - what
- id: sigeth
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x1fe436f5000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x44b571c1accb11e9607738c6af07f62f610be345'
  reverts_with: BadSigner
  says: sweepETH refuses a valid signature by another key (BadSigner)
  for:
  - evidence-3
  - what
- id: sigtok
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x550507b0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x44b571c1accb11e9607738c6af07f62f610be345'
  reverts_with: BadSigner
  says: sweepToken refuses a valid signature by another key (BadSigner)
  for:
  - evidence-3
  - what
- id: sigtr
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x23663007000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x44b571c1accb11e9607738c6af07f62f610be345'
  reverts_with: SPONSOR_DENY
  says: gaslessTransfer from a caller outside the sponsor list is refused (SPONSOR_DENY)
  for:
  - what
- id: sigtr2
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x23663007000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe8963b6bee41d1c97ba09267484240ca3d9b4375'
  reverts_with: BadSigner
  says: gaslessTransfer from an allowlisted sponsor refuses a valid signature by another key (BadSigner)
  for:
  - evidence-3
  - what
- id: sigad
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0xcce58e15000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe8963b6bee41d1c97ba09267484240ca3d9b4375'
  reverts_with: BadSigner
  says: gaslessApproveAndDeposit from an allowlisted sponsor refuses a valid signature by another key (BadSigner)
  for:
  - evidence-3
  - what
- id: sigrev
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x264c12c900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe8963b6bee41d1c97ba09267484240ca3d9b4375'
  reverts_with: BAD_REVOKE_SIGNER
  says: revokeAllowancesWithSignature refuses a valid signature by another key (BAD_REVOKE_SIGNER)
  for:
  - evidence-3
  - what
- id: sigrev2
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x264c12c900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x44b571c1accb11e9607738c6af07f62f610be345'
  reverts_with: SPONSOR_DENY
  says: revokeAllowancesWithSignature from a caller outside the sponsor list is refused (SPONSOR_DENY)
  for:
  - notes
- id: erc
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature(bytes32,bytes) returns the failure value 0xffffffff for a valid signature by another key
  for:
  - evidence-3
  - what
- id: legacy
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x20c13b0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ca09e83a4d98001e4192161d77c1a845a14050e72532f0a348161eb9d55e0fbb0d0445f03d2d2701732733511d6f07dde0dddd253074550a528ddf3381250afb1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the legacy isValidSignature(bytes,bytes) returns the failure value 0xffffffff
  for:
  - what
- id: revoker
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x2a88170c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x44b571c1accb11e9607738c6af07f62f610be345'
  reverts_with: REVOKER_DENY
  says: emergencyRevokeAllowances from any other caller is refused (REVOKER_DENY)
  for:
  - what
- id: revokerok
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  data: '0x2a88170c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1e678d3eabec5b9740b68ddda1fda4d0493fa91b'
  is: '0xec55b3b400000000000000000000000000000000000000000000000000000000'
  says: the hardcoded revocation batcher may call emergencyRevokeAllowances
  for:
  - what
- id: revzero
  bytecode: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  has: 63095ea7b360e01b845260018060a01b0316908160248401525f6044840152
  says: the revocation helper builds approve(spender, 0) calldata
  for:
  - what
- id: opnonce
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  fn: getOpNonce()(uint256)
  is: '27'
  says: getOpNonce() for this account reads 27
  for:
  - evidence-2
  - what
- id: noncesweep
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  fn: getNonce()(uint256)
  is: '0'
  says: getNonce() for this account reads 0
  for:
  - notes
- id: revnonce
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  fn: getRevocationNonce()(uint256)
  is: '0'
  says: getRevocationNonce() for this account reads 0
  for:
  - notes
- id: nonce
  nonce: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  is: 1
  says: the account has sent 1 transaction
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  is: '1000000000'
  says: the account holds 1 gwei (0.000000001 ETH)
  for:
  - evidence-2
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  is: '74190'
  says: the account holds 0.07419 USDT
  for:
  - evidence-2
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  is: '94240'
  says: the account holds 0.09424 USDC
  for:
  - evidence-2
  - what
  - whose
- id: paused
  call: '0xf0ad23ac25e837d97cb4d68c856ffb29ee76ff8c'
  fn: globalPaused()(bool)
  is: false
  says: the global config is not paused
  for:
  - notes
- id: sweepflag
  call: '0xf0ad23ac25e837d97cb4d68c856ffb29ee76ff8c'
  fn: allowAdminSweep()(bool)
  is: true
  says: the sweep functions are enabled in the global config
  for:
  - notes
- id: sponsor
  call: '0xf0ad23ac25e837d97cb4d68c856ffb29ee76ff8c'
  fn: isSponsorAllowed(address)(bool)
  args:
  - '0xe8963b6bee41d1c97ba09267484240ca3d9b4375'
  is: true
  says: 0xe8963b6bee41d1c97ba09267484240ca3d9b4375 is an allowlisted sponsor
  for:
  - notes
- id: revbatcher
  call: '0x6fd4f744cdc9e447e05493700609f72c7663cfcc'
  fn: REVOCATION_BATCHER()(address)
  is: '0x1e678d3eabec5b9740b68ddda1fda4d0493fa91b'
  says: the logic names 0x1e678d3eabec5b9740b68ddda1fda4d0493fa91b as its revocation batcher
  for:
  - notes
- id: beaconowner
  call: '0x95e43bf1aa7a0bac2991fff608f2cd0ded83c04e'
  fn: owner()(address)
  is: '0xc73d4d68404c9f8750a685cc3f24df1a01a24706'
  says: the beacon owner is 0xc73d4d68404c9f8750a685cc3f24df1a01a24706
  for:
  - notes
- id: safethreshold
  call: '0xc73d4d68404c9f8750a685cc3f24df1a01a24706'
  fn: getThreshold()(uint256)
  is: '1'
  says: the beacon owner Safe has threshold 1
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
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
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fd4f744, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified EIP-7702 account logic (beacon stub 0x52a6576e to implementation 0xff98..., 27 recorded
    ops): all five signature paths recover with ecrecover and require the recovered address to equal ADDRESS, both
    ERC-1271 selectors compare with ADDRESS, and the only non-signature function is restricted to the batcher; no
    TSTORE. PQ-20 migration notice, INFORMATIONAL, funds-locked: the account holds 1 gwei ETH, 0.07419 USDT and
    0.09424 USDC; header value.usd rounds to $0, so the impact rests on the checked balances. The beacon owner Safe
    can replace the implementation. Keep the delegation or move to logic with another key. Refuter agreed; candidate
    (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the account's 7702 delegation runs own-key-only logic (another key reverts BadSigner, ERC-1271 fails) and it holds funds; PQ-20 migration notice holds and no other finding covers it."
  claims: "1901e3216077452bf1f49700bb879d1790ee2cc7923ec80ab6287ee34dcb70c0"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. The logic moves funds only when a signature recovers the account's own address; another key is refused. As real code its own key would recover nothing and it could not send transactions, so its funds lock.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x6fd4f744cdc9e447e05493700609f72c7663cfcc) delegates to this code, its operation counter reads 27 and it holds 1 gwei ETH, 0.07419 USDT and 0.09424 USDC.
- On the [account](https://etherscan.io/address/0x6fd4f744cdc9e447e05493700609f72c7663cfcc), a valid signature by another key reverts BadSigner on the transfer and sweep functions, and the ERC-1271 check returns 0xffffffff for it.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0x52a6576e, a 508-byte stub that reads implementation() from beacon 0x95e43bf1 and delegatecalls it. The implementation 0xff9862cd (10,569 bytes, unverified) has 14 selectors. gaslessTransfer and gaslessApproveAndDeposit require a sponsor, an unused id and an EIP-712 signature checked by the shared verify helper: _recover calls ecrecover with all gas, requires s <= n/2, v 27 or 28 and a non-zero signer, then requires the recovered address to equal ADDRESS (else BadSigner) and bumps opNonce (27 at the block). sweepETH and sweepToken require allowAdminSweep (true) and the same ADDRESS check (else BadSigner), bumping getNonce (0). revokeAllowancesWithSignature requires a sponsor and the ADDRESS check (else BAD_REVOKE_SIGNER), bumping getRevocationNonce (0). emergencyRevokeAllowances is restricted to REVOCATION_BATCHER 0x1e678d3e and only builds approve(spender, 0). isValidSignature(bytes32,bytes) returns the magic value only when the recovered address is ADDRESS; the legacy selector always returns 0xffffffff; no owner or stored-key function exists. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (a delegation still recovers), and EIP-3607 stops an account with code sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: no fixed gas amount; both ecrecover calls forward all remaining gas, and a delegation still recovers under EIP-8151.
- Ruled out: another key: every signature path compares the recovered address with ADDRESS; another key's valid signature reverts BadSigner on the transfer and sweep functions and BAD_REVOKE_SIGNER on revokeAllowancesWithSignature, and isValidSignature returns 0xffffffff.
- Ruled out: another fund path: the only non-signature state-changing function, emergencyRevokeAllowances, reverts REVOKER_DENY unless msg.sender is the hardcoded batcher 0x1e678d3e..., and only builds approve(spender, 0); no owner or stored key exists. The sweeps are enabled (allowAdminSweep true, globalPaused false) but still need the account's signature.
- Ruled out: in use: getOpNonce() reads 27 (bumped after a verified signature); getNonce() and getRevocationNonce() read 0; account nonce 1; holds 1 gwei ETH, 0.07419 USDT and 0.09424 USDC. 90-day activity was not read.
- Ruled out: upgradeable logic: beacon owner 0xc73d4d68... is a Safe (threshold 1) that can replace the implementation; this card describes the code at the block.
- Ruled out: no vouch: the implementation has no TSTORE opcode, so it never writes the amended text's transient-storage vouch.
- Ruled out: team not stated: no verified source or on-chain name; the function set matches AllScale's audited EIP-7702 contracts, but no check names the team for this address.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again, rewritten.
- 2026-12-24: copies 1 -> 5 (#3670).
