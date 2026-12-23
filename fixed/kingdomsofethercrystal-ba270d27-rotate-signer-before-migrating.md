---
id: kingdomsofethercrystal-ba270d27-rotate-signer-before-migrating
format: 2
title: 'KingdomsOfEtherCrystal: no signer is set at the block'
status: confirmed
severity: INFORMATIONAL
justification: "No signer is set, so no signed mint completes. A signer the owner sets later can be replaced before it takes real code."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba270d27a974e13489c9758518770c74d9308590'
  name: KingdomsOfEtherCrystal
  code: verified
  code_url: https://etherscan.io/address/0xba270d27a974e13489c9758518770c74d9308590#code
  copies: 2
  family: 412ab8fa5ae4826a53fe7c926af7e67d
  upgradeable: 'no'
  admin: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: If a signer is set again, replace it with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba270d27a974e13489c9758518770c74d9308590'
  file: contracts/nft/Crystal1155.sol
  line: 82
  has: require(verifySignature(msg.sender, _pool, _signature) == signer, INVALID_SIGNATURE);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba270d27a974e13489c9758518770c74d9308590'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba270d27a974e13489c9758518770c74d9308590'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xba270d27a974e13489c9758518770c74d9308590'
  file: contracts/nft/Crystal1155.sol
  line: 136
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xba270d27a974e13489c9758518770c74d9308590'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: zero-refused
  source: '0xba270d27a974e13489c9758518770c74d9308590'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: The signature library refuses a signature that recovers the zero address, so no signature matches an unset signer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: owner
  call: '0xba270d27a974e13489c9758518770c74d9308590'
  fn: owner()(address)
  is: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  says: The owner can set a signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  is: contract
  says: The owner is a contract
  for:
  - what
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  fn: getThreshold()(uint256)
  is: '2'
  says: The owner is a Safe that acts with 2 of its owners' signatures
  for:
  - what
  - evidence-3
  - notes
- id: safe-owner-1-nonce
  nonce: '0x6e6b0023fcadaf43bbb74f15e328c6c5ac40743d'
  min: 1
  says: A Safe owner has sent transactions
  for:
  - notes
- id: safe-owner-2-nonce
  nonce: '0xe07b86dfe1cf42d51909fd46e34b2d1a6c93700c'
  min: 1
  says: The other Safe owner has sent transactions
  for:
  - notes
- id: safe-owner-1
  call: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  fn: isOwner(address)(bool)
  args:
  - '0x6e6b0023fcadaf43bbb74f15e328c6c5ac40743d'
  is: 'true'
  says: 0x6e6b0023fcadaf43bbb74f15e328c6c5ac40743d is an owner of the Safe
  for:
  - notes
- id: safe-owner-2
  call: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  fn: isOwner(address)(bool)
  args:
  - '0xe07b86dfe1cf42d51909fd46e34b2d1a6c93700c'
  is: 'true'
  says: 0xe07b86dfe1cf42d51909fd46e34b2d1a6c93700c is an owner of the Safe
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (Crystal1155.sol:157) is the only recovery; signer() is zero and OZ ECDSA refuses a zero recovery; setSigner is owned by a 2-of-n Safe"
  claims: "9eb7d4f6b114af6e2c9d961decb37ae813a359e17d99654f41b07bb00549c90a"
related: []
---

## What happens

KingdomsOfEtherCrystal's signed mint is dormant: no signer is set, and a signature that recovers the zero address is refused. The owner, a Safe, can set a signer; mints then need its ECDSA signature and fail once it takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xba270d27a974e13489c9758518770c74d9308590#code) needs an ECDSA signature of the stored signer; the signature library refuses a signature that recovers the zero address.
- [setSigner](https://etherscan.io/address/0xba270d27a974e13489c9758518770c74d9308590#code) sets the signer; only the owner can call it.
- No signer is set at the block; the owner is [0x5764…9f78](https://etherscan.io/address/0x5764043a4be77daec8136bf5a28ee786fb1b9f78), a Safe that needs 2 signatures.

## Reviewer notes

### Mechanism

mint (contracts/nft/Crystal1155.sol, line 81) recovers a signer on line 82 and tests it on line 82 against the signer it keeps in storage (signer() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/nft/Crystal1155.sol, line 136) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signer() is the zero address and ECDSA.recover (library lines 170 and 171) refuses a zero recovery, so mint (line 82), the only caller of the recovery, cannot pass. The owner, a Safe with threshold 2 whose two owners have sent transactions, can set a signer with setSigner (line 136); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no signer is set and the owner's setSigner that reopens the mint; migration notice and rating stand.
