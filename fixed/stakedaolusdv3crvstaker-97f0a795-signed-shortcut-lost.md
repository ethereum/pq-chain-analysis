---
id: stakedaolusdv3crvstaker-97f0a795-signed-shortcut-lost
format: 2
title: Angle staker token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97f0a7954904a7357d814ace2896021496e5f321'
  name: StakeDAOLUSDv3CRVStaker
  project: angle
  code: verified
  code_url: https://etherscan.io/address/0x3e664750cde8c616e9778b65f107205d84b91953#code
  proxy_of: '0x3e664750cde8c616e9778b65f107205d84b91953'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x3e664750cde8c616e9778b65f107205d84b91953'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3e664750cde8c616e9778b65f107205d84b91953'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3e664750cde8c616e9778b65f107205d84b91953'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3e664750cde8c616e9778b65f107205d84b91953'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: contracts/staker/BorrowStaker.sol
  lines:
  - 99
  - 102
  has: asset().safeTransferFrom(msg.sender, address(this), amount);
  says: the token is minted against the depositor's own asset, so balances are users' funds
  for:
  - whose
- id: author
  source: '0x3e664750cde8c616e9778b65f107205d84b91953'
  file: contracts/staker/BorrowStaker.sol
  line: 41
  has: /// @author Angle Labs, Inc.
  says: the verified source names Angle Labs as its author
  for:
  - project
  - what
- id: symbol
  call: '0x97f0a7954904a7357d814ace2896021496e5f321'
  fn: symbol()(string)
  is: agstk-sd-LUSD3CRV-f
  says: the proxy is initialized as the agstk-sd-LUSD3CRV-f token
  for:
  - what
- id: supply
  call: '0x97f0a7954904a7357d814ace2896021496e5f321'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-97f0a795, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Angle''s agstk-sd-LUSD3CRV-f staker token behind a proxy (verified): permit accepts only an ECDSA
    signature from the holder, no ERC-1271 or code-size branch; approve stays direct: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. Supply is 0 at the block, but the proxy is initialized and anyone can deposit.
    The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72), no 1271 selector; approve (ERC20Upgradeable.sol:141-143) remains; supply 0 read"
  claims: "6d66dc5d9bc953bb3c8fabedbc5335e4fbb95d6a1409256da7fb3bf92da91ddd"
related: []
---

## What happens

This Angle staker token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block the token has no supply.

## Evidence

- [permit](https://etherscan.io/address/0x3e664750cde8c616e9778b65f107205d84b91953#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3e664750cde8c616e9778b65f107205d84b91953#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to StakeDAOLUSDv3CRVStaker, which inherits BorrowStaker and ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71, which calls ecrecover at ECDSAUpgradeable.sol line 171) and requires it to equal the holder (line 72) before setting the allowance. approve (ERC20Upgradeable.sol, lines 141-144) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. withdraw(amount, from, to) by a third party relies on that allowance, which the holder can still set directly. deposit (BorrowStaker.sol lines 99-105) mints the token for the caller's own LP tokens, so balances are users' funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no other function in the verified source recovers a signature.
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy users call; it is initialized (symbol answers agstk-sd-LUSD3CRV-f), although totalSupply is 0 at the block, so no one holds the token now and anyone can deposit again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
