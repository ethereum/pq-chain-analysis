---
id: tollanuniversegenesisavatars-7bc8c336-sender-gas-limits
format: 2
title: Avatar claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Two replayed claims had about 1,000 gas spare, under the 3,100 more the recovery costs; the sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  name: TollanUniverseGenesisAvatars
  code: verified
  code_url: https://etherscan.io/address/0x7bc8c3364e33c1af927dc51c23c16dbc376c409d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x449b94d779f86f7743d4c7fd82acd0c350cedd0b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 431
impact: liveness
action: Re-estimate the gas limit sent with claimBatch under EIP-8151 rules, wherever the claim flow sets it.
evidence_level: executed
checks:
- id: claim
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: src/TollanUniverseGenesisAvatars.sol
  lines:
  - 88
  - 91
  has: function claimBatch(uint256[] calldata tokenIds, uint256 deadline, bytes calldata signature)
  says: holders claim through claimBatch, which is whenNotPaused
  for:
  - what
- id: recover
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: src/TollanUniverseGenesisAvatars.sol
  line: 100
  has: ECDSA.tryRecover(_hashTypedDataV4(structHash), signature);
  says: claimBatch recovers the signature over the claim
  for:
  - evidence-3
  - what
- id: match
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: src/TollanUniverseGenesisAvatars.sol
  line: 101
  has: recovered != signer) revert InvalidSigner();
  says: the recovered address must be the stored signer
  for:
  - evidence-3
  - what
- id: mint
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: src/TollanUniverseGenesisAvatars.sol
  lines:
  - 96
  - 104
  has: _mintEach(to, tokenIds);
  says: a claim mints the ids to the caller, the holder
  for:
  - whose
- id: doc
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: src/TollanUniverseGenesisAvatars.sol
  line: 25
  has: using a signature from the migration server's signer
  says: the signature comes from the migration server's signer
  for:
  - what
- id: ecr
  source: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the plain ecrecover builtin
  for:
  - evidence-3
  - what
- id: gas-all
  bytecode: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  has: 5b505afa
  says: 'the code''s STATICCALLs take GAS: no fixed gas amount'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: signer
  call: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  fn: signer()(address)
  is: '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  says: the stored signer is 0x349c47aa
  for:
  - what
- id: signer-code
  code: '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: empty
  says: the signer is a plain account, not touched before the recovery
  for:
  - what
- id: t1
  tx: '0x3619bef1bd056ca384e64dc217dbc7c8911c4b2e88ffec034e9b9de3c75a876d'
  to: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  ok: true
  says: 'claim of one id: limit 108,212, used 107,204'
  for:
  - evidence-1
- id: t2
  tx: '0x32954ca0baca931745179d26e4da25b5de831020877e0efd0d6e113350cd966e'
  to: '0x7bc8c3364e33c1af927dc51c23c16dbc376c409d'
  ok: true
  says: 'claim of one id: limit 73,889, used 73,016'
  for:
  - evidence-2
- id: r1-today
  replay: '0x3619bef1bd056ca384e64dc217dbc7c8911c4b2e88ffec034e9b9de3c75a876d'
  run: today
  ok: true
  says: the claim succeeds as sent today
  for:
  - evidence-1
  - justification
  - what
- id: r1-eip
  replay: '0x3619bef1bd056ca384e64dc217dbc7c8911c4b2e88ffec034e9b9de3c75a876d'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0x32954ca0baca931745179d26e4da25b5de831020877e0efd0d6e113350cd966e'
  run: today
  ok: true
  says: the claim succeeds as sent today
  for:
  - evidence-2
  - justification
  - what
- id: r2-eip
  replay: '0x32954ca0baca931745179d26e4da25b5de831020877e0efd0d6e113350cd966e'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bc8c336, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Tollan Universe Genesis Avatars: two real claimBatch transactions left 1,008 and 873 gas spare, under
    the ~3,100 extra a cold recovery costs under EIP-8151, and both run out of gas in replay; the recovery forwards
    all gas, so the sender''s gas limit is the fix. LOW PQ-18, candidate (no more-gas replay). The signer migration
    notice is the existing rotate-signer card. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBatch recovers via ecrecover with all gas (lines 100-101, ECDSA.sol:148); node: tx limits 108,212/73,889 vs used 107,204/73,016, spare under 3,100"
  claims: "482951d6efb3575987ef837de526226f340f638a78ed294dc42c565455ff8246"
related: []
---

## What happens

TollanUniverseGenesisAvatars mints migrated avatars to holders who call claimBatch with the migration server's signature, recovered with no fixed gas amount. Two recent claims left about 1,000 gas spare, under the 3,100 more the recovery costs under EIP-8151; replayed, both run out of gas.

## Evidence

- [A claim on 2026-11-13](https://etherscan.io/tx/0x3619bef1bd056ca384e64dc217dbc7c8911c4b2e88ffec034e9b9de3c75a876d) set a limit 1,008 above the gas it used; replayed under EIP-8151 it runs out of gas.
- [A claim on 2026-11-07](https://etherscan.io/tx/0x32954ca0baca931745179d26e4da25b5de831020877e0efd0d6e113350cd966e) left 873 gas spare; replayed under EIP-8151 it also runs out of gas.
- [claimBatch](https://etherscan.io/address/0x7bc8c3364e33c1af927dc51c23c16dbc376c409d#code) recovers the signature with ecrecover, given all available gas, and requires the stored signer.

## Reviewer notes

### Mechanism

claimBatch (lines 88-106, whenNotPaused; paused() is false at the block) builds an EIP-712 hash of the caller, the ids, the caller's nonce and the deadline, recovers it with ECDSA.tryRecover (line 100), which calls the ecrecover builtin (ECDSA.sol line 148), and requires the result to equal signer() (line 101), 0x349c47aa, a plain account with nonce 0. It then mints the ids to the caller (lines 103-104). The runtime code has two STATICCALLs, both given GAS, so no gas amount is fixed in the code; the sender's limit decides. The signer's account is not touched before the recovery, so EIP-8151 adds 3,100. Tx 0x3619bef1 (block 26,409,470, one id) used 107,204 of a 108,212 limit (1,008 spare); tx 0x32954ca0 (block 26,362,387, one id) used 73,016 of 73,889 (873 spare). Both call only this contract, from plain accounts, and recover only the signer. The study's replays: both succeed today and run out of gas under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: both STATICCALLs in the runtime code take GAS; ecrecover is the Solidity builtin.
- Ruled out: a closed claim: paused() is false at the block and claims ran to block 26,425,302 in the study's window.
- Ruled out: other signed steps in the replayed transactions: each calls claimBatch on this contract only, and the one recovery is the stored signer's.
- Ruled out: the signer's migration notice: the replay of 0x3619bef1 with code at the signer reverts; that is a separate notice for the owner (setSigner, lines 133-136), not folded here.
- Ruled out: how many claims had tight limits: only the two replays were measured; 431 transactions called the contract in 90 days.

### Questions

- The dossier lists no eip8151_more_gas run for either claim, so that a higher limit lets the claim pass rests on the code giving the recovery all available gas, and the card gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
