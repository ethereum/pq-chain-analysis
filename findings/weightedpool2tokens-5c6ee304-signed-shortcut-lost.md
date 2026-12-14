---
id: weightedpool2tokens-5c6ee304-signed-shortcut-lost
format: 2
title: B-80BAL-20WETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  name: WeightedPool2Tokens
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0x5c6ee304399dbdb9c8ef030ab642b10820db8f56#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  file: contracts/pools/BalancerPoolToken.sol
  line: 121
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  file: contracts/pools/BalancerPoolToken.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  file: contracts/pools/BalancerPoolToken.sol
  line: 140
  has: _require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  file: contracts/pools/BalancerPoolToken.sol
  lines:
  - 73
  - 74
  has: _setAllowance(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  fn: name()(string)
  is: Balancer 80 BAL 20 WETH
  says: the token's name is Balancer 80 BAL 20 WETH
  for:
  - what
- id: supply
  call: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  fn: totalSupply()(uint256)
  is: '5972135283730122174952088'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: author
  source: '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  file: contracts/pools/BalancerPoolToken.sol
  line: 24
  has: '@author Balancer Labs'
  says: the verified source names Balancer Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c6ee304, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Balancer B-80BAL-20WETH pool (WeightedPool2Tokens from factory 0xa5bf2ddf): BalancerPoolToken permit
    accepts only an ECDSA signature from the holder, no ERC-1271; approve still works. PQ-19 migration notice, INFORMATIONAL;
    tokens sit in the Balancer Vault. Refuter agreed; no corrections. The factory''s other pools are listed on the
    task.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules (migration notice)."
  claims: "6490b8bdaa99a6aa6ec0193d3b7efffea5d5943155fe2764c58bcc602a201722"
related: []
---

## What happens

The Balancer 80 BAL 20 WETH pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5c6ee304399dbdb9c8ef030ab642b10820db8f56#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5c6ee304399dbdb9c8ef030ab642b10820db8f56#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/pools/BalancerPoolToken.sol, lines 121-144) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with the ecrecover builtin on line 139 (all gas forwarded, no fixed amount) and requires it to be non-zero and equal to the holder on line 140 before setting the allowance. approve (line 73) sets the caller's own allowance, and transferFrom (line 109) lets a holder move its own tokens without allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The pool's tokens sit in the Balancer Vault (getVault), so the address itself holds no priced value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch (lines 121-144).
- Ruled out: another signed function: ecrecover appears only on line 139 of BalancerPoolToken.sol in the verified source; the Vault's own signature checks are in another contract.
- Ruled out: an unused address: totalSupply() at the block is 5,972,135,283,730,122,174,952,088 base units.
- Ruled out: a fixed gas amount: permit uses the ecrecover builtin, which forwards all remaining gas.
- Ruled out: a pause blocking permit: getPausedState() is false at the block, and permit does not check the pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
