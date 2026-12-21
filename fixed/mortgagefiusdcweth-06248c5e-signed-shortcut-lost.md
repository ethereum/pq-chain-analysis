---
id: mortgagefiusdcweth-06248c5e-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose signed permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  name: mortgagefiusdcweth
  project: mortgagefi
  code: verified
  code_url: https://etherscan.io/address/0x06248c5e7a819dcc4629c840f132bf02883b8036#code
  copies: 1
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-fn
  source: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  file: contracts/protocol/ERC20.sol
  line: 116
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: permit-ecdsa
  source: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  file: contracts/protocol/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  file: contracts/protocol/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the owner, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  file: contracts/protocol/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so an owner with code is not asked another way
  for:
  - what
- id: name
  source: '0x06248c5e7a819dcc4629c840f132bf02883b8036'
  file: contracts/protocol/mortgagefiusdcweth.sol
  line: 30
  has: contract mortgagefiusdcweth is ERC20, Multicall, AccessControl {
  says: the verified contract is named mortgagefiusdcweth, after MortgageFi
  for:
  - name
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06248c5e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: mortgagefi-earn-usdc-weth share token (now verified on Sourcify): permit (ERC20.sol lines 116-154)
    recovers the signer with ecrecover and requires it to be the owner, no ERC-1271 path; approve (lines 68-69)
    stays direct: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. The refuter agreed with the
    bytecode draft; verify_card later rejected it because the source is now verified; the card was rewritten from
    the verified source and resubmitted (accepted).'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20.sol:116-156 permit needs ecrecover == owner, no 1271 selector; approve (68-69) sets the allowance directly, not overridden in mortgagefiusdcweth.sol; name and code verified re-read ok"
  claims: "c9f12c357e98b9e5fdc97e1fa374d0c7f7ef619c44279c93880ab1e8df125a92"
related: []
---

## What happens

This share token lets a holder approve a spender by signing a permit, checked with ECDSA against the holder's address. Once a holder's account takes real code, its permits stop working; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://repo.sourcify.dev/contracts/full_match/1/0x06248c5e7a819dcc4629c840f132bf02883b8036/) recovers the signer with ecrecover and requires it to equal the owner, else it reverts.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 116-160, a Solmate ERC20 inherited by mortgagefiusdcweth) checks the deadline, increments nonces[owner], hashes the EIP-2612 Permit struct with the domain separator and calls ecrecover (lines 130-152). Line 154 requires the recovered address to be non-zero and equal to owner, else INVALID_SIGNER; line 156 then sets allowance[owner][spender]. approve (lines 68-74) sets the same allowance for msg.sender without a signature. mortgagefiusdcweth overrides neither function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the code has no isValidSignature selector and permit has no such branch (lines 130-154).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: other recoveries: the scanner counts one recovery in this code, the permit one; the one DELEGATECALL belongs to Multicall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
