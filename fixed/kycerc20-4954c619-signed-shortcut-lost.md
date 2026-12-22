---
id: kycerc20-4954c619-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this wrapped token's permit
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit but can still call approve; nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  name: KycERC20
  code: verified
  code_url: https://etherscan.io/address/0x4954c61984180868495d1a7fb193b05a2cbd9de3#code
  copies: 2
  family: 4c5f6b608dbb11065c76aa1393e6527e
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the owner, whose allowance is then set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - action
  - what
- id: underlying
  call: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  fn: underlying()(address)
  is: '0xCA30c93B02514f86d5C86a6e375E3A330B435Fb5'
  says: the token wraps the token at 0xca30c93b02514f86d5c86a6e375e3a330b435fb5
  for:
  - what
- id: deposit
  source: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Wrapper.sol'
  lines:
  - 47
  - 51
  has: _mint(account, amount);
  says: depositors' underlying tokens are held against wrapped tokens minted to them
  for:
  - whose
- id: supply
  call: '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapped tokens exist at the block
  for:
  - evidence-3
  - what
- id: held
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4954c61984180868495d1a7fb193b05a2cbd9de3'
  is: '0'
  says: the contract holds none of the underlying token
  for:
  - what
- id: usym
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: symbol()(string)
  is: bIB01
  says: the underlying token's symbol is bIB01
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
- who: r-4954c619, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KycERC20: permit is ECDSA-only and a direct approve sets the holder''s own allowance. Idle (supply
    0) but not retired: the underlying bIB01 is live and anyone can wrap. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner (ERC20Permit.sol:64-67) and approve sets _msgSender()'s allowance (ERC20.sol:136-138); KycERC20 overrides neither; supply 0 on node"
  claims: "0473144485a27ec3d327bce40b8742fcd43820c0375c92edb0c95d7adebe2b15"
related: []
---

## What happens

This wrapped bIB01 token sets an allowance from an ECDSA-signed permit, and a holder can also call approve directly. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. It is idle: no wrapped tokens exist and it holds no bIB01.

## Evidence

- [permit](https://etherscan.io/address/0x4954c61984180868495d1a7fb193b05a2cbd9de3#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0x4954c61984180868495d1a7fb193b05a2cbd9de3#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x4954c61984180868495d1a7fb193b05a2cbd9de3#code) has a total supply of zero.

## Reviewer notes

### Mechanism

KycERC20 inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 49-67) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then sets the allowance. ECDSA.recover reverts on a zero result, so under EIP-8151 a permit signed by an account with real code reverts; an account with an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 136-140) sets the allowance of _msgSender(), which is msg.sender unless the caller is the immutable trusted forwarder; KycERC20 does not override approve, so a holder calling from its own account keeps the same act. The token wraps IB01 (underlying()) 1:1 through depositFor and withdrawTo. At the block the total supply is zero and the contract holds no IB01.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature checked later after another party relied on it: permit checks the signature in the same call that sets the allowance.
- Ruled out: a gas amount fixed on the way to the recovery: permit calls ECDSA.recover, which forwards all gas.
- Ruled out: relayed calls: the contract recovers no signature for them; it trusts the address the trusted forwarder appends (ERC2771Context.sol, lines 24-32), and the forwarder's own check is outside this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
