---
id: koresovereigncoin-36f1f93c-signed-shortcut-lost
format: 2
title: KoreSovereign holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit once its account takes real code; approve from its own account stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  name: KoreSovereignCoin
  code: verified
  code_url: https://etherscan.io/address/0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf#code
  copies: 2
  family: 3ab61c69aef8932639e2a801e529de3f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts run real code.
evidence_level: source
checks:
- id: recover
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner before the allowance is set
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: totalSupply()(uint256)
  is: '0'
  says: no KSOV tokens are in circulation at the block
  for:
  - what
- id: reserves
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: reserveCount()(uint256)
  is: '0'
  says: no reserve is registered, so nothing can be minted until the treasury role adds one
  for:
  - what
- id: paused
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: pause-hook
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: contracts/tokens/KoreSovereignCoin.sol
  line: 120
  has: function _beforeTokenTransfer(address from, address to, uint256 value) internal override whenNotPaused {
  says: the pause guard sits on the transfer hook
  for:
  - notes
- id: register-role
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: contracts/tokens/KoreSovereignCoin.sol
  line: 68
  has: function registerReserve(bytes32 reserveId, string calldata name, uint256 cap) external onlyRole(TREASURY_ROLE)
    {
  says: registerReserve needs TREASURY_ROLE
  for:
  - notes
- id: mint-role
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: contracts/tokens/KoreSovereignCoin.sol
  line: 97
  has: function mintFromReserve(bytes32 reserveId, address to, uint256 amount) external onlyRole(SOVEREIGN_ISSUER)
    {
  says: mintFromReserve needs SOVEREIGN_ISSUER
  for:
  - notes
- id: treasury-holder
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe1dcbdb91df27212a29bc27177c840cf2f819ecf2187432e1fac86c2dd5dfca9'
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: 'true'
  says: the deployer holds TREASURY_ROLE at the block
  for:
  - notes
- id: issuer-holder
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3dc0201defca99247314da84b9abe93587c64072c87692229b8c2e9b6ec97a3c'
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: 'true'
  says: the deployer holds SOVEREIGN_ISSUER at the block
  for:
  - notes
- id: issuer-eoa
  code: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: empty
  says: the role holder is an account with no code
  for:
  - notes
- id: mint-unknown
  call: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  fn: mintFromReserve(bytes32,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  - '1'
  from: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  reverts_with: '0xb70deb32'
  says: a mint by the issuer for a reserve that is not registered reverts with UnknownReserve
  for:
  - notes
- id: no-proxy
  storage: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: builtin
  source: '0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-36f1f93c1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:64-67), approve stays open (ERC20.sol:136-139); supply 0, no reserve, deployer EOA can mint later: stated"
  claims: "631ebdf0cbaf205f3e0c99cfe2e247173e9f08aed6864d83b29340b54af86b40"
related: []
---

## What happens

KoreSovereign (KSOV) lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. No tokens are issued and no reserve is registered.

## Evidence

- [permit](https://etherscan.io/address/0x36f1f93ce5335e104f86b8fbf59169c13b6dfbbf#code) recovers the signer with ECDSA and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

KoreSovereignCoin inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 49-68) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 139) and requires signer == owner before _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for it. ERC20.approve (lines 136-140) sets the same allowance for msg.sender with no signature. The pause modifier sits on _beforeTokenTransfer (line 120), and the token is not paused at the block. At the block totalSupply is 0 and reserveCount is 0, and a mint from the issuer for an unregistered reserve reverts with UnknownReserve: nothing has been minted, so no holder relies on permit yet. The deployer 0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4, an account with no code, holds TREASURY_ROLE, which registers reserves (line 68), and SOVEREIGN_ISSUER, which mints from them (line 97), so it can register a reserve and mint later.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 49-68).
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 139), not a call with a gas amount set in the code.
- Ruled out: a rated rechecked signature: a permit sets an allowance at once, and no signature held by another party is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
