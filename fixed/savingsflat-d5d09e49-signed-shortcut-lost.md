---
id: savingsflat-d5d09e49-signed-shortcut-lost
format: 2
title: Savings FLAT standard permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; approve and an ERC-1271 permit still work for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  name: SavingsFLAT
  code: verified
  code_url: https://etherscan.io/address/0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Tell share holders to use approve, or the bytes permit with code that answers ERC-1271, once their accounts
  take real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: the vault inherits the standard EIP-2612 permit(v, r, s)
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  source: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the standard permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the standard permit is in the runtime code
  for:
  - what
- id: permit-bytes-ecdsa
  source: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  file: src/SavingsFLAT.sol
  line: 603
  has: if (owner.code.length == 0 && signature.length == 64) {
  says: the bytes permit uses ECDSA alone only for an owner without code
  for:
  - evidence-2
- id: permit-bytes-1271
  source: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  file: src/SavingsFLAT.sol
  line: 607
  has: return SignatureChecker.isValidSignatureNow(owner, digest, signature);
  says: otherwise the bytes permit asks the owner through SignatureChecker, which calls ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-1271
  bytecode: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  has: 0b135d3f
  says: the runtime code holds the shifted ERC-1271 selector used by SignatureChecker
  for:
  - evidence-2
- id: approve
  source: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - justification
  - what
- id: user-shares
  call: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  fn: userShareSupply()(uint256)
  is: '0'
  says: no user holds shares at the block
  for:
  - what
  - whose
- id: reserve-shares
  call: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  fn: reserveShares()(uint256)
  is: '179140860292070997678578347'
  says: every share is a reserve share funded by the operator
  for:
  - whose
- id: active
  call: '0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091'
  fn: depositsPaused()(bool)
  is: 'false'
  says: deposits are open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5d09e49, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SavingsFLAT vault (verified): its share token''s standard permit(v,r,s) accepts only an ECDSA
    signature (ERC20Permit.sol 61-64), beside a direct approve. Its own permit(...,bytes), used by redeemWithPermit,
    asks owners with code through SignatureChecker/ERC-1271 (SavingsFLAT.sol 603; the shifted 0b135d3f is present
    for that path). So a holder whose account takes real code loses only the standard permit: a migration notice
    under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). Active with deposits open. User share supply is
    0 and all shares are reserve shares, so whose is operator. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inherited v,r,s permit is ECDSA-only (ERC20Permit.sol:61-64) and lost for code owners; approve and the bytes permit (SavingsFLAT.sol:308-326, 603-607) remain, as PQ-19 defines"
  claims: "34e8cb8c363112f5c78cba83b422637cc5e7778448961d11935d11a182fb54d0"
related: []
---

## What happens

Savings FLAT vault shares have a standard permit that accepts only the holder's ECDSA signature. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve and a second permit that asks through ERC-1271 still work. Deposits are open; no user holds shares yet.

## Evidence

- The inherited [permit](https://etherscan.io/address/0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091#code) recovers the holder with ECDSA and has no other check.
- The vault's own [permit](https://etherscan.io/address/0xd5d09e49adf6c7a98b7b0e0157f5d537ca6e7091#code) with a bytes signature asks an owner with code through ERC-1271.

## Reviewer notes

### Mechanism

permit(owner,spender,value,deadline,v,r,s), inherited from ERC20Permit (lines 44-67), recovers the signer with ECDSA.recover and reverts unless it equals owner, then approves. Under EIP-8151 an owner with real code recovers nothing, so this path stops for it. SavingsFLAT adds permit(owner,spender,value,deadline,bytes) (lines 308-326): _isValidPermitSignature (lines 598-608) uses ECDSA only for an owner with no code and a 64-byte signature, and otherwise SignatureChecker.isValidSignatureNow, which tries ECDSA and then calls isValidSignature (ERC-1271) on the owner. redeemWithPermit calls this bytes permit and falls back to an existing allowance. ERC20 approve (lines 132-136) lets the holder approve directly. At the block the vault is active with deposits open; userShareSupply is 0 and all shares are reserve shares held by the reserve locker, which cannot transfer them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path on the standard permit: lines 44-67 of ERC20Permit have none; the bytes permit has one (selector 0x9fd5a6cf present, ERC-1271 call compiled as 0x0b135d3f).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replays.
- Ruled out: depositWithPermit and mintWithPermit call FLAT's own permit, which is the FLAT token's code, not this vault's, and fall back to an existing allowance.
- Ruled out: a proxy: the tool read no proxy and upgradeable no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
