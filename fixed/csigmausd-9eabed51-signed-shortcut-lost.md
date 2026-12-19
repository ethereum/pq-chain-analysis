---
id: csigmausd-9eabed51-signed-shortcut-lost
format: 2
title: cSigma csUSD token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9eabed51bf7956680044f07ea21402814f89c246'
  name: CsigmaUSD
  project: csigma-finance
  code: verified
  code_url: https://etherscan.io/address/0x347aec0dabb6d2ffd8bb735b2b79b334107ea535#code
  proxy_of: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  file: contracts/v3/CsigmaUSD.sol
  lines:
  - 209
  - 216
  has: return super.approve(_spender, _value);
  says: approve sets an allowance by the holder's own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: impl
  storage: '0x9eabed51bf7956680044f07ea21402814f89c246'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  says: the proxy runs the CsigmaUSD implementation
  for:
  - notes
- id: name
  call: '0x9eabed51bf7956680044f07ea21402814f89c246'
  fn: name()(string)
  is: Csigma USD
  says: the token's name on chain is Csigma USD
  for:
  - what
- id: symbol
  call: '0x9eabed51bf7956680044f07ea21402814f89c246'
  fn: symbol()(string)
  is: csUSD
  says: the token's symbol is csUSD
  for:
  - what
- id: supply
  call: '0x9eabed51bf7956680044f07ea21402814f89c246'
  fn: totalSupply()(uint256)
  is: 0
  says: no csUSD is in circulation at the block
  for:
  - what
- id: paused
  call: '0x9eabed51bf7956680044f07ea21402814f89c246'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: team
  source: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  file: contracts/v3/CsigmaUSD.sol
  line: 2
  has: '@author cSigma Finance Inc.'
  says: the verified source names cSigma Finance as its author
  for:
  - project
- id: mint-fn
  source: '0x347aec0dabb6d2ffd8bb735b2b79b334107ea535'
  file: contracts/v3/CsigmaUSD.sol
  line: 146
  has: function mint(address _to, uint256 _amount) external whenNotPaused onlyRole(CONTROLLER_ROLE) {
  says: mint needs only CONTROLLER_ROLE and an unpaused token
  for:
  - what
- id: controller
  call: '0x9eabed51bf7956680044f07ea21402814f89c246'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7b765e0e932d348852a6f810bfa1ab891e259123f02db8cdcde614c570223357'
  - '0x79cda4f5f712f15261b0944fb2bc8ee637700aea'
  is: true
  says: the contract 0x79cda4f5 holds CONTROLLER_ROLE, so it can mint
  for:
  - what
- id: controller-code
  code: '0x79cda4f5f712f15261b0944fb2bc8ee637700aea'
  is: contract
  says: the controller is a contract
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
- who: r-9eabed51-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice, dormant: Csigma USD UUPS proxy, zero supply but a timelock controller
    holds CONTROLLER_ROLE and can mint while unpaused; permit ECDSA only with no ERC-1271 path, approve direct;
    refuter objection on minting fixed, second refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); approve (CsigmaUSD.sol:209-216) sets the same allowance directly; no ERC-1271 selector; dormant state stated."
  claims: "29b4f01a811541b6ea0e3b1b41dd0dfe1cf4cd03e9f00089b56066dfc6155b98"
related: []
---

## What happens

The csUSD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. It has no supply yet, but its controller contract may mint and it is not paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x347aec0dabb6d2ffd8bb735b2b79b334107ea535#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x347aec0dabb6d2ffd8bb735b2b79b334107ea535#code) lets a holder set an allowance by its own call, without a signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds 0x347aec0d (CsigmaUSD). CsigmaUSD.permit (lines 280-294) checks only that the spender is not on the Chainalysis sanctions list, then calls OpenZeppelin ERC20PermitUpgradeable.permit, which checks the deadline, recovers the signer with ECDSA (line 71) and requires it to equal the owner (line 72) before setting the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts; an EIP-7702 delegated account still recovers. approve (lines 209-216) sets the same allowance by the holder's own call, with the same sanctions check on the spender. Neither permit nor approve has a pause guard; paused() is false at the block. The CONTROLLER_ROLE can also set an allowance for any owner by nativeApprove (lines 175-178). The token is initialized (name Csigma USD, symbol csUSD) but totalSupply is 0 at the block, so no holder has a balance yet. The path is dormant, not closed: mint (line 146) checks only whenNotPaused and CONTROLLER_ROLE, and the contract 0x79cda4f5 holds CONTROLLER_ROLE at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin with all gas.
- Ruled out: an unused address: the proxy is initialized (name and symbol set, sanctions oracle set) and points at the implementation; its supply is 0 at the block.
- Ruled out: the upgrade admin: DEFAULT_ADMIN_ROLE authorises upgrades (lines 407-411); who holds it needs logs, and the card does not rely on it.
- Ruled out: path closed for good: supply is 0, but the token is not paused and the contract 0x79cda4f5 holds CONTROLLER_ROLE, which is all mint checks, so tokens can be issued.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
