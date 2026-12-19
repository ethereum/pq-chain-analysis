---
id: palmusdv3-faf0cee6-signed-shortcut-lost
format: 2
title: PUSD token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  name: PalmUSDV3
  code: verified
  code_url: https://etherscan.io/address/0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999#code
  proxy_of: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Palm USD holders to call approve directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: the recovered signer must be the holder, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 58
  has: if (block.timestamp > deadline) {
  says: the only time guard on permit is the signer's own deadline
  for:
  - what
- id: nopause
  source: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 57
  has: ) public virtual {
  says: permit's declaration carries no modifier
  for:
  - what
- id: approve
  source: '0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009f41fb03aaf87c2b02f2d44bc98cd22a40ef3999'
  says: the proxy runs PalmUSDV3 at 0x9f41fb03
  for:
  - what
- id: name
  call: '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  fn: name()(string)
  is: Palm USD
  says: the token at this address is Palm USD
  for:
  - what
- id: supply
  call: '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  fn: totalSupply()(uint256)
  is: 2826036007115771
  says: 'the token is in use: 2,826,036,007.115771 PUSD exist at the block'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: self
  call: '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfaf0cee6b20e2aaa4b80748a6af4cd89609a3d78'
  is: 0
  says: the proxy holds no PUSD of its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-faf0cee6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Palm USD (PUSD) proxy running PalmUSDV3: OpenZeppelin permit checks only an ECDSA signature against
    the holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19; live (only the deadline guards it). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and requires signer == owner (ERC20PermitUpgradeable.sol:66-71); no modifier or pause reaches it, so live; approve (ERC20Upgradeable.sol:149-153) stays open"
  claims: "44b01f6513a90a54013a71ab0e513dc0bfce92d45d192163357a35aa2a2c494f"
related: []
---

## What happens

Palm USD's permit sets an allowance when the holder's ECDSA signature recovers to the holder, before its deadline. It is live: no pause or flag guards it. A holder whose account takes real code loses permit; approve stays open to it, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0x9f41fb03aaf87c2b02f2d44bc98cd22a40ef3999#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds PalmUSDV3 (0x9f41fb03). PalmUSDV3 inherits OpenZeppelin ERC20PermitUpgradeable unchanged: permit (ERC20PermitUpgradeable.sol, lines 49-72) checks only the signer's deadline (58), uses the holder's nonce, recovers the signer with ECDSA.recover(hash, v, r, s) (66) and requires it to equal owner (67-69), then calls _approve (71). No modifier guards permit, and neither PalmUSDV3, PalmControllerV3 nor BaseStorageV3 declares a pause that reaches permit or _approve (the V2 USDT-minting and bridge flags are deprecated and unused). approve (ERC20Upgradeable.sol, lines 149-153) sets the allowance of msg.sender with no signature. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so its permits revert; an EIP-7702 delegation still recovers. The token is in use: totalSupply is 2,826,036,007.115771 PUSD at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (line 66) and the verified sources contain no isValidSignature.
- Ruled out: an unused implementation: this address is the proxy in use (name Palm USD, supply above zero); the implementation 0x9f41fb03 is not filed on its own.
- Ruled out: an effect without migration: the recovery is OpenZeppelin's ecrecover call with all gas forwarded, and the dossier lists no replay that fails under EIP-8151.
- Ruled out: a pause: no pause flag or modifier in PalmUSDV3, PalmControllerV3 or BaseStorageV3 touches permit or approve.
- Ruled out: holdings: the card makes no claim about what the proxy holds; it holds 0 ETH and 0 PUSD at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
