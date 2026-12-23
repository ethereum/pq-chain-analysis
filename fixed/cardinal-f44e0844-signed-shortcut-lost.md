---
id: cardinal-f44e0844-signed-shortcut-lost
format: 2
title: Cardinal holders lose signed vote delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed delegation, and only by moving its account to real code; the direct
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  name: Cardinal
  code: verified
  code_url: https://etherscan.io/address/0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7#code
  proxy_of: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd08f7da05d717eb54fe6079ead7b54d8adee1743'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000020a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  says: the EIP-1967 implementation slot points to Cardinal at 0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7
  for:
  - evidence-3
  - what
- id: proxy-code
  code: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  is: contract
  bytes: 170
  says: the address is a 170-byte proxy contract
  for:
  - notes
- id: name
  call: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  fn: name()(string)
  is: Cardinal
  says: the proxy answers the token name Cardinal, so it is initialized
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  fn: symbol()(string)
  is: CRD
  says: the token symbol is CRD
  for:
  - notes
- id: owner
  call: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  fn: owner()(address)
  is: '0xd08f7da05d717eb54fe6079ead7b54d8adee1743'
  says: the owner is set to 0xd08f7da05d717eb54fe6079ead7b54d8adee1743
  for:
  - notes
- id: supply
  call: '0xf44e0844ed79ba73b43078d7446b4d58892037cc'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist at the block
  for:
  - evidence-3
  - what
- id: cardinal-erc721
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: contracts/Cardinal.sol
  line: 21
  has: ERC721Upgradeable,
  says: Cardinal inherits the ERC-721 token implementation
  for:
  - what
- id: cardinal-votes
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: contracts/Cardinal.sol
  line: 26
  has: ERC721VotesUpgradeable,
  says: Cardinal inherits the votes module that adds vote delegation
  for:
  - what
- id: voting-units
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/extensions/ERC721VotesUpgradeable.sol'
  lines:
  - 42
  - 44
  has: return balanceOf(account);
  says: each token an account holds is one voting unit
  for:
  - what
- id: sig-fn
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 166
  has: function delegateBySig(
  says: delegateBySig is the signed delegation entry point
  for:
  - notes
- id: sig-recover
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 177
  - 182
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA over the EIP-712 digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-digest
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 178
  has: DELEGATION_TYPEHASH, delegatee, nonce, expiry
  says: the signed digest covers the delegatee, nonce and expiry
  for:
  - notes
- id: sig-expiry
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 174
  has: if (block.timestamp > expiry) {
  says: delegateBySig reverts once block.timestamp passes the expiry argument
  for:
  - notes
- id: sig-nonce
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 183
  has: _useCheckedNonce(signer, nonce);
  says: delegateBySig consumes the signer's nonce
  for:
  - notes
- id: sig-delegate
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
- id: ecrecover
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reads the signer from the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: zero-revert
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0))
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: throw-error
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when recovery returns zero
  for:
  - action
  - justification
  - what
- id: direct-fn
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: address account = _msgSender();
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-set
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 192
  - 198
  has: $._delegatee[account] = delegatee;
  says: both paths set the account's delegatee and move its votes
  for:
  - notes
- id: selector-signed
  selector: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation runtime code exposes delegateBySig
  for:
  - what
- id: selector-direct
  selector: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  fn: delegate(address)
  says: the implementation runtime code exposes delegate
  for:
  - what
- id: no-1271
  bytecode: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  has: 20c13b0b
  absent: true
  says: the implementation runtime code has no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: upgrade-entry
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol'
  lines:
  - 92
  - 93
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall calls _authorizeUpgrade before upgrading
  for:
  - notes
- id: upgrade-owner
  source: '0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7'
  file: contracts/Cardinal.sol
  lines:
  - 123
  - 127
  has: onlyOwner
  says: Cardinal restricts upgrades to its owner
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
- who: r-f44e0844, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cardinal proxy at 0xf44e0844ed79ba73b43078d7446b4d58892037cc (EIP-1967 implementation 0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7)
    is an ERC-721 token whose delegateBySig recovers the signer with ECDSA and rejects a zero recovery, beside a
    direct delegate call; neither ERC-1271 selector is present. A holder whose account takes real code loses only
    the signed path, so this is INFORMATIONAL PQ-19 (liveness). Two tokens exist at the block and the owner can
    upgrade the proxy. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ECDSA and delegates votes, delegate is the direct path, no ERC-1271 selector exists, and the proxy is initialized with two tokens; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "88895b1d909a7af4894c0703a020a1fac3329b61192fb8d4268211414c4ad974"
related: []
---

## What happens

Cardinal is an ERC-721 token whose holders delegate their votes by ECDSA signature or by calling delegate directly. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and the direct call stays open. Two tokens exist at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7#code) recovers the signer with ECDSA and delegates that account's votes; delegate needs no signature.
- The implementation code has no ERC-1271 signature check ([code](https://etherscan.io/address/0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7#code)).
- The proxy is initialized and has two tokens at the block ([contract](https://etherscan.io/address/0xf44e0844ed79ba73b43078d7446b4d58892037cc#code)).

## Reviewer notes

### Mechanism

Cardinal (implementation 0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7) runs behind the EIP-1967 proxy 0xf44e0844ed79ba73b43078d7446b4d58892037cc. It inherits ERC721VotesUpgradeable, so each token an account holds is one voting unit (ERC721VotesUpgradeable.sol 42-44). delegateBySig (VotesUpgradeable.sol 166-185) checks block.timestamp against the signed expiry (174), recovers signer with ECDSA.recover over the EIP-712 digest of (delegatee, nonce, expiry) (177-182), consumes the signer's nonce (183) and calls _delegate(signer, delegatee) (184). ECDSA.recover calls the ecrecover precompile (ECDSA.sol 148); a zero recovery becomes InvalidSignature (149-150) and recover reverts with ECDSAInvalidSignature (173). _delegate sets the account's delegatee and moves its balance as votes (VotesUpgradeable.sol 192-198). delegate(delegatee) (158-161) does the same for msg.sender with no signature. Its guards are the expiry, the per-signer nonce and ECDSA's s-value check; no pause, role check, cap or ERC-1271 branch stands on the path (neither selector is in the runtime code). Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig reverts for that signer while an EIP-7702 delegation still recovers; the direct delegate call stays open. The proxy is initialized (name Cardinal, owner 0xd08f7da05d717eb54fe6079ead7b54d8adee1743) with two tokens at the block; the owner can upgrade the implementation (Cardinal.sol 123-127, UUPSUpgradeable.sol 92-93).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: the source's only recovery is ECDSA.recover in delegateBySig, and neither isValidSignature selector is in the implementation bytecode.
- Ruled out: another signed function left out: ecrecover appears only at ECDSA.sol line 148 in the verified source; EIP712Upgradeable mentions recover only in comments.
- Ruled out: a gas amount fixed in the code: ecrecover is called from Solidity with all gas and the dossier lists no replay, so nothing fails here with nobody migrating.
- Ruled out: a signature another party already holds and the contract re-checks later: delegateBySig uses the recovery in the same call.
- Ruled out: a stored signer key: the recovered address is the account whose own votes are delegated, not a stored key, and the direct delegate call stays open.
- Ruled out: not-affected because unused: the proxy is initialized and two tokens exist at the block.
- Ruled out: another address or copy: the dossier lists no copies; this address is the proxy users call, with the implementation 0x20a60dab9d5473c1a9d253c57f5d1a9f548b4ff7 behind it.
- Ruled out: holdings: the tool reads 0 ETH and no priced tokens at the block; the card makes no claim that the address holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
