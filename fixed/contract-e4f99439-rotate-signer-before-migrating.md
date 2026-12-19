---
id: contract-e4f99439-rotate-signer-before-migrating
format: 2
title: Bid escrow stops refunding and settling if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the sole signer's account takes real code; the owner can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  label: 'deployed by Blockparty: Deployer 1'
  code: bytecode
  code_url: https://etherscan.io/address/0xe4f9943910710ea06b674630eaa3eb57ff4f80f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
value:
  usd: 5623
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner, then revoke the old one, before the signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  has: 600060018285888860405160008152602001604052604051611763949392919061213b565b6020604051602081039080840390855afa15
  says: the signature routine calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas
  for:
  - what
- id: site0
  bytecode: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  has: 5b610d506000863487878761170c56
  says: reserving a bid calls the signature routine with type 0 and the value sent
  for:
  - what
- id: site3
  bytecode: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  has: 5b6104c26003863487878761170c56
  says: raising a bid calls the signature routine with type 3 and the value sent
  for:
  - what
- id: site2
  bytecode: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  has: 5b6107e3600286600087878761170c56
  says: refunding a bid calls the signature routine with type 2
  for:
  - what
- id: site1
  bytecode: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  has: 5b6112c8600186600087878761170c56
  says: settling a bid calls the signature routine with type 1
  for:
  - what
- id: badsig
  call: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  data: '0x912f6e3600000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000f423f2c18ccc6df7caaeba6693b3701e81aaec0c876b0e6d3ee917f1c43898cd2def429016153a955b9c7a88f8051f9f401f1e8806def9fdc17e6a549b0b6347d9f34000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xc8301d3780efff7ee9fc579ab3b78aa5d6885a0a'
  reverts_with: bad-signature
  says: a reservation whose signature does not recover to a stored signer reverts with bad-signature
  for:
  - what
- id: setlen
  storage: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  slot: 1
  is: 1
  says: the signer set holds one key
  for:
  - evidence-1
  - justification
  - what
- id: setmember
  storage: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6'
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the one signer in the set is 0xf3f7...abe6
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-1
  - what
- id: ownereoa
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - action
- id: ownerlive
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  min: 1145
  says: the owner account has sent 1,145 transactions
  for:
  - action
  - what
- id: tx
  tx: '0x3accfba0efc423b996ff3bc00bbcc96fe7abbb17069b31f0c8d8f36ba8b324db'
  to: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  ok: true
  says: a signed bid reservation (0x912f6e36, bid 23) to this contract succeeded
  for:
  - evidence-1
- id: rec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6cabdcea7fb4a4c99b2ad34705944c0d109a88f970abc2d97e656ebf70ec2ec1000000000000000000000000000000000000000000000000000000000000001b2c18ccc6df7caaeba6693b3701e81aaec0c876b0e6d3ee917f1c43898cd2def429016153a955b9c7a88f8051f9f401f1e8806def9fdc17e6a549b0b6347d9f34'
  is: '0x000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: that transaction's signature over keccak(encodePacked(0, 23, its value, its sender)) recovers to the owner
  for:
  - evidence-1
- id: addowner
  call: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 0x
  says: the owner can call addSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addother
  call: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc8301d3780efff7ee9fc579ab3b78aa5d6885a0a'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else calling addSigner is refused
  for:
  - evidence-2
  - justification
- id: revokeowner
  call: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  data: '0xc34b44a0000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6'
  from: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 0x
  says: the owner can revoke the current signer
  for:
  - action
  - evidence-2
- id: selrevoke
  selector: '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  fn: revokeSigner(address)
  says: the code has revokeSigner
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe4f9943910710ea06b674630eaa3eb57ff4f80f7'
  is: 3115747986838398048
  says: the contract holds 3.1157 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4f99439, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card should state the dormancy: no signed bid since block 12,276,789 (April 2021)
    in the study''s recovery index and no call in 90 days, while the owner/signer key is live and could restart
    it (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The ETH bid contract needs
    an ECDSA signature from a stored signer, today only the owner''s key, to reserve, raise, refund and settle bids,
    with no ERC-1271 path; the owner can add or revoke signers directly. Correction by the reader, on the refuter''s
    objection: What happens now says the contract is idle (no call in 90 days) and that the owner, still live, can
    add a new signer. Whose the 3.12 ETH is stays open; not PQ-15, since the owner can already revoke the signer
    without migrating.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show all four bid paths call the ecrecover routine against a one-member signer set (the owner, a live EOA); addSigner/revokeSigner are owner-only by msg.sender."
  claims: "50c01b27c8d8e36fea1aeebc6a4e0b22a55b97d346dd2f7dbf28e23e5e51bf7f"
related: []
---

## What happens

This idle contract holds ETH bids; reserving, raising, refunding and settling one need an ECDSA signature from a stored signer, the owner's key alone. If that account takes real code, bids cannot be refunded or settled until the owner, still live, adds a new signer. A delegation keeps working.

## Evidence

- A [signed bid reservation](https://etherscan.io/tx/0x3accfba0efc423b996ff3bc00bbcc96fe7abbb17069b31f0c8d8f36ba8b324db) carries a signature that recovers to the owner, the only signer in the stored set.
- The [contract's code](https://etherscan.io/address/0xe4f9943910710ea06b674630eaa3eb57ff4f80f7#code) lets only the owner add or revoke a signer.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Four payable functions call one routine (0x170c) with a type: 0x912f6e36 reserves a bid (type 0, stores status 1 and msg.value), 0x4835df99 raises a reserved bid (type 3), 0x51ae257c refunds a reserved bid to the caller (type 2, status 2), 0xf1706a92 settles it, paying the amount minus a 15% fee to the caller (type 1, status 3). The routine hashes encodePacked(type, id, amount, caller), calls the ecrecover precompile with all remaining gas, and checks the result against an EnumerableSet of signers at slot 1; a miss reverts 'bad-signature'. The set holds one member, the owner 0xf3f7...abe6, an EOA with nonce 1,145 at the block. addSigner and revokeSigner are onlyOwner and check msg.sender, not a signature, so the owner can still rotate after its own account takes code. The 2021 reservation's hash recomputed this way recovers to the owner through the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later (a voucher held by a bidder): the owner can already revoke the signer at any time without migrating, so migrating adds nothing for a holder of an unused refund or settlement signature.
- Ruled out: a direct exit for bidders: refund and settlement both go through the signature routine; claimFee is owner-only and pays the fee counter.
- Ruled out: a proxy or other copies: the tool read no proxy, and the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
