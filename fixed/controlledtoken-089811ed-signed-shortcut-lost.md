---
id: controlledtoken-089811ed-signed-shortcut-lost
format: 2
title: PoolTogether SSPOOL holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x089811ed7da2e09ae29f99518004b5c388165b7c'
  name: ControlledToken
  project: pooltogether
  code: verified
  code_url: https://etherscan.io/address/0x4af653202648e5e4a0d66d0224b1f8546dcdd246#code
  proxy_of: '0x4af653202648e5e4a0d66d0224b1f8546dcdd246'
  copies: 37
  family: 5cccc11ab4942522622f7b91929cf916
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0x4af653202648e5e4a0d66d0224b1f8546dcdd246'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 65
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4af653202648e5e4a0d66d0224b1f8546dcdd246'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4af653202648e5e4a0d66d0224b1f8546dcdd246'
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
- id: team
  source: '0x4af653202648e5e4a0d66d0224b1f8546dcdd246'
  file: contracts/token/ControlledToken.sol
  line: 33
  has: __ERC20Permit_init("PoolTogether ControlledToken");
  says: the verified source names PoolTogether as the token's signing domain
  for:
  - project
  - what
- id: symbol
  call: '0x089811ed7da2e09ae29f99518004b5c388165b7c'
  fn: symbol()(string)
  args: []
  is: SSPOOL
  says: the clone is initialized with its own symbol
  for:
  - what
- id: controller
  call: '0x089811ed7da2e09ae29f99518004b5c388165b7c'
  fn: controller()(address)
  args: []
  is: '0x396b4489da692788e327e2e4b2b0459a5ef26791'
  says: the clone is initialized with a controller
  for:
  - notes
- id: controller-code
  code: '0x396b4489da692788e327e2e4b2b0459a5ef26791'
  is: contract
  bytes: 45
  says: the controller is a contract (a 45-byte clone) at the block
  for:
  - notes
- id: supply
  call: '0x089811ed7da2e09ae29f99518004b5c388165b7c'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block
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
- who: r-089811ed, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PoolTogether ControlledToken clone (SSPOOL): permit accepts only an ECDSA signature recovering to
    the named owner, beside direct approve and increaseAllowance: PQ-19, INFORMATIONAL. Zero supply at the block;
    its controller contract could mint later. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:65-66); approve sets the caller's allowance unsigned (ERC20Upgradeable.sol:140-141); supply 0 read"
  claims: "14700a11a0dc4656a2c8301c7a6df8eac004f081661b8f25edd16d6320170b2e"
related: []
---

## What happens

This PoolTogether pool token (SSPOOL) lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token has no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4af653202648e5e4a0d66d0224b1f8546dcdd246#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x4af653202648e5e4a0d66d0224b1f8546dcdd246#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the ControlledToken code. permit (ERC20PermitUpgradeable, lines 48-70) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA (line 65), requires it to equal the owner argument (line 66), bumps the nonce and sets the allowance. Under EIP-8151 an owner whose account holds real code recovers nothing, so its permits revert. approve (ERC20Upgradeable, line 141) sets the same allowance for msg.sender without a signature, so the act stays open by a direct call. The clone is initialized: symbol SSPOOL, controller set to a contract (a 45-byte clone), domain name 'PoolTogether ControlledToken'. totalSupply is 0 at the block, so no holder exists today; the controller can mint later.

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 48-70).
- Ruled out: an unused implementation: this clone is initialized with its own symbol (SSPOOL) and a controller that is a contract at the block.
- Ruled out: an upgrade path: the address is a clone fixed to its target, and the target has no DELEGATECALL or upgrade selector (tool facts).
- Ruled out: a break by itself under EIP-8151: permit forwards all gas to the recovery; no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
