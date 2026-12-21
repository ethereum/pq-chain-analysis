---
id: hez-eef9f339-signed-shortcut-lost
format: 2
title: HEZ holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  name: HEZ
  code: verified
  code_url: https://etherscan.io/address/0xeef9f339514298c6a857efcfc1a762af84438dee#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12636
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; approve and transfer
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 75
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: signed functions recover the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 78
  has: recoveredAddress != address(0) && recoveredAddress == signer
  says: the recovered address must be the named holder
  for:
  - evidence-1
- id: permit-call
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 181
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the holder's signature
  for:
  - what
- id: twa-call
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 211
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the holder's signature
  for:
  - what
- id: approve-body
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 134
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  file: contracts/HEZToken.sol
  line: 143
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xeef9f339514298c6a857efcfc1a762af84438dee'
  fn: totalSupply()(uint256)
  is: '11065762524832683591755198'
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eef9f339, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HEZ (verified, no owner, not upgradeable): permit and transferWithAuthorization accept only an
    ecrecover result equal to the holder, with no ERC-1271 branch; approve and transfer stay open by direct call.
    Nothing breaks unless a holder moves its own account to real code, so a PQ-19 migration notice, INFORMATIONAL
    (was LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (HEZToken.sol:181) and transferWithAuthorization (:211) need ecrecover == holder (:75-80), no 1271 path; approve (:134) and transfer (:143) act for msg.sender"
  claims: "c2896badf4fda4760743c29cc102e523500cdb95636f991e0e2407d73fa31192"
related: []
---

## What happens

The HEZ token lets a holder approve a spender or move tokens with an ECDSA signature (permit, transferWithAuthorization) or with a direct approve or transfer call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0xeef9f339514298c6a857efcfc1a762af84438dee#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve and transfer](https://etherscan.io/address/0xeef9f339514298c6a857efcfc1a762af84438dee#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (HEZToken.sol, lines 161-183) and transferWithAuthorization (lines 185-216) build an EIP-712 digest and call _validateSignedData (lines 55-81), which recovers the signer with ecrecover (line 75) and requires a nonzero result equal to the named holder (lines 77-80). approve (line 134) and transfer (line 143) act for msg.sender without a signature. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions refuse that holder; a delegated account still recovers. The contract has no proxy, owner or setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and _validateSignedData has no such branch (lines 55-81).
- Ruled out: a rated finding for transferWithAuthorization held by a recipient: the holder can already void an unused authorization without migrating by moving its balance with transfer, so migrating adds nothing.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas (line 75).
- Ruled out: an unused address: totalSupply at the block is 11,065,762.52 HEZ, and the dossier lists 12,636 calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
