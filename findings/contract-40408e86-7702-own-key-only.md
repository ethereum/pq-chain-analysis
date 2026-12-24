---
id: contract-40408e86-7702-own-key-only
format: 2
title: Account's own key stops counting if it takes UxuySmartProxyV3 as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  code: verified
  code_url: https://etherscan.io/address/0xa2c6eb5f4095a19571a206f39612faadbbe702cf#code
  copies: 713
  family: '0x35f63968e17aac03c6228c155b20eb973c960c91fca4944e5c6a2817980bd9e0'
value:
  usd: 135
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  is: delegation
  target: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  says: the account holds an EIP-7702 delegation to UxuySmartProxyV3 0xa2c6...02cf
  for:
  - action
  - justification
  - what
  - whose
- id: deleg2
  code: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  is: delegation
  target: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  at: 26538999
  says: the delegation is still in place at block 26,538,999
  for:
  - what
- id: nonce
  nonce: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  is: 1
  says: 'the account has nonce 1: an EOA'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  is: '75000251952834597'
  says: the account holds 0.075 ETH
  for:
  - evidence-2
  - what
  - whose
- id: name
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  line: 19
  has: contract UxuySmartProxyV3 is
  says: the verified logic is UxuySmartProxyV3
  for:
  - what
- id: onlyowner
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  lines:
  - 77
  - 83
  has: msg.sender == address(this) && tx.origin == address(this),
  says: onlyOwner needs the account as both caller and transaction origin
  for:
  - action
  - evidence-2
  - what
- id: adminsig
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  line: 194
  has: _verifyOwnerSig(_hashTypedData(_executeStructHash(params)), params.ownerSignature);
  says: an admin-relayed batch always needs the owner's signature
  for:
  - evidence-1
  - what
- id: rec
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  line: 123
  has: ECDSA.tryRecover(digest, sig);
  says: the owner's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  line: 125
  has: require(recovered == address(this), "Invalid owner signature");
  says: the recovered signer must be the account itself
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: erc1271
  source: '0xa2c6eb5f4095a19571a206f39612faadbbe702cf'
  file: contracts/UxuySmartProxyV3.sol
  line: 260
  has: if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: isValidSignature accepts only a signature recovering to the account
  for:
  - evidence-1
- id: erc1271-no
  call: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: isValidSignature rejects a signature by another key
  for:
  - evidence-1
- id: badsig
  call: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  data: '0x922b79e700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x11c9c9a8e439e3049e9fe7fe4d59d8713bc48046'
  reverts_with: Invalid owner signature
  says: a listed admin's batch signed by another key reverts
  for:
  - evidence-1
  - what
- id: notadmin
  call: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  data: '0x922b79e700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Not an authorized admin
  says: a relayed batch from a caller that is not a listed admin reverts
  for:
  - what
- id: selfok
  call: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  is: 0x
  says: the unsigned batch succeeds when the account sends it itself
  for:
  - action
  - evidence-2
  - what
- id: selfno
  call: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x11c9c9a8e439e3049e9fe7fe4d59d8713bc48046'
  reverts_with: Not the owner
  says: the unsigned batch reverts for any caller but the account
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x5d4b1664c96c64ea67781a29f4e25239d9258dc0107d820687d472a6c03791d8'
  to: '0x40408e86aaf13f9e7663e9a73e95927a2f410832'
  ok: true
  says: an admin's relayed batch on the account succeeded
  for:
  - evidence-3
- id: rs-8151
  replay: '0xbcfb7d2a2c056d4a7a108c45c499bddbf25d9d2b321b09e0699c5f98746f68c2'
  run: eip8151
  ok: true
  says: a relayed batch on another account of this logic passes under EIP-8151
  for:
  - notes
