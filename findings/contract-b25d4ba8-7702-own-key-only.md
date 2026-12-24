---
id: contract-b25d4ba8-7702-own-key-only
format: 2
title: Account's claim sweep stops working if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  code: bytecode
  code_url: https://etherscan.io/address/0xb25d4ba894bbe7c3a191ab47b69092781f4318b7#code
  copies: 18
  family: '0xe7b0340bef9e13577377a92c0d1cc9f30bda4d2f5c874709f94f4d88677eb4af'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before taking this logic as real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  is: delegation
  target: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0xcc1b2113c8775c545660a8ac0bebe425da12f938
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  code: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  is: contract
  bytes: 2684
  says: the delegate is a 2,684-byte unverified contract
  for:
  - evidence-1
  - justification
  - what
- id: sweepsel
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 6395a9d701
  says: the delegate's dispatcher has the 0x95a9d701 sweep selector
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 60015afa
  says: the sweep calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 1630810361047e57
  says: after recovery the sweep compares the recovered address with ADDRESS and jumps to a revert on mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 63145ba8f560e11b
  says: the mismatch branch reverts with selector 0x28b751ea
  for:
  - evidence-1
  - what
- id: no1271a
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the delegate's code
  for:
  - what
- id: no1271b
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is absent from the delegate's code
  for:
  - what
- id: no1271call
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  data: '0x1626ba7e'
  reverts: true
  says: a call to isValidSignature(bytes32,bytes) on the account reverts
  for:
  - evidence-3
  - what
- id: no1271call2
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  data: '0x20c13b0b'
  reverts: true
  says: a call to the legacy isValidSignature(bytes,bytes) on the account reverts
  for:
  - evidence-3
  - what
- id: digest
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  data: '0x5784f2730000000000000000000000007cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000001'
  is: '0x984995450381a0430f212484e3ebf1adc2c9441894731a7ad3b6d645bab2997e'
  says: the digest view returns 0x9849... for the sweep parameters
  for:
  - evidence-3
  - what
- id: sigother
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  data: '0x95a9d7010000000000000000000000007cc324f1fd4c0d5eecbcdc66ca12cc07e80540c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418070e7be367174d739ce37923dcd94c752c83a2c44556e38de9f6b71ff2460bb393e459e7c55797aa68707be0783d9083d4cbfe3f4815c7e997de8a7b9a2b50b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x28b751ea000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000b25d4ba894bbe7c3a191ab47b69092781f4318b7'
  says: the sweep with a valid signature by another key reverts 0x28b751ea naming that signer and the account
  for:
  - action
  - evidence-3
  - what
- id: sweepnonce
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  fn: sweepNonce()(uint256)
  is: '1'
  says: sweepNonce() for this account reads 1
  for:
  - evidence-2
- id: nsl
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  fn: NONCE_SLOT()(bytes32)
  is: '0xdaec397e6af2c826408b09abcfc47ec4e78b7683adf2c145e804d50a6771852f'
  says: NONCE_SLOT() returns the one storage slot the code uses
  for:
  - notes
- id: name
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  fn: NAME()(string)
  is: NativeClaimSweeper
  says: NAME() returns NativeClaimSweeper
  for:
  - what
- id: allowed
  call: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  fn: isAllowedTarget(address)(bool)
  args:
  - '0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0'
  is: true
  says: 0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0 is the allowed claim target
  for:
  - what
- id: targetconst
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0
  says: the delegate holds the allowed target 0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0
  for:
  - what
- id: callflow
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 824797826040519384928337810182815203925af1
  says: the sweep copies calldata and calls the target with all remaining gas
  for:
  - what
- id: callflow2
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 479283039283116104415780831061042a575f80808086865af1
  says: after the target call the sweep measures the ETH received and calls the receiver with it
  for:
  - what
- id: guard
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: a088f8ccc32341f2c3d41f75865f27b95dd773ba32e46a33cb08e10b73ae71d2
  says: the only TSTORE slot is the fixed reentrancy-guard slot 0xa088f8...
  for:
  - notes
