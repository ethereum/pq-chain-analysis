---
id: strsrp1votes-1517780c-signed-shortcut-lost
format: 2
title: Stakers whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for holders who move to real code; they can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1517780cbb53f3d9f4e20f2d021f10f404885e12'
  name: StRSRP1Votes
  code: verified
  code_url: https://etherscan.io/address/0x30b29539b5302ebce52479275dfc9dfabb66a047#code
  proxy_of: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  copies: 7
  family: be6ec34163ab0d21e72159439452952b
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell stakers to call delegate directly once their accounts take real code; delegateBySig stops working for
  them.
evidence_level: source
checks:
- id: proxy-ctor
  source: '0x1517780cbb53f3d9f4e20f2d021f10f404885e12'
  file: ERC1967Proxy.sol
  lines:
  - 554
  - 555
  has: _upgradeToAndCall(_logic, _data, false);
  says: the address is an ERC-1967 proxy that delegates to the implementation in its slot
  for:
  - evidence-2
- id: dbs-fn
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 118
  has: function delegateBySig(
  says: delegateBySig is the signed delegation entry point
  for:
  - evidence-1
  - what
- id: dbs-nomod
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 125
  has: ) public {
  says: delegateBySig is public with no pause or freeze modifier
  for:
  - what
- id: dbs-expiry
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 126
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: the only time guard is the signer's own expiry
  for:
  - what
- id: dbs-recover
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 127
  has: address signer = ECDSAUpgradeable.recover(
  says: the delegator is recovered with ECDSA; no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-nonce
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 133
  has: 'require(nonce == _useDelegationNonce(signer), "ERC20Votes: invalid nonce");'
  says: a per-signer nonce must match; the signer's own counter
  for:
  - what
- id: dbs-delegate
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  line: 134
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: twin
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 114
  - 116
  has: _delegate(_msgSender(), delegatee);
  says: delegate does the same act for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile, whose answer EIP-8151 changes
  for:
  - what
- id: permit-lib
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/StRSR.sol
  line: 783
  has: PermitLib.requireSignature(owner, _hashTypedDataV4(structHash), v, r, s);
  says: permit checks the owner through PermitLib
  for:
  - notes
- id: permit-1271
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/libraries/Permit.sol
  lines:
  - 17
  - 19
  has: IERC1271Upgradeable(owner).isValidSignature(hash, abi.encodePacked(r, s, v)) ==
  says: an owner with code is asked through ERC-1271, so permit is not lost
  for:
  - notes
- id: impl-lock
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/mixins/Component.sol
  line: 25
  has: constructor() initializer {}
  says: the implementation is initialized in its constructor
  for:
  - notes
- id: upgrade-auth
  source: '0x30b29539b5302ebce52479275dfc9dfabb66a047'
  file: contracts/p1/mixins/Component.sol
  lines:
  - 51
  - 57
  has: require(main.hasRole(OWNER, _msgSender()), "governance only");
  says: upgrades need Main's OWNER role
  for:
  - notes
- id: impl-slot
  storage: '0x1517780cbb53f3d9f4e20f2d021f10f404885e12'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000030b29539b5302ebce52479275dfc9dfabb66a047'
  says: the proxy runs the cited implementation
  for:
  - evidence-2
  - what
- id: main
  call: '0x1517780cbb53f3d9f4e20f2d021f10f404885e12'
  fn: main()(address)
  is: '0xdae67e63783d28c2ab28b88f02a6213295038cbd'
  says: the proxy is initialized (init requires a nonzero main); this Main governs upgrades
  for:
  - evidence-2
  - what
- id: supply
  call: '0x1517780cbb53f3d9f4e20f2d021f10f404885e12'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: stake is outstanding at the block, so a delegation moves votes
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
- who: r-1517780c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StRSR proxy (StRSRP1Votes), initialized with stake: delegateBySig ECDSA-only beside delegate,
    live; its permit asks ERC-1271. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA and delegates for the signer, delegate direct; impl slot, main() and supply read at the proxy"
  claims: "910828dd795dfbb55c2f88c1c1373ea37f9b359b5a114f45f699aa8987962ce3"
related: []
---

## What happens

This staking token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. Signed delegation has no pause check and is open at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x30b29539b5302ebce52479275dfc9dfabb66a047#code) recovers the signer with ECDSA only and delegates for it; delegate does the same for the caller.
- The [proxy](https://etherscan.io/address/0x1517780cbb53f3d9f4e20f2d021f10f404885e12#code) runs this code, is initialized and has stake outstanding, so a delegation moves votes.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation is StRSRP1Votes. delegateBySig (StRSRVotes.sol 118-135) checks the signer's own expiry (126), recovers the signer of the EIP-712 Delegation message with ECDSAUpgradeable.recover (127; ecrecover at ECDSAUpgradeable.sol 157), requires the signer's delegation nonce (133; StRSR.sol 807-811) and calls _delegate(signer, delegatee) (134). The function has no modifier (125) and _delegate (156-164) has no flag, cap or window. delegate (114-116) does the same act for msg.sender. Under EIP-8151 a holder with real code recovers nothing, recover reverts, and only delegate remains; an EIP-7702 delegation still recovers. Upgrades need Main's OWNER role (Component.sol 51-57). At the block the proxy is initialized and its total supply is nonzero.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path in delegateBySig: none (StRSRVotes.sol 118-135).
- Ruled out: permit as the lost shortcut: PermitLib asks an owner with code through ERC-1271 and does not recover (Permit.sol 17-22; StRSR.sol 783).
- Ruled out: a fixed gas amount: the library uses Solidity ecrecover with all gas (ECDSAUpgradeable.sol 157).
- Ruled out: an unused implementation: this address is the proxy users call; the implementation locks itself in its constructor (Component.sol 25).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