- id: rs-real
  replay: '0xbcfb7d2a2c056d4a7a108c45c499bddbf25d9d2b321b09e0699c5f98746f68c2'
  run: eip8151_self_real_code
  ok: false
  says: it reverts once that account holds this logic as real code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-40408e86, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on UxuySmartProxyV3 0xa2c6...02cf (verified; 727 addresses): executeBatch needs
    msg.sender and tx.origin to be the account; executeBatchByAdmin needs a signature recovering to the account;
    ERC-1271 own key only. As real code the 0.075 ETH here locks. LOW -> INFORMATIONAL PQ-20, funds-locked, users.
    Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 713, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "f26a9b4c775b6d5ec565e90fc2965bf0c61d6f08970273315e626867b5ee1ba9"
related: []
---

## What happens

This account runs UxuySmartProxyV3 by an EIP-7702 delegation, which keeps working. It moves funds only on its own transaction or an admin-relayed batch its own key signed. As real code its signatures would stop recovering and it could not send transactions: its 0.075 ETH would lock.

## Evidence

- The [logic](https://etherscan.io/address/0xa2c6eb5f4095a19571a206f39612faadbbe702cf#code) runs an admin-relayed batch only if the signature recovers to the account; its ERC-1271 check does the same.
- Its unsigned batch runs only when the [account](https://etherscan.io/address/0x40408e86aaf13f9e7663e9a73e95927a2f410832) sends the transaction itself; the account holds 0.075 ETH.
- [A relayed batch](https://etherscan.io/tx/0x5d4b1664c96c64ea67781a29f4e25239d9258dc0107d820687d472a6c03791d8) on the account succeeded on 2026-10-05.

## Reviewer notes

### Mechanism

An EOA (nonce 1) whose code is the EIP-7702 indicator to UxuySmartProxyV3 0xa2c6eb5f4095a19571a206f39612faadbbe702cf (verified, no proxy). executeBatch (lines 166-178) runs calls only under onlyOwner (lines 77-83): msg.sender and tx.origin must both be the account. executeBatchByAdmin (lines 181-212) needs a caller the UxuyRegistry lists as admin, checks the deadline and stored nonce, and calls _verifyOwnerSig (lines 122-126): ECDSA.tryRecover of the EIP-712 digest must equal address(this); then it may pay a gas fee to a listed receiver and runs the calls. isValidSignature (lines 258-264) answers the magic value only for a hash recovering to address(this). The rest are onlyOwner pause switches, receive and token hooks. No stored key and no signature-free exit for anyone else. As a delegation the account keeps signing under EIP-8151. As real code, ecrecover returns nothing for it, so relayed batches and ERC-1271 answers fail, and EIP-3607 stops it sending transactions, so executeBatch cannot run: its 0.075 ETH would lock. The last relayed batch found is 0x5d4b...91d8 of 2026-10-05 (block 26,122,781), sent by admin 0x11c9c9a8e439e3049e9fe7fe4d59d8713bc48046.

### Checks

- Header facts: this address alone, at block 26,438,999; 713 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key route: the recovered address is compared with address(this) only (lines 125 and 260); the logic stores only a nonce, a reentrancy flag and a pause flag.
- Ruled out: a platform admin exit without the owner's signature: executeBatchByAdmin always calls _verifyOwnerSig (line 194); a bad signature from a listed admin reverts 'Invalid owner signature' and a plain caller reverts 'Not an authorized admin'.
- Ruled out: a direct call by anyone else: executeBatch from the admin reverts 'Not the owner'.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.tryRecover with no fixed gas amount; the family's replay 0xbcfb7d2a2c056d4a7a108c45c499bddbf25d9d2b321b09e0699c5f98746f68c2 (another account of this code, 0x3fb083102aeeae4b856d1f42b00f88e50f7e28a8) passes under EIP-8151 and reverts only with this logic as real code at that account.
- Ruled out: unused address: a live EOA holding 0.075 ETH whose relayed batches ran in the 90 days to the block.
- Ruled out: copies: the study counts 727 accounts on this logic; its richest is 0x5a46c22e87bd3b9b713c1aa22fe6bf5ff8f65dd4; EIP-7702 accounts get no copy rows.
- Ruled out: consistency: the only other card on this logic or address is this row's old format-1 card.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 727 -> 713, every account on the delegate at block 26,438,999 (#3670).
