---
id: usepools-main-v1-49500126-rotate-signer-before-migrating
format: 2
title: UsePools oracle keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an approved oracle account takes real code; the owner can approve a new oracle key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  name: UsePools_main_V1
  code: verified
  code_url: https://etherscan.io/address/0x4950012616b2a252b5abe4991bb113da82325e2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf47497acaf3c36db7fa2ae5c48a885413fed9d76'
value:
  usd: 106
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Approve a new oracle key with setOracles before moving an approved oracle's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  file: contracts/Signature.sol
  line: 36
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: oraclecheck
  source: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  file: contracts/Validation.sol
  lines:
  - 330
  - 332
  has: if (!oracles[signer]) revert INVALID_SIGNATURE();
  says: the recovered signer must be an approved oracle
  for:
  - evidence-1
  - justification
  - what
- id: leave
  source: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  file: contracts/UsePools_main.sol
  lines:
  - 160
  - 174
  has: _verifyOracleSignature(messageHash, oracleSignature);
  says: leavePool checks an oracle signature before refunding the contribution
  for:
  - what
- id: leavecall
  source: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  file: contracts/UsePools_main.sol
  lines:
  - 165
  - 174
  has: payable(msg.sender).call{
  says: leavePool sends the contribution back to the caller
  for:
  - what
- id: setter
  source: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  file: contracts/UsePools_main.sol
  lines:
  - 562
  - 566
  has: function setOracles(address oracle, bool isApproved) public onlyOwner {
  says: the owner approves or removes oracles
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  fn: owner()(address)
  is: '0xf47497acaf3c36db7fa2ae5c48a885413fed9d76'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xf47497acaf3c36db7fa2ae5c48a885413fed9d76'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: oracle1
  call: '0x4950012616b2a252b5abe4991bb113da82325e2c'
  fn: oracles(address)(bool)
  args:
  - '0x6267525e5ff7a05c4168877839dc2e85027f096f'
  is: 'true'
  says: the oracle seen in real recoveries is approved
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49500126-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: leavePool, updatePrice, updateCreatorFee, updatePoolTarget, resetPool and buyBlur hash their
    arguments and call _verifyOracleSignature (Validation.sol 324-337), which recovers the signer with ecrecover
    (Signature.sol 36) and reverts unless oracles[signer] is true, then marks the hash used. leavePool (UsePools_main.sol
    147-183) refunds the caller''s contribution only after this check. setOracles (UsePools_main.sol 562-568) is
    onlyOwner and sets oracles[oracle]. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the
    author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block: plain ecrecover compared with the oracles mapping, leavePool refunding only after that check, and an onlyOwner setOracles whose owner is a live EOA. PQ-17 INFORMATIONAL migration-notice with impact funds-locked fits, because leavePool is the refund path and it needs an oracle signature."
  claims: "a4f16a19daa4c6a5eb20ef490d664fdef9ef3663d4dc2fb5c5ec8bb607f9e0d3"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: participants lose and send leavePool themselves (contracts/UsePools_main.sol:147-163); the owner, a live account, replaces the oracle key with setOracles (contracts/UsePools_main.sol:562-568, onlyOwner), so a migrating oracle is swapped for a key without code."
related: []
---

## What happens

This pool contract lets a participant leave a pool and get back their contribution only with a signature from an approved oracle. The signature is recovered with ECDSA, so an oracle whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyOracleSignature](https://etherscan.io/address/0x4950012616b2a252b5abe4991bb113da82325e2c#code) recovers the signer with ecrecover and reverts unless it is an approved oracle.
- [setOracles](https://etherscan.io/address/0x4950012616b2a252b5abe4991bb113da82325e2c#code) lets the owner approve or remove an oracle address.

## Reviewer notes

### Mechanism

leavePool, updatePrice, updateCreatorFee, updatePoolTarget, resetPool and buyBlur hash their arguments and call _verifyOracleSignature (Validation.sol 324-337), which recovers the signer with ecrecover (Signature.sol 36) and reverts unless oracles[signer] is true, then marks the hash used. leavePool (UsePools_main.sol 147-183) refunds the caller's contribution only after this check. setOracles (UsePools_main.sol 562-568) is onlyOwner and sets oracles[oracle]. At the block the owner is an account with no code, and the two oracles seen in real recoveries are 0x6267525e5ff7a05c4168877839dc2e85027f096f (approved) and 0x3f535800749772c48a34c5f9c9b0ab0df272916a (not approved); the owner is approved too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: _verifyOracleSignature has none (Validation.sol 324-337).
- Ruled out: a zero recovery counting as an oracle: oracles(0x0) is false.
- Ruled out: the escrow contracts this one deploys also ask getOracle in their own isValidSignature; they are other addresses.

### Questions

- Does anything other than the 90-day trace window show recent use? The dossier shows recoveries up to block 23,233,153 and no calls in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
