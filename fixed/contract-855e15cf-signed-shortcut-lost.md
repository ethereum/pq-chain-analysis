---
id: contract-855e15cf-signed-shortcut-lost
format: 2
title: Signed payouts stop once the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed payout is lost; the owner, who is also the signer, still pays out by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  code: bytecode
  code_url: https://etherscan.io/address/0x855e15cff2a98c3d051f88858e791a4929c17145#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
value:
  usd: 30593
  basis: held
activity:
  txs_90d: 271
impact: liveness
action: Pay out with withdrawOwner from the owner's own account, instead of a signed payout, once it has real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  has: 60015afa
  says: the code staticcalls the ECDSA precompile with all gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  has: '60045416911614'
  says: a value is compared with the address in storage slot 4
  for:
  - evidence-1
  - justification
- id: erc1271
  bytecode: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call
  for:
  - notes
- id: signer
  storage: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  slot: '0x4'
  is: '0x000000000000000000000000c1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  says: the stored signer is 0xc1acf4a7...
  for:
  - justification
  - what
- id: owner
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  fn: owner()(address)
  args: []
  is: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  says: the owner is the same address
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signer-live
  nonce: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  min: 3368
  says: the signer key is live
  for:
  - notes
- id: setter-owner
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  fn: setSmartWalletOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: ''
  says: the owner can set a new signer
  for:
  - what
- id: setter-other
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  fn: setSmartWalletOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can set the signer
  for:
  - what
- id: recent
  tx: '0x28d07338a087df138a3f0011eae9e61bc1287bf0c16d36e61906a7e6474d3770'
  ok: true
  says: a recent transaction by the signer that reached the signed path succeeded
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  data: '0x2389084b000000000000000000000000db5b42ac9cbd21bf9c54e53ff0225889b9608a68000000000000000000000000000000000000000000000000002d79883d20000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041415d303c36c33905c69ee17f29509839e6c6c480e4550e8a94a1ea261c127d2d4f0f4c9532767417953957201adc460004cbb5c9f0ee9818de284a4fa952cc6b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Signature is invalid
  says: the signed payout refuses a signature that does not recover to the stored signer
  for:
  - what
- id: direct-withdraw-owner
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  fn: withdrawOwner(address,uint256)()
  args:
  - '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  - '1'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: ''
  says: the owner (the signer) pays ETH out by a direct call
  for:
  - action
  - justification
  - what
- id: direct-withdraw-other
  call: '0x855e15cff2a98c3d051f88858e791a4929c17145'
  fn: withdrawOwner(address,uint256)()
  args:
  - '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: the direct payout is owner-only
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-855e15cf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the signer is also the owner and keeps the same act by direct call (withdrawOwner, transferERC20Owner),
    so this is PQ-19, not PQ-17; the card should say the owner''s direct payouts still work after migrating (the
    card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified owner-run contract (8,008 bytes): a signed payout (0x2389084b) pays ETH when OpenZeppelin-shaped
    ECDSA recovers the address stored in slot 4, also its owner (0xc1acf4a7, live, no code), no ERC-1271; setSmartWalletOwner
    (owner only) replaces that signer. The refuter objected to the pattern: the owner keeps the same act by a direct
    call (withdrawOwner, owner only, no signature), so by patterns.md''s order this is PQ-19, not PQ-17. The reader
    agreed and moved it to signed-shortcut-lost (PQ-19), INFORMATIONAL, from the old LOW, a candidate on bytecode
    evidence; the title, justification, action and both sentences now say signed payouts stop and the owner still
    pays out directly, with the refuter''s three checks. whose the 16.95 ETH is stays open. In use (271 calls in
    90 days).'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer = owner (slot 4, owner()); bad-sig reverts; tx 0x28d07338 from the signer batch-called 0x2389084b twice, balance fell 0.013 ETH; withdrawOwner is the owner's direct path"
  claims: "56f352c375ccbd677c0d9b1e88cd0e21926e57d61f9fbdf979976bbb279e3b82"
related: []
---

## What happens

This contract pays ETH out on a signature that ECDSA recovers to its stored signer, also its owner. It was in use at the block. If the owner's account takes real code, signed payouts fail; an EIP-7702 delegation still works, and the owner can still pay out directly.

## Evidence

- The [bytecode](https://etherscan.io/address/0x855e15cff2a98c3d051f88858e791a4929c17145#code) calls the ECDSA precompile and compares the result with a stored address.
- A recent [transaction](https://etherscan.io/tx/0x28d07338a087df138a3f0011eae9e61bc1287bf0c16d36e61906a7e6474d3770) by the signer used the signed path.

## Reviewer notes

### Mechanism

Unverified code (8,008 bytes). A routine of the OpenZeppelin ECDSA shape (s-value bound 0x7fff...20a0, 'ECDSA: invalid signature' reverts) staticcalls precompile 0x01 with all gas. The recovered address is compared with storage slot 4 (PUSH1 04 SLOAD AND SWAP2 AND EQ, three sites). Slot 4 holds 0xc1acf4a7..., returned by selector 0x4ed18b53, the same address as owner() (slot 0). Selector 0xa9c09acc (setSmartWalletOwner(address)) writes slot 4; it is onlyOwner (reverts 'Ownable: caller is not the owner' for others, succeeds from the owner). A signed payout (0x2389084b: recipient, amount, signature) pays ETH when the signature recovers to slot 4, and refuses others ('Signature is invalid'); the owner pays out the same way by withdrawOwner(address,uint256) with no signature, onlyOwner. Signed checks are also called by other contracts (traced calls are STATICCALL; the 30 recoveries in the two-week window all recovered the transaction sender 0xc1acf4a7..., an EOA with nonce 3,368 and no code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e does not occur in the code.
- Ruled out: a replay under EIP-8151 alone (0xef5236...71ff9) succeeds, so nothing breaks with nobody migrating.
- Ruled out: proxy or unused implementation: the address has its own code, no proxy slots, and 271 calls in 90 days.
- Ruled out: owner-only exits (withdrawOwner, transferERC20Owner) move funds without a signature, so funds are not locked; whose the 16.95 ETH is was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
