---
id: membership-049251da-signed-shortcut-lost
format: 2
title: Members whose accounts take real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a member who moves to real code, and a direct delegate call still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x049251da2dfad845268fc4473596adf5dfa55664'
  name: Membership
  code: verified
  code_url: https://etherscan.io/address/0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7#code
  proxy_of: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  copies: 6
  family: c4d3a5c693e1de687043a85a8900e56c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell members whose accounts take real code to delegate their vote by a direct delegate call, not by signature.
evidence_level: source
checks:
- id: sig
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 118
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer from an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigfn
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 109
  - 125
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
- id: expiry
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 117
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the signature's own expiry is a guard
  for:
  - evidence-1
- id: nonce
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 124
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: the signer's nonce is consumed
  for:
  - evidence-1
- id: twin
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 101
  - 103
  has: _delegate(account, delegatee);
  says: delegate(address) does the same delegation for msg.sender by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - what
- id: units
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/extensions/draft-ERC721VotesUpgradeable.sol'
  line: 44
  has: return balanceOf(account);
  says: each token held is one vote
  for:
  - what
- id: mint
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: contracts/Membership.sol
  line: 51
  has: require(!isMember[to], "Member already created");
  says: a member gets one token
  for:
  - what
- id: upgrade
  source: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  file: contracts/Membership.sol
  line: 103
  has: function _authorizeUpgrade(address) internal view override onlyDao {}
  says: only the dao address can upgrade the code
  for:
  - notes
- id: proxysrc
  source: '0x049251da2dfad845268fc4473596adf5dfa55664'
  file: '@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol'
  line: 30
  has: return ERC1967Upgrade._getImplementation();
  says: this address is an ERC1967 proxy that runs the code its implementation slot names
  for:
  - evidence-2
- id: no1271
  bytecode: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  has: 2c4d74fc
  absent: true
  says: nor the one-bit-shifted form of the ERC-1271 selector
  for:
  - what
- id: implslot
  storage: '0x049251da2dfad845268fc4473596adf5dfa55664'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fbc0d2df1300afa0c2c4b7a44540a538fa322ed7'
  says: the proxy runs the Membership implementation at the block
  for:
  - evidence-2
- id: proxycode
  code: '0x049251da2dfad845268fc4473596adf5dfa55664'
  is: contract
  says: the proxy has code at the block
  for:
  - evidence-2
- id: dao
  call: '0x049251da2dfad845268fc4473596adf5dfa55664'
  fn: dao()(address)
  is: '0x65d9dce0175c53c57e13cdd0ddf19e5eb3e2bcd4'
  says: 'the proxy was initialized: its dao (the only upgrader and minter) is set'
  for:
  - evidence-2
- id: daocode
  code: '0x65d9dce0175c53c57e13cdd0ddf19e5eb3e2bcd4'
  is: contract
  says: the dao is a contract, not a key
  for:
  - evidence-2
- id: supply
  call: '0x049251da2dfad845268fc4473596adf5dfa55664'
  fn: totalSupply()(uint256)
  is: '1'
  says: one member has been minted at this address
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-049251da, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC1967 proxy running Membership (one member): delegateBySig recovers with ECDSA only, delegate
    the twin, live; upgrades go through dao, a contract. PQ-19 migration notice, INFORMATIONAL (was LOW), impact
    liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA, delegate is the twin; implementation slot, dao set, one member minted, so live; no ERC-1271 selector"
  claims: "432fc81cc3bbb9eee0cb07c9dfe712bdf021f6e45cef072275feeb59962a7fc5"
related: []
---

## What happens

This membership NFT gives each member one vote, which the member delegates by a direct call or by an ECDSA signature. A member whose account takes real code can no longer delegate by signature; the direct call keeps working, and so does an EIP-7702 delegation.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7#code) recovers the signer with ECDSA, checking only expiry and nonce; delegate does the same by a direct call.
- [This proxy](https://etherscan.io/address/0x049251da2dfad845268fc4473596adf5dfa55664#readProxyContract) runs that code at the block, with a DAO set and one member minted: the signed path is live.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy (ERC1967Proxy.sol line 30 reads the EIP-1967 slot) whose implementation slot points to Membership. Membership (contracts/Membership.sol) is an ERC721VotesUpgradeable: one vote per token (draft-ERC721VotesUpgradeable.sol line 44), tokens minted one per address by the DAO (createMember, lines 49-58) and not transferable (lines 84-86). The only signature recovery is delegateBySig (VotesUpgradeable.sol lines 109-126): it requires block.timestamp <= expiry (117), recovers the signer with ECDSAUpgradeable.recover (118, plain ecrecover at ECDSAUpgradeable.sol 157), consumes the signer's nonce (124) and delegates the signer's votes (125). delegate(address) (lines 101-104) does the same act for msg.sender. No pause, phase or cap sits on either path. The dao, a contract at 0x65d9dce0175c53c57e13cdd0ddf19e5eb3e2bcd4, can upgrade the code (_authorizeUpgrade onlyDao, Membership.sol line 103). At the block one member exists, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path: the implementation has neither 0x1626ba7e nor its one-bit-shifted form 0x2c4d74fc in its runtime code, and the library is ECDSA only.
- Ruled out: Not an implementation used only behind proxies: this address is itself the proxy users call (EIP-1967 slot read); the Membership implementation lives at 0xfbc0d2df1300afa0c2c4b7a44540a538fa322ed7. Other proxies running the same Membership code each get their own card.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: PQ-16 or PQ-21: a member keeps the same act (delegate) by a direct call, so the loss is only the signed shortcut.
- Ruled out: Another signed act: tokens cannot be transferred (Membership.sol lines 84-86) and the ERC721 has no permit; delegateBySig is the only recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
