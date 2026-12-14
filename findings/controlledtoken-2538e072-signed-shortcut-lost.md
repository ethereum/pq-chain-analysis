---
id: controlledtoken-2538e072-signed-shortcut-lost
format: 2
title: 'PoolTogether sponsorship token: holders with real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  name: ControlledToken
  project: pooltogether
  code: verified
  code_url: https://etherscan.io/address/0xa274a5da3c2f5b6e804455c7498e1b9967969dc5#code
  proxy_of: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  copies: 12
  family: 852b9945e68419f8c6958f7eff5b5f9e
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  has: a274a5da3c2f5b6e804455c7498e1b9967969dc5
  says: the address is a minimal clone that delegates to the ControlledToken code at 0xa274a5da
  for:
  - notes
- id: recover
  source: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 66
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 141
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: balances
  source: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 220
  has: _balances[sender] = _balances[sender].sub(amount
  says: a transfer moves the holder's own balance
  for:
  - whose
- id: team
  source: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  file: contracts/token/ControlledToken.sol
  line: 42
  has: __ERC20Permit_init("PoolTogether ControlledToken");
  says: the verified source names PoolTogether as its permit domain
  for:
  - project
  - what
- id: supply
  call: '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's total supply is 0
  for:
  - what
- id: name
  call: '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  fn: name()(string)
  is: PT Stake sUNI-V Sponsorship
  says: the token is named PT Stake sUNI-V Sponsorship
  for:
  - notes
- id: mint
  source: '0xa274a5da3c2f5b6e804455c7498e1b9967969dc5'
  file: contracts/token/ControlledToken.sol
  line: 58
  has: function controllerMint(address _user, uint256 _amount) external virtual override onlyController
  says: the controller can mint tokens to a user
  for:
  - what
- id: controller
  call: '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  fn: controller()(address)
  is: '0xA3f3a14F6417d8938cffEA705cE7841DC4E2C4Fa'
  says: the token's controller is 0xa3f3a14f
  for:
  - what
- id: controlled
  call: '0xa3f3a14f6417d8938cffea705ce7841dc4e2c4fa'
  fn: isControlled(address)(bool)
  args:
  - '0x2538e0724371611dcbce2e337ac5d44010c7b13f'
  is: 'true'
  says: the controller still reports this token as one it controls
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2538e072, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "316b9395c12264fe369cee2806598e35d8ec7124fd8627aa89712ee97e058a0c"
related: []
---

## What happens

This PoolTogether sponsorship token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no tokens exist at the block, though its controller can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xa274a5da3c2f5b6e804455c7498e1b9967969dc5#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xa274a5da3c2f5b6e804455c7498e1b9967969dc5#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of ControlledToken (0xa274a5da...). permit (ERC20PermitUpgradeable.sol, lines 48-71) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover (line 65) and requires signer == owner (line 66), then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it. approve (ERC20Upgradeable.sol, lines 140-143) sets the caller's own allowance without a signature, so the holder keeps the same act. Balances and allowances are only moved by holders, spenders with allowance, or the controller (controllerMint, controllerBurn, controllerBurnFrom, onlyController at line 85). At the block totalSupply is 0; the controller 0xa3f3...c4fa is a contract that still reports this token as controlled.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: the token's sources call ecrecover only through ECDSAUpgradeable (line 67) and never call isValidSignature.
- Ruled out: a rated issue: no fixed gas is given to the precompile (the library uses the ecrecover builtin with all gas), and no third party holds a permit that the contract checks later.
- Ruled out: unused code: this address is an initialized clone with its own name, symbol and controller.
- Ruled out: the 11 other clones of this code are separate rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
