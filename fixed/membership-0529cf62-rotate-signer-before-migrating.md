---
id: membership-0529cf62-rotate-signer-before-migrating
format: 2
title: Membership admin key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Activations stop if the admin account takes real code; the owner can name a new admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  name: membership
  code: verified
  code_url: https://etherscan.io/address/0x0529cf621a7618f1c3d71d50e40c32da0c73780c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf488926617ced59df21fe6ceca431e879a96ecd0'
value:
  usd: 15
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner name a new admin with changeadmin before the admin account moves to real code.
evidence_level: source
checks:
- id: verify-src
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 350
  has: return recoverSigner(ethSignedMessageHash, signature) == admin;
  says: verify accepts a signature only if the recovered address is the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 360
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: activate-verify
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 243
  has: require(verify(paymentaddress,msg.sender,0,pakageamt,_time,signature),"enter valid user") ;
  says: activatepakages requires the admin's signature
  for:
  - evidence-1
  - justification
  - what
- id: claim-status
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 274
  has: require(status,"not able to call right now");
  says: claimincome first requires the status flag
  for:
  - evidence-2
  - what
- id: claim-verify
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 276
  has: require(verify(paymentaddress,msg.sender,_countid,sendamount,_time,signature),"enter valid user") ;
  says: claimincome requires the admin's signature
  for:
  - what
