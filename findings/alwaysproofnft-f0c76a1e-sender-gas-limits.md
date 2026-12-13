---
id: alwaysproofnft-f0c76a1e-sender-gas-limits
format: 2
title: 'AlwaysProof: signed NFT mints with tight gas limits fail under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: ecrecover gets all remaining gas, so a new gas estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  name: AlwaysProofNFT
  code: verified
  code_url: https://etherscan.io/address/0xf0c76a1e2e672044bd59b7b521ea6063e733614d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ee010fd101a26c96c5d7a3612f4bc4c709d299f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Have senders of signed mint calls, and any mint page that sets their gas, re-estimate gas after EIP-8151
  activates.
evidence_level: executed
checks:
- id: name
  call: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  fn: name()(string)
  is: AlwaysProof
  says: the contract's name() is AlwaysProof
  for:
  - what
- id: src-mint
  source: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  file: contracts/AlwaysProofNFT.sol
  lines:
  - 143
  - 156
  has: bytes memory signature,
  says: mint takes a signature
  for:
  - action
- id: src-recover
  source: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  file: contracts/AlwaysProofNFT.sol
  lines:
  - 209
  - 212
  has: address recoveredSigner = ECDSA.recover(
  says: mint recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: src-ecrecover
  source: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - what
- id: src-auth
  source: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  file: contracts/AlwaysProofNFT.sol
  lines:
  - 213
  - 215
  has: if (!authorizedSigners[recoveredSigner]) {
  says: the recovered signer must be an authorized signer
  for:
  - evidence-1
  - what
- id: signer-auth
  call: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  fn: authorizedSigners(address)(bool)
  args:
  - '0xfd03edc10636b732b45935b7f19161c67b71a58d'
  is: true
  says: the key recovered in real mints is an authorized signer at the block
  for:
  - what
- id: signer-code
  code: '0xfd03edc10636b732b45935b7f19161c67b71a58d'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: gas-all
  bytecode: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  has: 5260015afa
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0xe8ed1c08a1f8b572fad3172241388694cf31328f6a31de0bcc1d6199cead8e37'
  to: '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  ok: true
  says: the signed mint was sent straight to this contract and succeeded
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0x4c8e493888b012f43e8f4159f5c7f8c159854ecd'
  is: empty
  says: its sender has no code
  for:
  - notes
- id: replay-today
  replay: '0xe8ed1c08a1f8b572fad3172241388694cf31328f6a31de0bcc1d6199cead8e37'
  run: today
  ok: true
  says: the mint replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xe8ed1c08a1f8b572fad3172241388694cf31328f6a31de0bcc1d6199cead8e37'
  run: eip8151
  ok: false
  says: the same mint fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0c76a1e2e672044bd59b7b521ea6063e733614d'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0c76a1e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: AlwaysProofNFT mints on a signature from an owner-authorized key, recovered with OpenZeppelin ECDSA
    (STATICCALL to address 1 with all remaining gas, so no fixed amount). Real mint 0xe8ed1c08 left 2,659 gas and
    runs out of gas in the study''s eip8151 replay with the signer still codeless: PQ-18, LOW, liveness; the fix
    is a fresh gas estimate. The refuter agreed on every part. Kept as a candidate: no eip8151_more_gas replay exists,
    so that more gas fixes it rests on the all-gas call. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers via ECDSA with all gas (bytecode 5260015afa) and checks authorizedSigners (lines 209-215); the study's dossier replay of 0xe8ed1c08 runs out of gas under EIP-8151"
  claims: "32cd7e392ac3df511c8abb9a6954296636df4c2d41394bdae079053491a603cc"
related: []
---

## What happens

AlwaysProof mints an NFT when a key the owner authorized signed the request; ecrecover gets all remaining gas. A real mint sent here on 2026-11-06 succeeds as sent and runs out of gas when replayed under EIP-8151, which makes each recovery dearer.

## Evidence

- [mint](https://etherscan.io/address/0xf0c76a1e2e672044bd59b7b521ea6063e733614d#code) recovers the signer with ECDSA and requires it to be an authorized signer.
- [A real signed mint](https://etherscan.io/tx/0xe8ed1c08a1f8b572fad3172241388694cf31328f6a31de0bcc1d6199cead8e37) sent here succeeds as sent and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

AlwaysProofNFT (not a proxy, not upgradeable) has one signed function, mint (lines 143-259). It checks the nonce and deadline, hashes the request with this address, recovers the signer with OpenZeppelin ECDSA.recover (line 209), whose tryRecover calls ecrecover (ECDSA.sol line 148), and reverts unless authorizedSigners[signer] is true (line 213). The owner adds and removes signers with grantAccess/revokeAccess (lines 293-320). The compiled recovery is a STATICCALL to address 1 given GAS, so no gas amount is fixed in the code. At the block the recovered key 0xfd03edc1 is authorized and has no code; the owner 0x7ee010fd has no code. Transaction 0xe8ed1c08 (block 26,357,149, 2026-11-06) from 0x4c8e4938 (no code) calls this contract directly with gas limit 190,567 and used 187,908, leaving 2,659, less than the 3,100 more a recovery costs under EIP-8151; it minted token 67 to its sender. The study's replay passes under today's rules and runs out of gas under EIP-8151 alone, using the whole limit, with the signer still without code. The replay record has no eip8151_more_gas run, so that more gas fixes it rests on the code forwarding all gas to the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS (bytecode check gas-all).
- Ruled out: a failure caused by code at the signer: the recovered key 0xfd03edc1 has no code at the block, and the eip8151 run leaves it without code; the failure is OutOfGas under EIP-8151 alone.
- Ruled out: a bundled step that checks the same signer: the transaction calls this contract directly (selector 0xa6dd6590, mint) and its receipt logs only this address's Transfer and TokenMinted events.
- Ruled out: a closed path: the recovered key is still an authorized signer at the block, and the contract has no pause.
- Ruled out: the signer key's own migration notice (the owner should replace the authorized signer before it moves to real code): a separate issue, not folded here.
- Ruled out: a second mint, 0xeeb5839a (block 26,413,546), also left less than 3,100 gas (limit 197,036, used 194,326) but has no replay in the record, so it is not cited.
- Ruled out: copies: the dossier lists none; this card is about this address alone.

### Questions

- Replay 0xe8ed1c08a1f8b572fad3172241388694cf31328f6a31de0bcc1d6199cead8e37 with run eip8151_more_gas: the record has none, so that more gas fixes it and how much more this transaction uses are not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
