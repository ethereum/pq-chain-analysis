---
id: loantoken-b983e014-signed-shortcut-lost
format: 2
title: Fulcrum ETH iToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  name: LoanToken
  code: verified
  code_url: https://etherscan.io/address/0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893#code
  proxy_of: '0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  copies: 2
  family: df5cb3198451a58d36eadde5517c84f5
  upgradeable: 'yes'
  admin: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell iToken holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: name
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: name()(string)
  is: Fulcrum ETH iToken
  says: the token's name() is Fulcrum ETH iToken
  for:
  - what
- id: target-slot
  storage: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  slot: '0x14'
  is: '0x000000000000000000000000c16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  says: slot 0x14 (target_) holds the logic contract 0xc16f0f6c
  for:
  - proxy_of
  - what
- id: fallback
  source: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  file: LoanToken.sol
  line: 635
  has: delegatecall(gas, target, add(data, 0x20), mload(data), 0, 0)
  says: the fallback delegatecalls every other call to target_
  for:
  - proxy_of
- id: settarget
  source: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  file: LoanToken.sol
  lines:
  - 645
  - 651
  has: onlyOwner
  says: setTarget, callable only by the owner, replaces the logic contract
  for:
  - upgradeable
  - what
- id: owner
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: owner()(address)
  is: '0xfedC4dD5247B93feb41e899A09C44cFaBec29Cbc'
  says: the owner is 0xfedc4dd5
  for:
  - upgradeable
  - what
- id: tl-admin
  call: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  fn: admin()(address)
  is: '0x9B43a385E08EE3e4b402D4312dABD11296d09E93'
  says: the owner is a timelock whose admin is 0x9b43a385
  for:
  - what
- id: tl-delay
  call: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  fn: delay()(uint256)
  is: 172800
  says: the timelock's delay is 172,800 seconds
  for:
  - what
- id: threshold
  call: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  fn: getThreshold()(uint256)
  is: 2
  says: the timelock's admin is a Safe with threshold 2
  for:
  - what
- id: owners
  call: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  fn: getOwners()(address[])
  is:
  - '0x11B2bfC6e56Dc31ab707f86438BB329aA4af0828'
  - '0x4D89f789087b822394eFB5b0b3762B2491B3ef2f'
  - '0x70FC4dFc27f243789d07134Be3CA31306fD2C6B6'
  - '0xE0a953F4fB4214eC5EA3a31f984C8a1c9CC4d706'
  says: the Safe has four owners
  for:
  - what
- id: permit-src
  source: '0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  file: LoanTokenLogicStandard.sol
  line: 951
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    public {
  says: permit is public with no pausable modifier
  for:
  - what
- id: ecdsa
  source: '0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  file: LoanTokenLogicStandard.sol
  line: 960
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  file: LoanTokenLogicStandard.sol
  line: 961
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "OOKI: INVALID_SIGNATURE");'
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893'
  file: AdvancedToken.sol
  lines:
  - 56
  - 58
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: domain
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xce3c1d61159f4eefe1b3bce2f7e5ef6ae2dc0a5fba0ef90e6ebb662294bc8901'
  says: the domain separator is set
  for:
  - what
- id: permit-ok
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0xf4e3a67708293abc92046b6212f156cd77164a3cab2e03bac598419607a80908'
  - '0x41d70cd7b0558757f4561597a059fd9f47077057f337f270f26a63e6bba69f98'
  is: []
  says: 'a throwaway key''s valid permit for its own account runs without revert: the path is live'
  for:
  - action
  - what
- id: stub
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x3ff3024841663dc81df64031f9844e8dda6090cf8a3c892d2b87c1647ac74564'
  - '0x2fa94931e62fd15c81cd078cff84465195508e8c54a58b6223eed5f67f0f1c47'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'OOKI: INVALID_SIGNATURE'
  says: 'an owner whose code answers valid to ERC-1271 is refused for another key''s signature: its account is never
    asked'
  for:
  - evidence-1
  - justification
  - what
- id: stub-valid
  call: '0x5555555555555555555555555555555555555555'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub account's code answers the ERC-1271 magic value to any signature
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xb983e01458529665007ff7e0cddecdb74b967eb6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x9B43a385E08EE3e4b402D4312dABD11296d09E93'
  is: true
  says: an account with real code (a Safe) calls approve directly and gets true
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b983e014, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; proxy target and owner-only
    setTarget backed by checks; card uses the on-chain name. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover only and requires owner (LoanTokenLogicStandard.sol:960-961), stub owner refused, valid permit runs at the block, approve from a Safe returns true"
  claims: "2b5656ec0e247af277fa623a0848cd9b1efcda57f0dee38a4be8f40c784908cb"
related: []
---

## What happens

Fulcrum ETH iToken holders approve spenders by ECDSA-signed permit or by calling approve. Permit is live at the block, with no pause guard. A holder whose account takes real code loses it; an EIP-7702 delegation keeps it. Its owner, a timelock run by a 2-of-4 Safe, can switch the token's logic.

## Evidence

- [permit](https://etherscan.io/address/0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893#code) recovers the signer with ecrecover and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xc16f0f6c93fa54d8434cdcef05bfc5611c0ab893#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address runs LoanToken, whose fallback delegatecalls target_ (storage slot 0x14), which holds LoanTokenLogicWeth at 0xc16f0f6c. permit (LoanTokenLogicStandard.sol line 951) checks the deadline, builds the EIP-712 digest from the stored DOMAIN_SEPARATOR (set at the block) and nonces[owner], recovers with ecrecover (line 960) and requires the result to be non-zero and equal to owner (line 961), then calls _approve. permit has no pausable modifier. A throwaway key's valid permit for its own account runs without revert at the block. An owner whose code answers the ERC-1271 magic value to any signature is refused with OOKI: INVALID_SIGNATURE. approve (AdvancedToken.sol line 56) sets the allowance for msg.sender; called from the Safe, an account with real code, it returns true. setTarget (LoanToken.sol lines 645-651) is onlyOwner; owner() is a timelock whose admin is a Safe with threshold 2 and four owners, and whose delay is 172,800 seconds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit recovers with ecrecover only (lines 960-961), and a stub owner that answers valid is refused (stub, stub-valid).
- Ruled out: a guard that closes permit: permit has no pausable modifier (line 951), DOMAIN_SEPARATOR is set, and a valid permit runs at the block (permit-ok).
- Ruled out: a fixed gas amount: permit uses Solidity's ecrecover, which forwards all gas (line 960).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