- id: changestattus-src
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  lines:
  - 268
  - 271
  has: function changestattus(bool _status) public onlyOwner returns (bool){
  says: the owner sets the status flag
  for:
  - evidence-2
- id: changeadmin-src
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  lines:
  - 222
  - 225
  has: admin = _admin;
  says: changeadmin, owner only, replaces the stored admin
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 172
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions require the caller to be the owner
  for:
  - action
  - justification
  - what
- id: status-off
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: status()(bool)
  is: false
  says: income claims are switched off at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: admin()(address)
  is: '0xa8d9907d4161559e8ec8d9190c9ec50fa35897c4'
  says: the stored admin at the block
  for:
  - what
- id: owner
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: owner()(address)
  is: '0xf488926617ced59df21fe6ceca431e879a96ecd0'
  says: the owner at the block
  for:
  - action
- id: admin-eoa
  code: '0xa8d9907d4161559e8ec8d9190c9ec50fa35897c4'
  is: empty
  says: the admin account has no code at the block
  for:
  - what
- id: owner-eoa
  code: '0xf488926617ced59df21fe6ceca431e879a96ecd0'
  is: empty
  says: the owner account has no code at the block, so it can still send changeadmin
  for:
  - action
- id: verify-ok
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: verify(address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x640e72d4b7a75580fbc6f0f6d346e0ce2cc38a29'
  - 0
  - 155
  - 1738576065
  - '0xbf56f2313ebb0e1d10a66197cf6c5b57defda98030fe7ae330f1713927087e8b0c9459da81d4466ba98c70fb7afcab6064ba91c769fe3e788afe1b7bd645da271c'
  is: true
  says: the admin's ECDSA signature from the real activation passes the contract's check at the block
  for:
  - evidence-1
  - evidence-3
- id: verify-other
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: verify(address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x640e72d4b7a75580fbc6f0f6d346e0ce2cc38a29'
  - 0
  - 155
  - 1738576065
  - '0xbf56f2313ebb0e1d10a66197cf6c5b57defda98030fe7ae330f1713927087e8b0c9459da81d4466ba98c70fb7afcab6064ba91c769fe3e788afe1b7bd645da271c'
  override:
    '0x0529cf621a7618f1c3d71d50e40c32da0c73780c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f488926617ced59df21fe6ceca431e879a96ecd0'
  is: false
  says: 'with another address in the admin slot the same signature fails: the recovered signer is compared with
    the stored admin'
  for:
  - evidence-1
- id: changeadmin-owner
  call: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  fn: changeadmin(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xf488926617ced59df21fe6ceca431e879a96ecd0'
  is: true
  says: the owner can call changeadmin at the block
  for:
  - action
  - justification
  - what
- id: tx-activate
  tx: '0xd31c18db7a08f4943aaa84d517b7617a1aaabd0ddc99280ef74812ed7480681f'
  to: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  ok: true
  says: a real package activation carrying the admin's signature succeeded
  for:
  - evidence-3
- id: cname
  source: '0x0529cf621a7618f1c3d71d50e40c32da0c73780c'
  file: .sol
  line: 193
  has: contract membership is Ownable
  says: the verified source names the contract membership
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0529cf62-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: membership (verified on Blockscout after the dossier was built) activates packages and pays income
    claims only with an ECDSA signature from its stored admin key; no ERC-1271 path. The owner, a live account,
    replaces the admin with changeadmin. Activations are live; income claims are off at the block (status false)
    and the owner can turn them on with changestattus. Funds are not locked: distribution (called directly by disbsend)
    and the stored caller''s xd5fa2b00 move them out without a signature. Re-rated LOW to INFORMATIONAL (PQ-17).
    Candidate: who holds the admin key and whose the 14.9 USDT is stay open. A first draft from bytecode drew a
    refuter''s objection; the reader sent it back as redo with the verified source, and a fresh refuter agreed with
    the new draft. Reader''s later correction: contract.name set to membership with a source check of its contract
    line, which verify.py asked for.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares the ecrecover result with the stored admin (.sol:350,360), activatepakages has no pause flag, claimincome needs status (false), owner-only changeadmin succeeds; name at line 193"
  claims: "c3800638d74f6e5c727206196b46efbcb82dfe4210b883faf93ef5a951d4d1c8"
related: []
---

## What happens

This membership contract activates packages only with an ECDSA signature of its stored admin key; income claims need one too and are paused at the block. If the admin account takes real code, activations stop; an EIP-7702 delegation keeps working. The owner can name a new admin.

## Evidence

- [verify](https://eth.blockscout.com/address/0x0529cf621a7618f1c3d71d50e40c32da0c73780c?tab=contract) recovers the signer with ECDSA and accepts only the stored admin; activatepakages requires it.
- [claimincome](https://eth.blockscout.com/address/0x0529cf621a7618f1c3d71d50e40c32da0c73780c?tab=contract) first requires a status flag that is off at the block; the owner can turn it on.
- [Transaction](https://etherscan.io/tx/0xd31c18db7a08f4943aaa84d517b7617a1aaabd0ddc99280ef74812ed7480681f) activating a package with an admin signature succeeded.

## Reviewer notes

### Mechanism

activatepakages (lines 241-266) requires verify(paymentaddress, msg.sender, 0, amount, time, signature) and an unused signature, then takes the payment (ETH or transferFrom of a token). claimincome (lines 273-291) first requires the status flag (false at the block), then that the caller owns the package entry and verify(paymentaddress, msg.sender, id, amount, time, signature), then pays out. verify (lines 346-351) hashes the five values with the eth-signed prefix, recovers with ecrecover (line 360) and compares with the stored admin (0xa8d9...97c4, no code at the block). changeadmin (lines 222-225) is onlyOwner and replaces admin; the owner (0xf488...ecd0) has no code at the block and the call succeeds from it. changestattus (lines 268-271) is onlyOwner and turns claims on. Only two packages were ever activated (count is 2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch for the admin: verify (lines 346-351) only compares the ecrecover result with admin.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas, so the higher recovery price breaks nothing by itself.
- Ruled out: Funds locked by the change: distribution (lines 292-293) lets disbsend (the same address as the admin at the block) send ETH or tokens out by a direct call without a signature, and xd5fa2b00 (lines 319-323) lets the stored caller move tokens out.
- Ruled out: An unused implementation: the address is not a proxy, and a real activation succeeded on it.
- Ruled out: The old note named the owner as the signer: verify compares with admin, which the owner replaces.

### Questions

- Whose are the 14.9 USDT the contract holds at the block (users' package payments or the operator's funds for income claims), and does it hold other tokens? Only USDT was read.
- Who holds the admin key 0xa8d9907d4161559e8ec8d9190c9ec50fa35897c4, and which team runs this contract? Nothing in the source or on chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
