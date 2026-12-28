---
id: contract-ad6dba21-fixed-signer
format: 2
title: Frenly Flyz claim signer is fixed in the code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pass holders lose the token claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad6dba21064022657813661ebe3308efc2813a3e'
  code: decompiled
  code_url: code/0xa92ea5c115ac984b79c25b26d5c573bc783272cb8d533135094c9a16d0ae8fff.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
value:
  usd: 264
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the claim signer's account without real code while claims stay open, or deploy a new claim contract
  with a new signer first.
evidence_level: bytecode
checks:
- id: name
  call: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: name()(string)
  is: Frenly Flyz
  says: the token's name
  for:
  - what
- id: claim-sel
  bytecode: '0xad6dba21064022657813661ebe3308efc2813a3e'
  has: 634eec5024
  says: the signed claim function 0x4eec5024 is in the dispatcher
  for:
  - what
- id: signer-const
  bytecode: '0xad6dba21064022657813661ebe3308efc2813a3e'
  has: 7387a7219276164f5740302c24f5d709830f4ed91f
  says: the signer is a constant pushed by the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notsigned
  bytecode: '0xad6dba21064022657813661ebe3308efc2813a3e'
  has: 4d696e74206e6f74207369676e656421
  says: a wrong signer reverts with Mint not signed!
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x87a7219276164f5740302c24f5d709830f4ed91f'
  is: empty
  says: the signer has no code today
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad6dba21064022657813661ebe3308efc2813a3e'
  is: '146547972000000000'
  says: the contract holds 0.146547972 ETH
  for:
  - what
- id: release-sel
  selector: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: release(address)
  says: a PaymentSplitter release is in the code
  for:
  - evidence-2
- id: release-works
  call: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: release(address)()
  args:
  - '0x7d6f7fb391cd36bade7baa7465581d9826a8d97d'
  from: '0x0000000000000000000000000000000000000001'
  is: ''
  says: anyone can release a payee's ETH share
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: shares
  call: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: totalShares()(uint256)
  is: '105'
  says: the ETH is split among payees by 105 shares
  for:
  - evidence-2
  - whose
- id: payee2
  call: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: payee(uint256)(address)
  args:
  - '2'
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the owner is one of the payees
  for:
  - whose
- id: owner
  call: '0xad6dba21064022657813661ebe3308efc2813a3e'
  fn: owner()(address)
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the owner at the block
  for:
  - action
  - whose
- id: recover-text
  bytecode: '0xad6dba21064022657813661ebe3308efc2813a3e'
  has: 43616e6e6f74207265636f76657220616674657220747261
  says: the signed function refuses a token already transferred ('Cannot recover after tra...')
  for:
  - what
- id: id2-unset
  storage: '0xad6dba21064022657813661ebe3308efc2813a3e'
  slot: '0xc3a24b0501bd2c13a7e57f2db4369ec4c223447539fc0724a9d55ac4a06ebd4d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: id 2 has no owner in storage, so the signed function can still hand it out
  for:
  - what
  - notes
- id: id68-set
  storage: '0xad6dba21064022657813661ebe3308efc2813a3e'
  slot: '0xd5310f85f4460a57771b0ba7c922e1273458411836157e863377c3ceba09ccc5'
  is: '0x000000000000000000000000f94e873b60282f3962f05b962dea651ed25eb865'
  says: id 68, which has a Transfer event after its mint, has its owner in the same mapping
  for:
  - notes
- id: mirror-supply
  call: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  fn: totalSupply()(uint256)
  is: '4012'
  says: FLY Pass, which the ids mirror, has 4,012 tokens
  for:
  - what
- id: owner2-mirror
  call: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: FLY Pass id 2 has an owner
  for:
  - what
- id: "who-sends"
  tx: "0xf9dc5270a66ac262964c164d109d455528a0eb8379ce2f2afec1f29eea7290bb"
  to: "0xad6dba21064022657813661ebe3308efc2813a3e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ad6dba21, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: 0x4eec5024 does not mint; it reassigns an existing id (mirrored from FLY Pass 0x38ca..dc4d)
    to the signed-for caller if never transferred; nearly all 4,012 ids are still unclaimed (totalSupply() reads
    0 and does not count them), so the card should say so (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Frenly Flyz: the signed function (0x4eec5024) hands a holder an untransferred token
    mirrored from FLY Pass (4,012 ids, nearly all still claimable) only with the signature of a key fixed in the
    code, no setter; the 0.1465 ETH goes to nine payees through release, unsigned: liveness. Re-rated MEDIUM to
    INFORMATIONAL, PQ-17. The refuter''s objection (it does not mint; the path is open) was applied by the reader
    with its checks.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim 0x4eec5024 requires ECDSA recover == constant 0x87a72192 and reverts Mint not signed! (bytecode), no writer; release pays payees unsigned; signer no code; holders lose, unfixed third-party"
  claims: "6f1b0e91c8938830ffdb56f3666555702ecaa933642ac2fa3263fd6444729f2f"
related: []
---

## What happens

Frenly Flyz hands a holder an untransferred token, mirrored from FLY Pass, only with an ECDSA signature of a key fixed in the code. If that key's account takes real code, claims stop. Pass holders cannot make it vouch; a 7702 delegation still works. The 0.1465 ETH held stays payable to the payees.

## Evidence

- The [bytecode](https://etherscan.io/address/0xad6dba21064022657813661ebe3308efc2813a3e#code) holds the signer 0x87a7...d91f and the revert text "Mint not signed!".
- [release](https://etherscan.io/address/0xad6dba21064022657813661ebe3308efc2813a3e#code) pays any of the nine payees its share with no signature; a simulated call succeeds.

## Reviewer notes

### Mechanism

Decompiled: function 0x4eec5024(uint256 id, bytes sig) recovers a signer with OpenZeppelin ECDSA and requires it to equal the constant 0x87a7219276164f5740302c24f5d709830f4ed91f (revert 'Mint not signed!'), then assigns token ids 1 to 4,012 to the caller, consulting FLY Pass (0x38ca...dc4d) ownerOf and balanceOf. No other function writes the signer; the owner functions are renounceOwnership and transferOwnership only. A PaymentSplitter part (release, shares, totalShares 105, nine payees) pays the contract's ETH with a full-gas call. At the block the signer has no code and nonce 0; the contract holds 0.146547972 ETH. Amended text: pass holders need the key's signature and lose the token claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: release(address) for each payee succeeds in a simulated call from a plain address.
- Ruled out: an ERC-1271 route for a signer with code: the decompiled claim compares an ecrecover result with the constant only.
- Ruled out: claims closed for good: no check shows all 4,012 ids are assigned; the path stays open.
- Ruled out: a closed path because all 4,012 ids are minted. Their mint events, all by block 14,226,946, set no owner in storage. The signed function needs an id whose owner slot is still zero: id 2's is, and only 89 ids have a later Transfer event.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: #6037: the open question is answered: the path is open, since a mint event leaves the owner slot at zero.
