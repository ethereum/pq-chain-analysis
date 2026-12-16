---
id: oraclevault-77e88ca1-signed-shortcut-lost
format: 2
title: Vault holders whose accounts take real code lose permit and signed operators
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed path; approve and setOperator
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  name: OracleVault
  code: verified
  code_url: https://etherscan.io/address/0x77e88ca17a6d384dcbb13747f6767f30e3753e63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve and setOperator directly once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - evidence-1
  - justification
  - what
- id: op-recover
  source: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 198
  - 203
  has: recoveredAddress != address(0) && recoveredAddress == controller,
  says: authorizeOperator accepts only an ECDSA signature that recovers the controller, then sets its operator
  for:
  - evidence-1
  - justification
  - what
- id: op-use
  source: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  file: src/vaults/multisig/phase1/BaseControlledAsyncRedeem.sol
  line: 404
  has: owner == msg.sender || isOperator[owner][msg.sender],
  says: an operator may request redemptions for the holder
  for:
  - what
- id: approve
  source: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop
  source: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 115
  - 124
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator sets the caller's operator without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: supply
  call: '0x77e88ca17a6d384dcbb13747f6767f30e3753e63'
  fn: totalSupply()(uint256)
  is: 100000000000
  says: 1e11 shares are outstanding at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-77e88ca1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OracleVault (ERC-4626 shares, 1e11 outstanding): permit and authorizeOperator accept only the
    holder''s ECDSA signature (no ERC-1271); approve and setOperator stay open. Not paused. LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "2ebeccab2eaa2aaba70ea3d0a1332c086393b97c99bc20de834901edf0447ef7"
related: []
---

## What happens

This vault lets a share holder approve a spender with a signed permit, or name an operator for its redemptions with a signed authorization. Both check ECDSA only, so a holder whose account takes real code loses them; an EIP-7702 delegation keeps working. The same acts stay open by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x77e88ca17a6d384dcbb13747f6767f30e3753e63#code) and authorizeOperator require the ECDSA-recovered address to equal the named holder; neither asks ERC-1271.
- [approve and setOperator](https://etherscan.io/address/0x77e88ca17a6d384dcbb13747f6767f30e3753e63#code) set the same allowance and operator for the caller without a signature.

## Reviewer notes

### Mechanism

permit (solmate ERC20, lines 116-160) checks the deadline, recovers the EIP-712 Permit digest with ecrecover and requires the result to be non-zero and equal to owner, then sets allowance[owner][spender]. authorizeOperator (BaseERC7540, lines 145-208) requires controller != operator, the deadline not passed and the nonce unused, recovers the AuthorizeOperator digest with ecrecover and requires it to equal controller, then sets isOperator[controller][operator]. Neither carries whenNotPaused, and the vault is not paused at the block anyway. An operator may call requestRedeem, withdraw and redeem for its controller (BaseControlledAsyncRedeem, lines 125, 190, 404). approve (ERC20 line 68-69) and setOperator (BaseERC7540, lines 115-126) do the same for msg.sender without a signature. The vault has 1e11 shares (1,000 sVault, 8 decimals) outstanding at the block; the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither function calls isValidSignature; both compare the ecrecover result with the named holder (ERC20 line 154, BaseERC7540 lines 198-201).
- Ruled out: a fixed gas amount: both use Solidity's ecrecover, which forwards the gas available.
- Ruled out: a pause guard on the signed path: neither function has whenNotPaused, and paused() is false at the block.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty; the code is the vault itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
