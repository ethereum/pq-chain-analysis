---
id: ddx-3a880652-signed-shortcut-lost
format: 2
title: DDX token permit and signed delegation stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed shortcut; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  name: DDX
  code: verified
  code_url: https://etherscan.io/address/0x3a880652f47bfaa771908c07dd8673a787daed3a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 353
impact: liveness
action: Tell holders to approve and delegate by direct call once their account takes real code; permit and delegateBySig
  stop working for them.
evidence_level: source
checks:
- id: permit-rec
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 450
  has: address recovered = ecrecover(permitHash, v, r, s);
  says: permit recovers its signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-zero
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 452
  has: 'require(recovered != address(0), "DDX: invalid signature.");'
  says: permit reverts when ecrecover returns nothing
  for:
  - what
- id: permit-nonce
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 453
  has: 'require(_nonce == nonces[recovered]++, "DDX: invalid nonce.");'
  says: permit needs the signer's next nonce
  for:
  - evidence-1
- id: permit-expiry
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 454
  has: 'require(block.timestamp <= _expiry, "DDX: signature expired.");'
  says: permit needs an unexpired deadline
  for:
  - evidence-1
- id: permit-set
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 465
  has: allowances[recovered][_spender] = amount;
  says: permit sets the allowance of the recovered signer
  for:
  - evidence-1
  - what
- id: dbs-rec
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 395
  has: address recovered = ecrecover(delegationHash, v, r, s);
  says: delegateBySig recovers its signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-nonce
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 398
  has: 'require(_nonce == nonces[recovered]++, "DDX: invalid nonce.");'
  says: delegateBySig needs the signer's next nonce
  for:
  - evidence-1
- id: dbs-expiry
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 399
  has: 'require(block.timestamp <= _expiry, "DDX: signature expired.");'
  says: delegateBySig needs an unexpired deadline
  for:
  - evidence-1
- id: dbs-set
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 402
  has: _delegate(recovered, _delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 146
  has: allowances[msg.sender][_spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 367
  has: _delegate(msg.sender, _delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: code
  code: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  is: contract
  bytes: 13644
  says: the address runs the verified DDX code (13,644 bytes)
  for:
  - notes
- id: pragma
  source: '0x3a880652f47bfaa771908c07dd8673a787daed3a'
  file: contracts/tokens/DDX.sol
  line: 2
  has: pragma solidity 0.6.12;
  says: the token is compiled with Solidity 0.6.12, whose built-in ecrecover passes the remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a880652, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): DDX token permit and signed delegation
    stop for holders with real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DDX.sol: permit (450-465) and delegateBySig (395-402) act for the ecrecover result with no ERC-1271; approve (146) and delegate (367) do the same for msg.sender; no other card"
  claims: "1161ed885fd8d3462e5fd5d91f5067b548b7958106e730893a0822baa2811c05"
related: []
---

## What happens

The DDX token lets a holder approve a spender or delegate votes with an ECDSA signature instead of a call. Once a holder's account takes real code, its signatures stop counting; approve and delegate sent by the account still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x3a880652f47bfaa771908c07dd8673a787daed3a#code) act for the address ecrecover returns, ask no ERC-1271, and check only a nonce and an expiry.
- [approve and delegate](https://etherscan.io/address/0x3a880652f47bfaa771908c07dd8673a787daed3a#code) do the same two acts for the caller, with no signature.

## Reviewer notes

### Mechanism

permit (DDX.sol, lines 413-467) hashes an EIP-712 Permit, recovers its signer with ecrecover (line 450), requires a non-zero result (452), the signer's next nonce (453) and an unexpired deadline (454), then sets allowances[recovered][spender] (465). delegateBySig (377-403) recovers the same way (395), checks nonce and expiry (398-399) and calls _delegate(recovered, delegatee) (402). The recovered address is not compared with a stored key: it is the holder acting. Under EIP-8151 an account with real code recovers nothing, ecrecover's output reads as zero, and line 452 or 397 reverts. approve (134-150) and delegate (366-368) do the same acts for msg.sender. No pause, window or role sits on either signed path; the contract has no proxy (header fact).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither signed function calls the account, and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: a stored signer (a stored-key notice): the recovered address is the holder itself, not compared with any stored value.
- Ruled out: a rated issue: both recoveries use Solidity 0.6.12's built-in ecrecover, which passes the remaining gas, and no other party holds a signature that is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