- id: novouch
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 0a49df071b52ad385cf3b868cfb9a22dcb15cf05316eb181a1c94a3b7ef68e19
  absent: true
  says: the EIP-8151 vouch prefix is absent from the delegate's code
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: nonce
  nonce: '0xb25d4ba894bbe7c3a191ab47b69092781f4318b7'
  is: 139
  says: the account's nonce is 139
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
- who: r-b25d4ba8, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 delegate 0xcc1b2113 (2,684 bytes, NativeClaimSweeper): sweep 0x95a9d701
    calls ecrecover with all gas, requires the recovered address to equal ADDRESS (revert 0x28b751ea otherwise),
    forwards ETH from the fixed allowed target 0x7cc324f1 to the signed receiver; no ERC-1271 selectors, no stored
    key, no vouch. PQ-20 migration notice, INFORMATIONAL, liveness (bytecode candidate). Reader correction: nonce
    check says the account''s nonce is 139 (an applied authorization also raises the nonce). Fix: keep the delegation
    or move to logic with another key. Refuter agreed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26,671,451: the account's 23-byte delegation to 0xcc1b2113 runs a sweep requiring ecrecover == the account itself, no ERC-1271 or other key; no other card covers it."
  claims: "2fd52a70bf96df4d930b3aa64b77aabef43c7d6f666e03c5b0923e6e61639394"
related: []
---

## What happens

This account runs unverified claim-sweeper logic through an EIP-7702 delegation. Its sweep forwards ETH from an allowed target only on a signature recovering to the account itself; another key is refused. As real code its key recovers nothing and it cannot send transactions, so the sweep stops.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xcc1b2113c8775c545660a8ac0bebe425da12f938#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xb25d4ba894bbe7c3a191ab47b69092781f4318b7) delegates to this code, its sweep nonce reads 1, and it holds no ETH.
- On the [account](https://etherscan.io/address/0xb25d4ba894bbe7c3a191ab47b69092781f4318b7), a valid signature by another key reverts with an error naming that signer and the account, and both ERC-1271 selectors revert.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0xcc1b2113c8775c545660a8ac0bebe425da12f938, a 2,684-byte unverified contract whose 12 selectors are NAME() ('NativeClaimSweeper'), VERSION() ('1'), NONCE_SLOT(), sweepNonce(), isAllowedTarget(address), two getters, the digest view 0x5784f273, the pure ERC-721/ERC-1155 receiver hooks, and the sweep 0x95a9d701. The sweep requires the target to be the fixed allowed target 0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0, a nonzero receiver other than ADDRESS, nonzero minOut, block.timestamp <= deadline, nonce == stored sweepNonce (1 at the block), and a 65-byte low-s signature whose ecrecover (all remaining gas, at 0x9f5) equals ADDRESS; else it reverts 0x28b751ea naming the signer and the account. It bumps sweepNonce (the only storage slot, NONCE_SLOT), calls the target with the signed claimData, requires the ETH received >= minOut and sends it to the receiver. No ERC-1271 selector (0x1626ba7e, 0x20c13b0b absent; calls revert), no stored key, no owner or setter. The only TSTORE writes and clears the fixed reentrancy-guard slot 0xa088f8...; the vouch prefix is absent and no slot from the ecrecover input is written, so the logic never vouches. Under EIP-8151 ecrecover returns nothing for real code (a delegation still recovers), and EIP-3607 stops an account with real code sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: erc1271: both ERC-1271 selectors (0x1626ba7e, 0x20c13b0b) are absent and calls to them on the account revert; no path asks a signer with real code another way.
- Ruled out: another key: the sweep compares the recovered address with ADDRESS and reverts 0x28b751ea; a valid signature by another key reverts that way. No stored key exists; the only storage slot is the sweep nonce.
- Ruled out: direct-path: the only state-changing function is the sweep, which needs the signature; the receiver hooks are pure and empty-calldata ETH transfers stop without moving funds; no owner, admin or setter exists.
- Ruled out: breaks-by-itself: the ecrecover call forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), and a delegation still recovers under EIP-8151; nothing breaks with nobody migrating.
- Ruled out: no vouch: the only TSTORE writes and clears the fixed reentrancy-guard slot 0xa088f8...; the vouch prefix is absent and no slot derived from the ecrecover input is written.
- Ruled out: in use: the account holds the delegation at the block, has sent 139 transactions, and sweepNonce() reads 1; 90-day activity was not read.
- Ruled out: value: the account holds no ETH; the tool reads value.usd 0 and no priced tokens. Unpriced tokens and NFTs were not read.
- Ruled out: team not stated: no verified source or on-chain name for the account or its delegate.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again; checks re-run.
- 2026-12-24: copies 1 -> 18 (#3670).
