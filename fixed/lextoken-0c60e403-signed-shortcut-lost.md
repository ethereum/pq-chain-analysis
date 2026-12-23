---
id: lextoken-0c60e403-signed-shortcut-lost
format: 2
title: LexToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  name: LexToken
  code: verified
  code_url: https://etherscan.io/address/0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652#code
  proxy_of: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  copies: 3
  family: 4d98c0c7c3d92bec54d009b863fd4756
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
  code: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  is: contract
  bytes: 45
  says: the address holds a 45-byte contract, the size of an EIP-1167 minimal proxy
  for:
  - evidence-2
- id: clone-target
  bytecode: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  has: 363d3d373d3d3d363d73bfca2bc8f650a2dce8f1f5687e170f0d8bcaa6525af43d82803e903d91602b57fd5bf3
  says: the 45-byte code is the EIP-1167 minimal proxy that delegates every call to 0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652
  for:
  - evidence-2
- id: permit
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  line: 158
  has: function permit(address owner, address spender, uint256 deadline, uint256 value, uint8 v, bytes32 r, bytes32
    s) external {
  says: permit takes the owner, spender, deadline, value and an ECDSA signature
  for:
  - evidence-1
  - what
- id: permit-guard
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  line: 159
  has: require(block.timestamp <= deadline, "expired");
  says: permit's only check before the signature is the deadline the signer chose
  for:
  - what
- id: recover
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  lines:
  - 172
  - 173
  has: require(signer != address(0) && signer == owner, "!signer"); _approve(owner, spender, value);
  says: the recovered address must equal the owner named in the call, and then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  lines:
  - 127
  - 130
  has: function approve(address spender, uint256 value) external returns (bool) { _approve(msg.sender, spender,
    value); return true; }
  says: approve sets the allowance for msg.sender directly, with no signature or access control
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-set
  source: '0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652'
  file: browser/Untitled1.sol
  lines:
  - 122
  - 125
  has: function _approve(address owner, address spender, uint256 value) internal { allowances[owner][spender] =
    value;
  says: permit and approve write the same allowance
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: a direct approve call from a stranger returns true at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-live
  call: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  data: '0xd505accf000000000000000000000000ac7304122b8053bc0119a3bb7641155b506db0ad000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000000000000000000000000000000000000000001ce2e47337d04e0d7c53b1c2c8ade8e2a2e34397036bdac79fd87a3b004d24b05059d7bd381f2f641f052427175b963481b370a10390e94de46332b82f78df28a7'
  is: 0x
  says: a permit signed by an address with no code succeeds at the block
  for:
  - what
- id: permit-bad
  call: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  data: '0xd505accf000000000000000000000000ac7304122b8053bc0119a3bb7641155b506db0ad000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000000000000000000000000000000000000000001be2e47337d04e0d7c53b1c2c8ade8e2a2e34397036bdac79fd87a3b004d24b05059d7bd381f2f641f052427175b963481b370a10390e94de46332b82f78df28a7'
  reverts_with: '!signer'
  says: the same permit with a wrong signature reverts with !signer
  for:
  - evidence-1
  - what
- id: flags
  storage: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: '0x010100'
  says: 'slot 9 packs forSale (byte 0), initialized (byte 1) and transferable (byte 2): set up, transferable, not
    on sale'
  for:
  - what
- id: manager
  call: '0x0c60e403bf7c556dee3ccb14582ddddb455998e3'
  fn: manager()(address)
  is: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  says: the clone is initialized with a manager at the block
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
- who: r-0c60e403, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized LexToken clone (slot 9 0x010100, manager and supply set)
    permit compares ecrecover with owner only, no ERC-1271, no fixed gas; direct approve stays open; supply read
    at this address'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; LexToken clone permit compares ecrecover with owner only, no ERC-1271 selectors, direct approve stays open; clone initialized with manager and supply set."
  claims: "d0165ee8d61b4c7d1bbb686da2926a4b6b58d3a682ea063ffe76139db94d2d8b"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and so does permit under an EIP-7702 delegation. The token is set up and transferable, and both paths work at the block.

## Evidence

- [permit](https://sourcify.dev/#/lookup/0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652) requires the address ecrecover returns to equal the owner named in the call and never asks that owner's code.
- This [address](https://etherscan.io/address/0x0c60e403bf7c556dee3ccb14582ddddb455998e3#code) is a minimal proxy that runs that verified token code.
- [approve](https://etherscan.io/address/0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652#code) sets the same allowance for the caller directly, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 minimal proxy that delegates every call to the LexToken code at 0xbfca2bc8f650a2dce8f1f5687e170f0d8bcaa652. permit (browser/Untitled1.sol, lines 158-174) checks block.timestamp <= deadline, hashes the EIP-2612 struct with nonces[owner]++, recovers the signer with ecrecover (line 171) and requires signer != address(0) && signer == owner (line 172), then sets the allowance with _approve(owner, spender, value) (line 173). There is no ERC-1271 branch and no stored signer. approve (lines 127-130) sets the same allowance for msg.sender through _approve (lines 122-125), with no access control and no reset requirement. At the block the clone is initialized, transferable and not on sale (slot 9 = 0x010100), its manager is 0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20, and a permit signed by an address with no code and a direct approve both succeed in eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 158-174), and neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is in the implementation's bytecode.
- Ruled out: a fixed gas amount or a sender-gas-limit failure: line 171 calls ecrecover directly with no gas argument, so the compiler forwards the remaining gas, and the dossier holds no replay of this code.
- Ruled out: a stored signer key: the recovered address is compared only with the owner argument (line 172); nonces[owner] only orders permits.
- Ruled out: a closed or dormant path: the clone is initialized, transferable and not on sale at the block, and a permit signed by an address with no code and a direct approve call both succeed at the block.
- Ruled out: a signature another party rechecks later: permit sets the owner's own allowance in the same call; nothing else holds or rechecks the signature.
- Ruled out: an unused implementation: this address is an initialized clone with its own manager and supply, so the card is about this address alone; the row counts 3 addresses running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
