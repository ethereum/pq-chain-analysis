---
id: bdefistaking-04197952-signed-shortcut-lost
format: 2
title: Staking vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve from the account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04197952843819def19f93349cf035826668e62a'
  name: BDeFiStaking
  code: verified
  code_url: https://etherscan.io/address/0x175935aeb9f7897447326caed9c4ac4b9b66ce05#code
  proxy_of: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  copies: 25
  family: 74497f77a2019083be9b5f06f38f049a
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: src/blueprints/BDeFiStaking.sol
  line: 17
  has: contract BDeFiStaking is
  says: the verified contract is named BDeFiStaking
  for:
  - name
- id: clone
  bytecode: '0x04197952843819def19f93349cf035826668e62a'
  has: 363d3d373d3d3d363d73175935aeb9f7897447326caed9c4ac4b9b66ce055af4
  says: the address is a minimal clone delegating to the BDeFiStaking implementation
  for:
  - notes
- id: initialized
  call: '0x04197952843819def19f93349cf035826668e62a'
  fn: name()(string)
  is: AwesomeTits Staking
  says: the clone is initialized as a staking vault share token
  for:
  - what
- id: permit-recover
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: permit sets the allowance only when the recovered signer is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 60
  has: if (block.timestamp > deadline) {
  says: permit's only guards are the deadline and the owner's nonce
  for:
  - what
- id: approve
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem-owner
  source: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC4626Upgradeable.sol
  lines:
  - 308
  - 310
  has: _spendAllowance(owner, caller, shares);
  says: shares are redeemed by their owner or a spender it approved
  for:
  - whose
- id: supply
  call: '0x04197952843819def19f93349cf035826668e62a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
  - whose
- id: assets
  call: '0x04197952843819def19f93349cf035826668e62a'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault holds none of its asset at the block
  for:
  - notes
- id: no-1271
  selector: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: no-upgrade
  selector: '0x175935aeb9f7897447326caed9c4ac4b9b66ce05'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04197952, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BDeFiStaking clone (AwesomeTits Staking): permit ECDSA-only and live; approve needs no signature;
    holds nothing. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BDeFiStaking clone: ERC-2612 permit ECDSA-only, no pause, live; approve needs no signature. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "3508c98920d0dee7ecd9849604590c15325fad627f88c4492f5803ed7844f7d9"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (permit-recover, permit-match) beside approve (approve); no isValidSignature selector (no-1271) and no upgrade path (no-upgrade); the vault is empty at the block (supply, assets)"
  claims: "3508c98920d0dee7ecd9849604590c15325fad627f88c4492f5803ed7844f7d9"
related: []
---

## What happens

This staking vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit is live, with no pause; no shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x175935aeb9f7897447326caed9c4ac4b9b66ce05#code) recovers the signer with ECDSA and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0x175935aeb9f7897447326caed9c4ac4b9b66ce05#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x175935ae… (BDeFiStaking), initialized as the vault 'AwesomeTits Staking' for the asset 0x2272bd40…. permit (ERC20PermitUpgradeable, lines 47-70) checks only the deadline and the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal the owner argument, then sets the allowance. approve (ERC20Upgradeable, lines 143-147) sets the caller's allowance directly. Under EIP-8151 a holder whose account has real code no longer recovers, so only permit fails for it; approve, deposit and redeem by the holder itself are unaffected. The key is each holder's own, so there is no stored key to replace. At the block totalSupply is 0, the vault holds no asset and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (lines 64-67) and the implementation has no isValidSignature selector.
- Ruled out: a pause or switch on permit: its body checks only the deadline and nonce (lines 56-69).
- Ruled out: an upgrade path: the clone delegates to a fixed implementation address in its code, which has no upgradeToAndCall.
- Ruled out: a rated issue: nothing here checks a signature someone else holds, and ECDSA.recover forwards all gas to the precompile.
- Ruled out: the 24 other addresses running this code: each is its own row with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
