---
id: latamstable-dcc34013-signed-shortcut-lost
format: 2
title: USDar permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcc340132740ad57e9fc90c9bd08b00dbbc87986'
  name: LatamStable
  code: verified
  code_url: https://etherscan.io/address/0x0a7e7a65caad4759996298b0bd8a48740463aa08#code
  proxy_of: '0x0a7e7a65caad4759996298b0bd8a48740463aa08'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call, not a
  permit signature.
evidence_level: source
checks:
- id: impl
  storage: '0xdcc340132740ad57e9fc90c9bd08b00dbbc87986'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a7e7a65caad4759996298b0bd8a48740463aa08'
  says: the proxy runs the LatamStable implementation at 0x0a7e7a65
  for:
  - evidence-1
  - evidence-2
  - what
- id: name
  call: '0xdcc340132740ad57e9fc90c9bd08b00dbbc87986'
  fn: name()(string)
  args: []
  is: Dólar Austral
  says: the token at this address is named Dólar Austral
  for:
  - what
- id: supply
  call: '0xdcc340132740ad57e9fc90c9bd08b00dbbc87986'
  fn: totalSupply()(uint256)
  args: []
  is: '624918310000000000000000'
  says: 'the token has holders: 624,918.31 tokens in supply at the block'
  for:
  - notes
- id: paused
  call: '0xdcc340132740ad57e9fc90c9bd08b00dbbc87986'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-ecdsa
  source: '0x0a7e7a65caad4759996298b0bd8a48740463aa08'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0a7e7a65caad4759996298b0bd8a48740463aa08'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x0a7e7a65caad4759996298b0bd8a48740463aa08'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x0a7e7a65caad4759996298b0bd8a48740463aa08'
  file: src/LatamStable.sol
  lines:
  - 152
  - 156
  has: onlyRole(UPGRADER_ROLE)
  says: upgrades are authorised by UPGRADER_ROLE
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
- who: r-dcc34013, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDar (Dolar Austral) proxy, supply 624,918.31: permit ECDSA only, no ERC-1271; approve stays open;
    pause touches neither. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only with no ERC-1271 branch (ERC20PermitUpgradeable.sol:66-71) and approve (ERC20Upgradeable.sol:149-152) stays open; impl slot, name, symbol USDar re-read"
  claims: "aef89de4210ac1b0d38670542de2e19faea2289b27ff3e2c2b93de7678566bde"
related: []
---

## What happens

The Dólar Austral token lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x0a7e7a65caad4759996298b0bd8a48740463aa08#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x0a7e7a65caad4759996298b0bd8a48740463aa08#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to LatamStable (0x0a7e7a65). permit (OpenZeppelin upgradeable ERC20PermitUpgradeable, lines 49-72) hashes the EIP-712 permit, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code gets no recovery and its permits revert. approve (ERC20Upgradeable.sol lines 149-153) gives the same allowance from the holder's own call. The token is in use at the block: total supply 624,918.31 USDar, not paused. The proxy is UUPS: _authorizeUpgrade requires UPGRADER_ROLE (LatamStable.sol lines 152-156); who holds that role was not read (it needs logs), and the notice does not rely on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271 on permit: ERC20PermitUpgradeable.permit has no ERC-1271 branch (lines 66-69); no isValidSignature appears anywhere in the implementation's source.
- Ruled out: unused implementation: this address is the proxy, not the implementation; it answers name() and totalSupply() of 624,918.31 tokens at the block.
- Ruled out: path closed: paused() is false at the block, and pause only guards _update, not _approve, so permit and approve stay open either way.
- Ruled out: breaks by itself: no fixed gas to the precompile; permit calls ecrecover through Solidity with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
