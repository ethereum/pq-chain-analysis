---
id: contract-504d9da7-rotate-signer-before-migrating
format: 2
title: Betting contract's signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Bets stop if the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x504d9da79a7913cb014e227675baf0884525e3d6#code
  copies: 2
  family: 8dd3dc0fe5d3e76dc4c851c79af385dc
  upgradeable: 'no'
  admin: '0xdcfc269748b800108b92001035d74861ad42ab1d'
value:
  usd: 95
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSecretSigner with a new key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  has: 6001610a638661245c565b60408051600080825260208083018085529490945260ff8e1682840152606082018d9052608082018c9052915160a08083019493601f198301938390039091019190865af1
  says: the bet function hashes its input, calls the ecrecover precompile (address 1) and compares the result with
    the signer in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the contract carries the revert text for a signature that does not match
  for:
  - evidence-1
  - what
- id: selector-bet
  selector: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  fn: placeBet(uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the bet function the signature guards
  for:
  - what
- id: signer
  call: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  fn: secretSigner()(address)
  is: '0x85cf4b775baa4822003c6ca480daecbf8aec4e45'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x85cf4b775baa4822003c6ca480daecbf8aec4e45'
  is: empty
  says: the signer is an account without code
  for:
  - justification
  - what
- id: setter
  bytecode: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  has: 600054600160a060020a03163314611624
  says: setSecretSigner (0xd702087f) starts with a check that the caller is the owner in slot 0
  for:
  - action
  - justification
  - what
- id: setter-store
  bytecode: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  has: 6003805473ffffffffffffffffffffffffffffffffffffffff19
  says: the setter writes the new signer to slot 3
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  fn: owner()(address)
  is: '0xdcfc269748b800108b92001035d74861ad42ab1d'
  says: the owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xdcfc269748b800108b92001035d74861ad42ab1d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: locked-then
  call: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  fn: lockedInBets()(uint256)
  is: '42841666666666666'
  at: 7600000
  says: the amount locked in bets at block 7,600,000
  for:
  - what
- id: locked-now
  call: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  fn: lockedInBets()(uint256)
  is: '42841666666666666'
  says: the same amount at the pinned block
  for:
  - what
- id: bet-tx
  tx: '0x396566d167e04ae8f2a3ac01ca30d0c2ea4bffeadff1a41d16e0acd1b830ba44'
  to: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  ok: true
  says: a call to the contract's bet function succeeded
  for:
  - evidence-2
- id: signer-slot-same
  storage: '0x504d9da79a7913cb014e227675baf0884525e3d6'
  slot: '0x3'
  is: '0x00000000000000000000000085cf4b775baa4822003c6ca480daecbf8aec4e45'
  at: 7600000
  says: the stored signer was already this key at block 7,600,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-504d9da7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must say the contract is dormant (no bet since block 7,547,836, ETH balance
    52566666666666660 wei and lockedInBets unchanged between block 7,600,000 and the pinned block) instead of the
    cryptic ''locked bets read the same''; checks owner-then, signer-slot-same show state at 7.6M (the card was
    edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Betting contract''s signer must rotate its key before moving to real code. This betting contract
    takes a bet only if its stored signer key signed it. A signer that moves its account to real code stops counting;
    an EIP-7702 delegation keeps working. The owner can replace the key. The stored signer and the locked bets are
    unchanged since block 7.6M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: disagree. Dormancy sentence reworded from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover compared with slot-3 signer, owner-only setSecretSigner, no STATICCALL/ERC-1271; signer and owner are code-less per node."
  claims: "f75687e9b59a02622b245a72eb0bf0c28f0cdac3e564e726fe81567579e34b3b"
related: []
---

## What happens

This betting contract takes a bet only if its stored signer key signed it. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the key. The stored signer and the locked bets are unchanged since block 7.6M.

## Evidence

- [Bytecode](https://etherscan.io/address/0x504d9da79a7913cb014e227675baf0884525e3d6#code) recovers the bet signature and reverts "ECDSA signature is not valid." unless it matches the stored signer.
- [A 2019-03-27 bet call](https://etherscan.io/tx/0x396566d167e04ae8f2a3ac01ca30d0c2ea4bffeadff1a41d16e0acd1b830ba44) succeeded, so it passed that check.

## Reviewer notes

### Mechanism

The bet function (selector 0x7cee9ee8, placeBet with a uint8 v, r, s) hashes its commit data with keccak256, calls the ecrecover precompile (address 1, forwarding all gas) and compares the result with the address in storage slot 3, reverting 'ECDSA signature is not valid.' on a mismatch. Slot 3 is set only by setSecretSigner (0xd702087f), whose guard compares the caller with the owner in slot 0. Both the signer and the owner are accounts without code; the owner has sent transactions. There is no ERC-1271 path: the code holds two CALLs (ecrecover and the ETH transfer) and no STATICCALL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed-gas recovery (PQ-14): the ecrecover CALL passes GAS, all remaining gas.
- Ruled out: a direct path that places a bet without the signature: the dispatcher has one bet-placing function (selector 0x7cee9ee8).
- Ruled out: the signer's own transactions: its nonce is 0, it only signs off chain.
- Ruled out: one more address runs this code (the study's data); its state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
