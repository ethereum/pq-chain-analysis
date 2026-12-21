---
id: strccompoundvault-21587198-signed-shortcut-lost
format: 2
title: Signed rebalances stop if the AI signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed path is lost: the AI signer is also the operator today, which can still rebalance
  by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  name: STRCCompoundVault
  code: verified
  code_url: https://etherscan.io/address/0x21587198653e62485bfc455d5a1e3b395a7d5e4c#code
  copies: 2
  family: 9416dd0084177fcc319c00653fd5eda8
  upgradeable: 'no'
  admin: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rebalance from the operator directly, or have the owner set a new AI signer, before the AI signer's account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 22
  has: contract STRCCompoundVault is IERC721Receiver {
  says: the verified contract is named STRCCompoundVault
  for:
  - name
- id: signed-entry
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  lines:
  - 347
  - 350
  has: ) external payable nonReentrant {
  says: rebalanceSigned has no caller restriction, only the reentrancy guard
  for:
  - what
- id: signed-load
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  lines:
  - 351
  - 353
  has: if (signer == address(0)) revert AiSignerUnset();
  says: rebalanceSigned reads the stored aiSigner and reverts when it is unset
  for:
  - what
- id: signed-verify
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 354
  has: if (!_verifyVaultPlanSig(plan, signature, signer)) revert InvalidSigner();
  says: the signature must verify against the stored signer
  for:
  - evidence-1
  - what
- id: nonce-inc
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 355
  has: unchecked { aiSignerNonce = plan.nonce + 1; }
  says: each accepted signed rebalance increments aiSignerNonce
  for:
  - what
- id: signed-shared
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 357
  has: _doRebalance(plan.burnTokenIds, plan.mintedTokenIds, plan.unlockData, plan.deadline);
  says: the signed path runs the same _doRebalance as the direct path
  for:
  - justification
- id: ecr
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 390
  has: address recovered = ecrecover(ethHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: ecr-cmp
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 391
  has: return recovered != address(0) && recovered == expected;
  says: the recovered address must equal the stored signer, with no other way to accept it
  for:
  - evidence-1
  - what
- id: rebal
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  lines:
  - 290
  - 297
  has: _doRebalance(burnTokenIds, mintedTokenIds, unlockData, deadline);
  says: rebalance runs _doRebalance with no signature
  for:
  - evidence-1
  - justification
  - what
- id: rebal-guard
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  line: 129
  has: if (msg.sender != operator && msg.sender != owner) revert OnlyOperatorOrOwner();
  says: rebalance's modifier admits the operator or the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  file: contracts/STRCCompoundVault.sol
  lines:
  - 337
  - 341
  has: if (msg.sender != owner) revert OnlyOwner();
  says: setAiSigner is owner-only and sets aiSigner = newSigner
  for:
  - action
  - evidence-2
- id: ai
  call: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  fn: aiSigner()(address)
  is: '0x13aF1AC74BCa686Bd2c79A6c0036679f44013fc2'
  says: the AI signer is 0x13af1ac7
  for:
  - justification
  - what
- id: op
  call: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  fn: operator()(address)
  is: '0x13aF1AC74BCa686Bd2c79A6c0036679f44013fc2'
  says: the operator is the same address as the AI signer
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  is: empty
  says: the AI signer's account has no code today
  for:
  - notes
- id: signer-live
  nonce: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  is: 36
  says: the AI signer's account has sent transactions
  for:
  - notes
- id: owner
  call: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  fn: owner()(address)
  is: '0xBb1ff12a4A7fE05DE23feCD553433bDD92D44910'
  says: the owner is 0xbb1ff12a
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-live
  nonce: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  is: 1989
  says: the owner has sent transactions, so it is live
  for:
  - action
- id: no1271
  bytecode: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: nonce0
  call: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  fn: aiSignerNonce()(uint256)
  is: '0'
  says: no signed rebalance has succeeded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: held
  call: '0x21587198653e62485bfc455d5a1e3b395a7d5e4c'
  fn: heldTokenIdsLength()(uint256)
  is: '0'
  says: the vault tracks no position tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-21587198, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts (contract.name): the card shows the contract as unnamed but says the code is verified,
    and Etherscan''s verified source names it STRCCompoundVault. The card should give that name. The mechanism,
    the severity (INFORMATIONAL), the pattern (PQ-19) and the action all hold. (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: STRCCompoundVault: its signed rebalance recovers the stored AI signer, which is also the operator
    and can rebalance directly. Moved to signed-shortcut-lost, PQ-19 INFORMATIONAL; if the owner separates signer
    and operator it becomes PQ-17 with setAiSigner. The card check found verified source (Blockscout): reader had
    the author state the name and cite the source lines.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rebalanceSigned (lines 347-358) needs an ecrecover == aiSigner (line 391); rebalance (line 129) runs the same _doRebalance for the operator, which is the AI signer at the block"
  claims: "efc92bcfdfeb43f1fde362630d5def83459840d62886228c816c6bb5d2f6a9fa"
related: []
---

## What happens

This vault rebalances when its stored AI signer signs, sent by anyone, or on a direct call from its operator or owner. If the AI signer's account takes real code, signed rebalances fail; an EIP-7702 delegation keeps working. It holds no ETH, tracks no positions, and no signed rebalance has run.

## Evidence

- [rebalanceSigned](https://etherscan.io/address/0x21587198653e62485bfc455d5a1e3b395a7d5e4c#code) accepts only an ECDSA signature by the stored AI signer; rebalance admits the operator or owner directly.
- [setAiSigner](https://etherscan.io/address/0x21587198653e62485bfc455d5a1e3b395a7d5e4c#code), which only the owner can call, replaces the AI signer.

## Reviewer notes

### Mechanism

rebalanceSigned (lines 347-358) is open to any caller: it reads aiSigner, reverts when it is unset, requires plan.nonce to equal aiSignerNonce, and calls _verifyVaultPlanSig with the stored signer (line 354). _verifyVaultPlanSig (lines 361-392) requires 65 bytes, hashes the plan with the chain id, this address and the tag VAULT_REBAL_V1 under the EIP-191 personal-message prefix, recovers it with ecrecover (line 390) and requires a nonzero result equal to the signer (line 391). On success the nonce is incremented (line 355) and _doRebalance runs (line 357). rebalance (lines 290-297) is guarded by onlyOperatorOrOwner (line 129) and runs the same _doRebalance with no signature; the caller bounty in _doRebalance goes to msg.sender on both paths. setAiSigner (lines 337-341) is owner-only and overwrites aiSigner. At the block the AI signer and the operator are the same EOA 0x13af1ac74bca686bd2c79a6c0036679f44013fc2; the owner is EOA 0xbb1ff12a4a7fe05de23fecd553433bdd92d44910 with 1,989 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyVaultPlanSig only compares the ecrecover result (lines 390-391), and neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in (line 390), which forwards all gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: PQ-17 (rotate the stored signer): the same rebalance stays open to the AI signer's address by a direct call, since it is also the operator at the block; if the owner later separates the two, the notice would read as a stored signer to rotate with setAiSigner.
- Ruled out: a closed path: the AI signer is set and is an EOA with 36 transactions, and the owner is a live EOA that can replace it.
- Ruled out: a proxy or implementation-only code: the code has no DELEGATECALL and no proxy slot is set (tool facts); the address has its own owner, operator and signer set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
