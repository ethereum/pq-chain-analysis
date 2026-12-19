---
id: lextoken-13a5ab8b-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit by moving its account to real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13a5ab8b1096835d03cfd37e7a7adc563a7289e1'
  name: LexToken
  code: verified
  code_url: https://etherscan.io/address/0xb06f4541ff8286a21a5927eac3c504154c2f6def#code
  proxy_of: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  copies: 20
  family: 2de10b990c2af953c63cebc656415b65
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: clone
  code: '0x13a5ab8b1096835d03cfd37e7a7adc563a7289e1'
  is: contract
  bytes: 45
  says: the address holds a 45-byte contract, the size of an EIP-1167 minimal proxy
  for:
  - evidence-2
  - what
- id: clone-target
  bytecode: '0x13a5ab8b1096835d03cfd37e7a7adc563a7289e1'
  has: 363d3d373d3d3d363d73b06f4541ff8286a21a5927eac3c504154c2f6def5af43d82803e903d91602b57fd5bf3
  says: the code is the EIP-1167 minimal proxy that delegates every call to 0xb06f…6def
  for:
  - evidence-2
  - what
- id: permit
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  line: 157
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external {
  says: permit takes the owner, spender, value, deadline and an ECDSA signature
  for:
  - evidence-1
  - what
- id: permit-guard
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  line: 158
  has: require(block.timestamp <= deadline, "expired");
  says: permit's only check before the signature is the deadline the signer chose
  for:
  - what
- id: recover
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  lines:
  - 171
  - 172
  has: require(signer != address(0) && signer == owner, "!signer"); _approve(owner, spender, value);
  says: the recovered address must equal the owner named in the call, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector, in either compiled form
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  lines:
  - 138
  - 140
  has: function approve(address spender, uint256 value) external returns (bool) { require(value == 0 || allowances[msg.sender][spender]
    == 0, "!reset"); _approve(msg.sender, spender, value);
  says: approve sets the same allowance by a direct call, after a reset to zero when one is already set
  for:
  - action
  - justification
  - what
- id: approve-set
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  lines:
  - 133
  - 134
  has: function _approve(address owner, address spender, uint256 value) internal { allowances[owner][spender] =
    value;
  says: permit and approve write the same allowance
  for:
  - action
  - justification
  - what
- id: spend-guard
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  lines:
  - 195
  - 196
  has: function transferFrom(address from, address to, uint256 value) external returns (bool) { require(transferable,
    "!transferable");
  says: spending an allowance needs transferable
  for:
  - what
- id: reopen
  source: '0xb06f4541ff8286a21a5927eac3c504154c2f6def'
  file: LexToken.sol
  lines:
  - 237
  - 238
  has: function updateTransferability(bool _transferable) external onlyManager { transferable = _transferable;
  says: the manager alone switches transferable
  for:
  - notes
- id: flags
  storage: '0x13a5ab8b1096835d03cfd37e7a7adc563a7289e1'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: '0x010101'
  says: 'slot 9 packs forSale (byte 0), initialized (byte 1) and transferable (byte 2): the token is set up, on
    sale and transferable'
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
- who: r-13a5ab8b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LexToken clone, set up and transferable: permit ECDSA-only, approve the direct twin, live. PQ-19
    migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone of verified LexToken; permit requires ecrecover == owner, no 1271; approve direct; slot 9 flags read as set up and transferable"
  claims: "5a2e3b49bd4d008b489d333c3508ae3686ba6e1a008148aa97630b20cc95ab04"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code no longer passes the permit check; approve keeps working, and so does permit under an EIP-7702 delegation. Both paths are open at the block.

## Evidence

- [permit](https://sourcify.dev/#/lookup/0xb06f4541ff8286a21a5927eac3c504154c2f6def) requires the address ecrecover returns to equal the owner named in the call and never asks that owner's code.
- This [address](https://etherscan.io/address/0x13a5ab8b1096835d03cfd37e7a7adc563a7289e1#code) is a minimal proxy that runs that verified token code.

## Reviewer notes

### Mechanism

The address is an EIP-1167 minimal proxy that delegates every call to the LexToken code at 0xb06f…6def. permit (lines 157-173) checks the deadline, hashes the EIP-2612 struct with the owner's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner argument, then sets the allowance. There is no ERC-1271 branch. approve (lines 138-142) sets the same allowance for msg.sender, after a reset to zero when one is already set. Spending an allowance (transferFrom, lines 195-200) needs transferable, which only the manager changes (updateTransferability, lines 237-240).

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 157-173), and the ERC-1271 selector is absent from the implementation's bytecode.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas the compiler gives it.
- Ruled out: a stored signer key: the recovered address is compared with the owner named in the call only (line 171).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
