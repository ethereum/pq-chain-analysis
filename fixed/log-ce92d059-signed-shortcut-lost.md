---
id: log-ce92d059-signed-shortcut-lost
format: 2
title: Logarithmic holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its account to real code; approve by direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce92d0599cf9a6ca3e91e709ccd1c987cc7aa2e0'
  name: LOG
  code: verified
  code_url: https://etherscan.io/address/0xa478b5dd9f9c25f91f72146eb90db744d77d36c8#code
  proxy_of: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5e8954df0e27119d62bebef592f24adce01fcf08'
value:
  usd: 159
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call once their accounts take real code, or add an ERC-1271 check
  to permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 138
  - 140
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - what
- id: trading
  call: '0xce92d0599cf9a6ca3e91e709ccd1c987cc7aa2e0'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is active at the block
  for:
  - what
- id: upgrade-admin
  selector: '0x5e8954df0e27119d62bebef592f24adce01fcf08'
  fn: upgrade(address,address)
  says: the proxy admin contract has ProxyAdmin's upgrade function
  for:
  - action
- id: admin-owner
  call: '0x5e8954df0e27119d62bebef592f24adce01fcf08'
  fn: owner()(address)
  is: '0x9163c860b10b9045f64372c05320f339d800640a'
  says: the proxy admin's owner, who can upgrade the token, is a set account
  for:
  - action
- id: owner-live
  nonce: '0x9163c860b10b9045f64372c05320f339d800640a'
  min: 21
  says: the admin's owner has sent transactions
  for:
  - notes
- id: impl-unused
  call: '0xa478b5dd9f9c25f91f72146eb90db744d77d36c8'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation alone has no supply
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
- who: r-ce92d059, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Logarithmic (LOG) proxy running the removed implementation 0xa478b5dd (verified): OpenZeppelin ECDSA-only
    permit, no ERC-1271; approve works directly; trading active. The ProxyAdmin owner, also the token owner (0x9163...640a,
    no code, nonce 21), can upgrade permit. 0.088 ETH from fees; whose not established. PQ-19, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Logarithmic (LOG) proxy running the removed implementation 0xa478b5dd (verified): OpenZeppelin ECDSA-only permit, no ERC-1271; approve works directly; trading active. The ProxyAdmin owner, also the..."
  claims: "9d9204adc1e5e0f8930edc991ed82f89b0e395a65268551cc572fd4fea42051c"
related: []
---

## What happens

The Logarithmic token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. Trading is open at the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xa478b5dd9f9c25f91f72146eb90db744d77d36c8#code) recovers the signer with ECDSA and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy runs LOG, which inherits OpenZeppelin ERC20PermitUpgradeable and does not override permit or approve. permit (draft-ERC20PermitUpgradeable.sol, lines 48-67) checks the deadline, recovers the signer with ECDSAUpgradeable.recover over the EIP-712 hash with the owner's nonce, requires signer == owner and calls _approve. It has no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol, lines 138-141) sets the allowance for msg.sender with no signature, so the act stays open by direct call. Guards on the signed path at the block: permit itself has only the deadline and nonce; spending an allowance goes through LOG's _transfer, where tradingActive is true, limitsInTrade is true, and the owner can block addresses with addBots. The proxy admin is a ProxyAdmin contract whose owner() is an account with no code; ProxyAdmin.upgrade is onlyOwner, so that owner can replace the implementation (and could add an ERC-1271 path). The same account is the token's owner().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 61-66 of draft-ERC20PermitUpgradeable.sol); LOG.sol defines no permit, approve or _approve override, so the OpenZeppelin functions are the most derived.
- Ruled out: a rated issue: nothing breaks with nobody migrating; permit forwards all gas to the recovery through the Solidity ecrecover call, and approve needs no signature.
- Ruled out: unused-implementation for this row: this address is the EIP-1967 proxy in use (total supply 4,753.85 LOG, trading active). The implementation 0xa478b5dd9f9c25f91f72146eb90db744d77d36c8 is not used alone: its owner(), totalSupply() and storage slot 0 (Initializable) are zero at the block, so it was never initialized. The dossier lists no other copies or proxies of this code, and I found none.
- Ruled out: the 0.088 ETH the proxy holds: no function sends it out except the fee swap path's own proceeds, and its owner is not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
