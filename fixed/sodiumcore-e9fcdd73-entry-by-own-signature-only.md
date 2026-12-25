---
id: sodiumcore-e9fcdd73-entry-by-own-signature-only
format: 2
title: Borrowers and lenders whose accounts take real code cannot borrow here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a lender with real code; the borrower sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9fcdd73888bf11900ea28de68b91d31e7561293'
  name: SodiumCore
  code: verified
  code_url: https://etherscan.io/address/0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411#code
  proxy_of: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ee4ac7436d3c07883e58609506bf9eb24008130'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell lenders to finish loan offers here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xe9fcdd73888bf11900ea28de68b91d31e7561293'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  says: the proxy stores the SodiumCore implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  is: contract
  bytes: 24015
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: borroweth
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 2857
  has: function borrowETH(
  says: borrowETH is external and the borrower sends it
  for:
  - evidence-2
  - justification
  - what
- id: borrowerc20
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 2912
  has: function borrowERC20(
  says: borrowERC20 is external and the borrower sends it
  for:
  - evidence-3
  - what
- id: borrower-check
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 3329
  has: require(msg.sender == borrower, "6");
  says: preAdditionLogic requires the borrower as caller
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  lines:
  - 3395
  - 3401
  has: address lender = ECDSAUpgradeable.recover(
  says: processMetaContribution recovers the lender with ECDSAUpgradeable.recover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 1113
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable.recover calls ecrecover
  for:
  - action
  - evidence-1
  - what
- id: revert
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 969
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery reverts with invalid signature
  for:
  - notes
- id: nonce
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 3404
  has: require(contribution.nonce == nonces[id][lender], "11");
  says: processMetaContribution requires the lender's nonce
  for:
  - notes
- id: pull-weth
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 2889
  has: WETH.transferFrom(lender, address(this), amounts[i]);
  says: borrowETH pulls the lender's WETH
  for:
  - evidence-2
  - what
- id: pull-erc20
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 2943
  has: IERC20Upgradeable(currency).safeTransferFrom(
  says: borrowERC20 pulls the lender's tokens to the borrower
  for:
  - evidence-3
  - what
- id: validator
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  lines:
  - 3353
  - 3361
  has: require(signer == metaContributionValidator, "7");
  says: preAdditionLogic also requires the validator's signature
  for:
  - notes
- id: set-validator
  source: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  file: SodiumCore.sol
  line: 3254
  has: function setValidator(address validator) external override onlyOwner {
  says: the owner can replace the validator
  for:
  - notes
- id: owner
  call: '0xe9fcdd73888bf11900ea28de68b91d31e7561293'
  fn: owner()(address)
  is: '0x7ee4ac7436d3c07883e58609506bf9eb24008130'
  says: the proxy's owner at the block is 0x7ee4Ac7436D3C07883e58609506bF9eB24008130
  for:
  - notes
- id: no-1271
  selector: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9fcdd73888bf11900ea28de68b91d31e7561293'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 162 recoveries on this code, the last at block 16,713,448
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9fcdd73, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SodiumCore proxy 0xe9fcdd73: an EIP-1967 proxy whose implementation slot holds 0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411
    (24,015 bytes, verified; owner 0x7ee4Ac7436D3C07883e58609506bF9eB24008130). borrowETH (SodiumCore.sol 2857-2904)
    and borrowERC20 (2912-2954) are external; _preAdditionLogic (3322-3366) requires msg.sender == borrower (3329)
    and checks the validator signature against metaContributionValidator (3353-3361). _processMetaContribution (3372-...)
    recovers the lender with ECDSAUpgradeable.recover (3396-3401, ecrecover 1113, revert 969) and requires the lender''s
    nonce (3404); passing pulls the lender''s WETH (2889) or tokens (2943-2947). PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: a lender whose account takes real code cannot have its meta-contribution
    taken; the borrower sends and the lender''s account is never called before the check, so the lender cannot vouch;
    unfixed: no-vouch (lead ruling #4197). The owner can replace the validator (setValidator 3254-3257). No ERC-1271
    path; the proxy holds 0 ETH. Refuter r-e9fcdd73 agreed; draft and refute written in the reader session (subagent
    quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot and owner, borrowETH and borrowERC20 sent by the borrower, the lender ecrecover in processMetaContribution, the validator check, the transfers, no ERC-1271 path, and 0 ETH held."
  claims: "edd0fc79b4e6688bc6453d2b349ef3f20aad4661874d069cda0399e038773bf4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends the call and loses the loan when the lender's signature fails, so it calls the lender's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The borrower sends the call and loses the loan if the lender's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "189c2b26ff09bdca8eacc84e87f815261d82b3b727a77da8612f1f84adbe9088"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borroweth, borrowerc20 and borrower-check show the borrower sends and loses the loan when the lender's signature fails, so it calls that wallet first: covered"
  claims: "189c2b26ff09bdca8eacc84e87f815261d82b3b727a77da8612f1f84adbe9088"
related: []
---

## What happens

borrowETH and borrowERC20 pull a lender's funds on the lender's ECDSA-signed contribution. The borrower sends the call and loses the loan if that signature fails, so it can call the lender's wallet first, which vouches.

## Evidence

- [SodiumCore.sol](https://etherscan.io/address/0xe9fcdd73888bf11900ea28de68b91d31e7561293#code) recovers the lender with ECDSAUpgradeable.recover and requires it to equal the meta-contribution signer; no ERC-1271 path.
- [borrowETH](https://etherscan.io/address/0xe9fcdd73888bf11900ea28de68b91d31e7561293#code) is sent by the borrower and pulls the lender's WETH by transferFrom.
- [borrowERC20](https://etherscan.io/address/0xe9fcdd73888bf11900ea28de68b91d31e7561293#code) pulls the lender's tokens to the borrower by transferFrom.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xbf6c2eb9dfd0f90577d5ffa51759e9d878114411; owner 0x7ee4Ac7436D3C07883e58609506bF9eB24008130, validator 0xb0382B4fF05ec7b04bfae9C98aA4F891888BC3CB). In SodiumCore.sol, borrowETH (2857-2904) and borrowERC20 (2912-2954) are external; _preAdditionLogic (3322-3366) requires msg.sender == borrower (3329) and checks the validator's signature against metaContributionValidator (3353-3361). _processMetaContribution (3372-...) recovers the lender with ECDSAUpgradeable.recover (3396-3401) and requires the lender's nonce (3404); ECDSAUpgradeable.recover calls ecrecover (1113) and reverts on an empty answer (1114-1115, 969). Neither ERC-1271 selector is in the runtime code. Passing pulls the lender's WETH (2889) or tokens to the borrower (2943-2947). The borrower sends the call and loses the loan when the lender's signature fails, so it can call the lender's wallet first, whose code vouches. The owner can replace the validator with setValidator (3254-3257), a separate stored-signer path. The proxy holds 0 ETH at the block. The census records 162 recoveries on this code, the last at block 16,713,448.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for lenders with real code: the runtime code has neither isValidSignature selector and _processMetaContribution recovers with ECDSAUpgradeable only.
- Ruled out: a direct call for the lender: borrowETH and borrowERC20 are the functions that pull the lender's funds and both need the lender's signed meta-contribution (3396-3404).
- Ruled out: the lender is the caller: _preAdditionLogic requires msg.sender == borrower (3329), so the borrower sends and the lender is not the caller.
- Ruled out: the lender is called first: both functions check the signatures (3353-3404) before the transfers (2889, 2943-2947) and never call the lender's account.
- Ruled out: a fixed or tight gas amount: ECDSAUpgradeable.recover calls ecrecover with all remaining gas (1113).
- Ruled out: a closed path: the proxy runs the implementation and the census records 162 recoveries, the last at block 16,713,448.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
