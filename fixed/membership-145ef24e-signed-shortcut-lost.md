---
id: membership-145ef24e-signed-shortcut-lost
format: 2
title: Membership holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  name: Membership
  code: verified
  code_url: https://etherscan.io/address/0xd8a4f6549034dd1b4e39ddae41d45adf680accf3#code
  proxy_of: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  copies: 3
  family: 441e30f6e38cde8994b434ec8d293a0f
  upgradeable: 'yes'
  admin: '0xb1ce952f303caadc416072892862984c32a8da14'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  says: the proxy's implementation slot holds the verified Membership contract
  for:
  - notes
- id: dao
  call: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  fn: dao()(address)
  is: '0xb1ce952f303caadc416072892862984c32a8da14'
  says: the contract's dao is 0xb1ce952f303caadc416072892862984c32a8da14
  for:
  - admin
- id: dao-source
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: contracts/Membership.sol
  line: 116
  has: function _authorizeUpgrade(address) internal view override onlyDao {}
  says: only the dao can authorise an upgrade
  for:
  - notes
- id: dao-code
  code: '0xb1ce952f303caadc416072892862984c32a8da14'
  is: contract
  says: the dao is a contract account at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  fn: delegate(address)
  says: the implementation code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 109
  has: function delegateBySig(
  says: delegateBySig is defined in VotesUpgradeable
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 118
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 125
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
- id: bysig-guards
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 117
  - 124
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: delegateBySig checks only the signer's expiry and nonce
  for:
  - notes
- id: ecdsa-ecrecover
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable recovers the signer through the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) {
  says: a recovery that returns no address is rejected as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 174
  - 177
  has: _throwError(error);
  says: ECDSAUpgradeable.recover reverts when recovery returns no address
  for:
  - justification
  - what
- id: delegate-body
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 101
  - 104
  has: address account = _msgSender();
  says: delegate delegates the caller's own votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: voting-units
  source: '0xd8a4f6549034dd1b4e39ddae41d45adf680accf3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/extensions/draft-ERC721VotesUpgradeable.sol'
  lines:
  - 43
  - 45
  has: return balanceOf(account);
  says: a holder's voting units are its token balance
  for:
  - what
- id: supply
  call: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  fn: totalSupply()(uint256)
  is: 2
  says: the contract has two membership tokens at the block
  for:
  - what
- id: bysig-live
  call: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b7cf53767a8bf2cad39737baf98a13af78712e85fc39fc084ca188c80bc92a516588c4c10111aa8858bb1bce4ed98e3e5a429ebadb3781be56f28defd991ad255'
  is: 0x
  says: a valid ECDSA signature delegates votes through delegateBySig at the block
  for:
  - what
- id: direct-member
  call: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  data: '0x5c19a95c000000000000000000000000b0a7e273124d136686acca2ea7a67c90210ac772'
  from: '0xbf7bcf1c05b3e49ee042f6c7559bf78aa2317599'
  is: 0x
  says: a direct delegate call from a current member succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: direct-code
  call: '0x145ef24e0bfabd6a4caa7357f72797338a44fddb'
  data: '0x5c19a95c000000000000000000000000b0a7e273124d136686acca2ea7a67c90210ac772'
  from: '0xb1ce952f303caadc416072892862984c32a8da14'
  is: 0x
  says: a direct delegate call from a contract account succeeds at the block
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
- who: r-145ef24e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Membership proxy (implementation 0xd8a4...ccf3) delegateBySig recovers
    with ECDSA and has no ERC-1271 branch; direct delegate stays open; totalSupply 2, both owners delegate to themselves;
    dao() 0xB1CE...da14 is sole upgrade authority'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the Membership implementation delegateBySig recovers with ECDSA and delegates without any ERC-1271 branch, direct delegate works, and the proxy has supply 2 with both owners self-delegated. All 21 checks pass."
  claims: "7552bb9da7a7df902da059a9647c1a6afea8f37ef68ed5690cffb33a0ee60b1e"
related: []
---

## What happens

The Membership NFT lets a holder delegate its votes with an ECDSA-signed delegateBySig call or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xd8a4f6549034dd1b4e39ddae41d45adf680accf3#code) recovers the signer with ECDSA and delegates its votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xd8a4f6549034dd1b4e39ddae41d45adf680accf3#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy 0x145ef24e0bfabd6a4caa7357f72797338a44fddb runs the verified Membership contract at 0xd8a4f6549034dd1b4e39ddae41d45adf680accf3; UUPS upgrades are authorised only by dao (contracts/Membership.sol line 116), which is 0xb1ce952f303caadc416072892862984c32a8da14 at the block. Membership inherits ERC721VotesUpgradeable, which exposes delegate(address) and delegateBySig(...). delegate (VotesUpgradeable.sol lines 101-104) delegates _msgSender()'s votes directly. delegateBySig (lines 109-126) requires block.timestamp <= expiry (line 117), recovers the signer from the EIP-712 Delegation digest with ECDSAUpgradeable.recover (line 118), requires nonce == _useNonce(signer) (line 124) and calls _delegate(signer, delegatee) (line 125). ECDSAUpgradeable.tryRecover calls ecrecover (ECDSAUpgradeable.sol line 157) and returns InvalidSignature when the result is address(0) (lines 158-160), so recover reverts through _throwError (line 176). Nothing calls the signer's account: neither ERC-1271 selector is in the implementation bytecode. Under EIP-8151 ecrecover returns nothing for an account with real code, so a holder whose account takes real code cannot use delegateBySig; an EIP-7702 delegation still recovers, and the direct delegate call stays open. Voting units are the holder's token balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for accounts with code: neither isValidSignature selector is in the implementation bytecode, and delegateBySig has no branch that asks the signer's account.
- Ruled out: another signed function left out: the only recovery in the implementation source is delegateBySig in VotesUpgradeable.sol line 118; Membership.sol adds no signature check.
- Ruled out: locked funds or a right with no direct path: delegate (VotesUpgradeable.sol lines 101-104) delegates the caller's own votes; eth_call of delegate(delegatee) from a current member and from the dao succeeds at the block.
- Ruled out: a closed path: delegateBySig's only guards are the signer's own expiry and nonce (lines 117 and 124); there is no pause, cap or global window, and a fresh ECDSA signature succeeds in eth_call at the block.
- Ruled out: not in use: totalSupply() at the proxy is 2 at the block, with tokens 1 and 2 owned.
- Ruled out: a stored or fixed signer key: the recovered address is the account whose own votes are delegated, not compared with a stored key, and direct delegate sits beside it.
- Ruled out: other copies: the row records 3 addresses running this code; this proxy is in use here (two members), so the card describes this address alone.
- Ruled out: a break with nobody migrating: the recovery uses all remaining gas through OpenZeppelin ECDSA; no replay of this address is in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
