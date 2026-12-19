---
id: contract-2acb0f14-fixed-gas-recovery
format: 2
title: Wallet's fixed 3,072-gas signature check locks its TEL under EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and the wallet has no upgrade path, so only a new wallet fixes
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x2acb0f14a36013ef381e3ba921c297fbc01d96a8#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the TEL balance to a new wallet before EIP-8151 activates; this code has no upgrade path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: selfonly
  bytecode: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
  - what
- id: nodelegate
  code: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: k1
  storage: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  slot: '0x000000000000000000000000ca1f1e4c8afaba2e7805725a89c9235f234e90c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xca1f1e4c… is a stored key of level 3
  for:
  - action
  - evidence-3
  - what
  - whose
- id: k2
  storage: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  slot: '0x000000000000000000000000130109c4c31714aafad6cd96a21847c588981bb7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x130109c4… is a stored key of level 3
  for:
  - action
  - evidence-3
  - what
  - whose
- id: k3
  storage: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  slot: '0x0000000000000000000000005f94e6db158282d958866b1ff4325c82642b899b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x5f94e6db… is a stored key of level 1
  for:
  - notes
- id: c1
  code: '0xca1f1e4c8afaba2e7805725a89c9235f234e90c7'
  is: empty
  says: key 0xca1f1e4c… has no code
  for:
  - action
- id: c2
  code: '0x130109c4c31714aafad6cd96a21847c588981bb7'
  is: empty
  says: key 0x130109c4… has no code
  for:
  - action
- id: sig
  tx: '0xbd2aa104b9244784f7c91146c8d970068c13c3d264ba3e0fa2a37123515076db'
  to: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  ok: true
  says: a signed call to this wallet succeeded in January 2024
  for:
  - evidence-3
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x15bf544d059fd55da97285a7a29fb52d1e8ef164638e95226b9d94af6bcc2d55000000000000000000000000000000000000000000000000000000000000001cf6a530dcb3fc544f2a626b13b407a3cf307fc52a818e911da179559c5433789c674031a4e72d851411210127fb429eb0352f8aa0c3a7ad96f8748daf1bba732f'
  is: '0x000000000000000000000000ca1f1e4c8afaba2e7805725a89c9235f234e90c7'
  says: the call's first signature recovers 0xca1f1e4c…
  for:
  - evidence-3
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x15bf544d059fd55da97285a7a29fb52d1e8ef164638e95226b9d94af6bcc2d55000000000000000000000000000000000000000000000000000000000000001cd86432dab48853883a19bffbe60e805fc7b5a59a76b7195071c334561195d1e008f326b0bc4d191428592882bbad73c6f991657328e33c718f8f5b0884ee2118'
  is: '0x000000000000000000000000130109c4c31714aafad6cd96a21847c588981bb7'
  says: the call's second signature recovers 0x130109c4…
  for:
  - evidence-3
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  is: '102300000'
  says: the wallet holds 1,023,000 TEL (2 decimals)
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: the copy's transfer replays ok today and fails under EIP-8151
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tok-85e07636
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  is: '102300000'
  says: the wallet holds 1,023,000.00 of the earlier TEL token
  for:
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2acb0f14a36013ef381e3ba921c297fbc01d96a8'
  is: '1000000000000000000'
  says: the wallet holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas STATICCALL to 0x01 then INVALID (0xc5-0xcf) on both signed paths; keys at level 3, no update path, copy's replay fails under EIP-8151; path live (nonce slot 0 far from cap)"
  claims: "b637b0bd7d7ca3120c27e8a98415d4f34a701fc022d92c36ee5031d839bae9a9"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both value paths recover two stored keys with no code, and no owner, pause or upgrade exists."
  claims: "8d9e024855c88246bf7b5613893fd7c951b95093ef371f6b8aa8144b8d417e5e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode check gas shows STATICCALL(0x0c00, 0x01) then INVALID; dispatch shows no owner or sweep exit; keys k1/k2 at 3 with no code, so the path is live; TEL balances read"
  claims: "1a7d6ae4599fe3512d38c9420d1ba1764308686493814cdc647c00e8d3d3418b"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; both stored keys live and TEL reads 1,023,000 at 2 decimals."
  claims: "40342a28785c8f67c4a418c0a3d4673cac014003cdb1a9961768be8df0eb7a82"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and it gives the recovery precompile exactly 3,072 gas for each signature. Under EIP-8151 a recovery costs more than that, so every signed call fails and its 1,023,000 TEL can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2acb0f14a36013ef381e3ba921c297fbc01d96a8#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by another wallet running this code succeeds today and fails when replayed under EIP-8151.
- [A signed call](https://etherscan.io/tx/0xbd2aa104b9244784f7c91146c8d970068c13c3d264ba3e0fa2a37123515076db) to this wallet in January 2024 recovers its two stored keys, which still hold their role at the block.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, the same code as the filed card's wallet. The subroutine at 0xa2 runs STATICCALL(gas 0x0c00, 0x01) and hits INVALID if it fails. 0x9d55b53f (call with ETH and data) and 0xf063042d (send tokens) recover two signatures over 0x1900, the wallet address and the call: the first signer's slot must be non-zero, the second's must be 3. Then a CALL forwarding all gas runs the payment. The nonce word must carry the prefix stored in slot 0, a lane nonce above the stored one and an expiry the signers choose, so the path is live while the keys can sign. At the block slots of 0xca1f1e4c and 0x130109c4 hold 3 and slot of 0x5f94e6db holds 1 (added by the January 2024 signed call); all three accounts have no code. The key-changing functions 0x7065cb48, 0x173825d9 and 0x7fb372b0 require msg.sender to be the wallet, so they run only through the same signed path. The wallet holds no ETH, 1,023,000 TEL of the current TEL token, 1,023,000 of the earlier TEL token and one airdrop voucher token; TEL is not in the priced list, so the value read is $0.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet itself as caller, and the code is not a proxy (1,041 bytes of its own).
- Ruled out: a direct path: no function moves ETH or tokens without the two recoveries; the fallback stops.
- Ruled out: a migration notice: the failure needs nobody to migrate; the copy's replay fails under EIP-8151 with no signer code.
- Ruled out: a closed path: two keys of level 3 are stored and have no code, and the nonce and expiry are chosen by the signers.
- Ruled out: ETH held: the wallet holds 0 ETH at the block; what is locked is its tokens.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; no claim changed; checked again and confirmed by another model family (DeepSeek).
