---
id: contract-02b3a7a8-7702-own-key-only
format: 2
title: Account's batch logic accepts only its own key; real code would lock it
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
  address: '0x02b3a7a8f6eb526819e192de877a3d106b7a6755'
  code: verified
  code_url: https://etherscan.io/address/0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f#code
  copies: 87
  family: '0xbd4ebedf300e5ca968e63901183fbfc8befc517f20534c2348dd47c4db7ad7b1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes this logic as real code.
evidence_level: source
checks:
- id: deleg
  code: '0x02b3a7a8f6eb526819e192de877a3d106b7a6755'
  is: delegation
  target: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  says: the account holds an EIP-7702 delegation to GiddyEoaDelegator
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02b3a7a8f6eb526819e192de877a3d106b7a6755'
  is: '3551669178087'
  says: the account holds 3,551,669,178,087 wei, about 0.0000036 ETH
  for:
  - evidence-2
  - what
- id: self
  source: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  file: project/contracts/GiddyEoaDelegator.sol
  line: 81
  has: address signer = address(this);
  says: the expected signer is the address the code runs at, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  file: project/contracts/GiddyEoaDelegator.sol
  line: 85
  has: address recoveredSigner = digest.recover(signature);
  says: the batch signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: mismatch
  source: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  file: project/contracts/GiddyEoaDelegator.sol
  lines:
  - 87
  - 89
  has: revert InvalidSignature();
  says: the batch reverts unless the recovered address is the account
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  file: project/contracts/GiddyEoaDelegator.sol
  line: 112
  has: '(bool success, bytes memory result) = txn.to.call{value: txn.value}('
  says: executeBatch is where the account's calls and value transfers are made
  for:
  - action
  - what
- id: recv
  source: '0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f'
  file: project/contracts/GiddyEoaDelegator.sol
  lines:
  - 196
  - 201
  has: fallback() external payable {}
  says: receive and fallback only accept ETH and do nothing else
  for:
  - what
- id: tx
  tx: '0x26ab83fd599bb6ab01cb943b557bc01aac47c66581ec92da751433794a8a0afd'
  to: '0x02b3a7a8f6eb526819e192de877a3d106b7a6755'
  ok: true
  says: a relayed executeBatch to the account, with its delegation authorisation, succeeded
  for:
  - evidence-3
- id: tnonce
  call: '0xe944116bf2915fc11fcade53e210ce8af3fd75a2'
  fn: nonces(address)(uint256)
  args:
  - '0x02b3a7a8f6eb526819e192de877a3d106b7a6755'
  is: '1'
  says: the account has used one signed batch nonce in the NonceTracker
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02b3a7a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA delegated by EIP-7702 to GiddyEoaDelegator; executeBatch runs a batch only when the signature
    recovers to the account itself (address(this)), with no ERC-1271 path and no direct path. As a delegation it
    keeps working under EIP-8151; only if the account took this logic as real code would its own signatures stop
    counting and its dust ETH stay. A migration notice: INFORMATIONAL PQ-20 (was LOW), impact funds-locked on the
    account''s own 0.0000036 ETH. Fix: keep the delegation or move funds first. The 88 accounts delegating to the
    same code are not covered by this card. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatch (GiddyEoaDelegator.sol:81-89) accepts only a signature recovering to address(this); node shows the 7702 delegation, balance, nonce 1 and the successful tx"
  claims: "d0b9441a37ab4561c57f986384512f272be66bbb4fe9ed7acdfe68dde3e2b2a2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatch reverts unless the recovered signer is address(this) (GiddyEoaDelegator.sol:81-89); the only other entries are views and empty receive/fallback; live delegation holding ETH"
  claims: "c7ea214e8ea4d2753648dddffc3f07e87d2ebad0d0ce7a3c5c668a82537aa039"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "2fbff5bc72b6dbd81c615169dfd3c2cefa96c68c14aad71c7132f59dc81beea0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 60 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "5173480bfeb0ddfa7ca7fe024cd50d45caa42271fcf671b1675c4f9fc4ed4616"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 87, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "2198fc491ab43244cc4399fb912456e9dc14a5372abc6705ab85cbb0f8e437ac"
related: []
---

## What happens

This account runs batch logic through an EIP-7702 delegation; a batch runs only when its signature recovers to the account's own address. As a delegation it keeps working. If the account takes this logic as real code, its signatures stop counting and the ETH it holds stays there.

## Evidence

- [executeBatch](https://etherscan.io/address/0x9a4cfb6bbb22112c36f9e585b47ccc27b7270f0f#code) recovers the signature and reverts unless it is the account's own address.
- [This account](https://etherscan.io/address/0x02b3a7a8f6eb526819e192de877a3d106b7a6755) holds a delegation to that code and about 0.0000036 ETH.
- [A batch it signed](https://etherscan.io/tx/0x26ab83fd599bb6ab01cb943b557bc01aac47c66581ec92da751433794a8a0afd) was relayed through executeBatch and succeeded.

## Reviewer notes

### Mechanism

The address is an externally owned account whose code is an EIP-7702 delegation to GiddyEoaDelegator. executeBatch (lines 71-101) checks the deadline, hashes the batch as EIP-712 with the account itself as verifying contract, recovers the signature with OpenZeppelin ECDSA and reverts with InvalidSignature unless the recovered address equals address(this), the account. It then consumes the account's nonce in the NonceTracker and makes each call of the batch with its value (lines 106-120). Under EIP-8151 a delegation still recovers, so nothing changes while the account keeps it. If the account held this logic as real code, the recovery of its own key would return nothing, every batch would revert, and the account could not send transactions itself, so what it holds would stay there. receive and fallback only take ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 88 addresses run this code.
- Ruled out: an ERC-1271 path or a stored key: the only recovery is compared with address(this) (lines 80-89); the contract keeps no storage.
- Ruled out: a direct path without a signature: executeBatch is the only function that makes calls or moves value; receive and fallback are empty (lines 196-201).
- Ruled out: a failure with nobody migrating: the ECDSA library forwards all gas to the recovery and the dossier lists no replays for this code.
- Ruled out: other accounts that delegate to the same code (86 at the block) are their own rows; this card covers this account only.
- Copies (#3670): 87 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 88 -> 60, in use (#3670).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 60 -> 87, every account on the delegate at the block (#4188).
