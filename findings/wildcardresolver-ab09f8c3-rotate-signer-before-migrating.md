---
id: wildcardresolver-ab09f8c3-rotate-signer-before-migrating
format: 2
title: 'WildcardResolver: replace a gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  name: WildcardResolver
  code: verified
  code_url: https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code
  copies: 2
  family: e9f432bc6f5b7152a698c27cb9d17d19
  upgradeable: 'no'
  admin: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a gateway signer with setSigners, listing every signer to keep, before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: contracts/WildcardResolver.sol
  line: 209
  has: address signer = ECDSA.recover(
  says: verify recovers the signer of the gateway's answer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: contracts/WildcardResolver.sol
  line: 159
  has: if (!versionable_signers[signers_version][signer]) {
  says: resolveWithProof checks the recovered address against the current signer list
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: contracts/WildcardResolver.sol
  line: 160
  has: revert InvalidSignature(signer);
  says: an address not on the list makes resolveWithProof revert
  for:
  - evidence-1
  - what
- id: oz-ecrecover
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover with no fixed gas amount
  for:
  - what
- id: no-1271
  bytecode: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: contracts/WildcardResolver.sol
  line: 243
  has: function setSigners(address[] memory _signers) public onlyOwner {
  says: setSigners is callable by the owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bump
  source: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  file: contracts/WildcardResolver.sol
  lines:
  - 244
  - 246
  has: signers_version++;
  says: setSigners starts a new list version and marks the given addresses in it, so the old list stops counting
  for:
  - action
  - evidence-2
- id: version
  storage: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the signer list is at version 1: the list the constructor installed'
  for:
  - evidence-3
- id: owner
  call: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  fn: owner()(address)
  is: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  says: the owner is 0xb7b1…f044
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - action
  - evidence-2
  - what
- id: safe-owners
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: getOwners()(address[])
  is:
  - '0xfc03d326be058ac242f86c482d23f4dfd67b029e'
  - '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  - '0x035ebd096afa6b98372494c7f08f3402324117d3'
  says: the Safe has three owners
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0xb7b18611b8c51b4b3f400baf09db49e61e0af044'
  fn: nonce()(uint256)
  is: '29'
  says: the Safe has executed 29 transactions, so its owners act
  for:
  - justification
- id: url-1
  storage: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  slot: '0x607bca8f7c1c56da874da29cd62c3769b9880d38a258a91fc6dd1cfb6b4d1a8e'
  is: '0x68747470733a2f2f63656c6f2d676174657761792e6e616d6573706163652e6e'
  says: the first gateway URL starts with https://celo-gateway.namespace.n
  for:
  - what
- id: url-2
  storage: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  slot: '0x607bca8f7c1c56da874da29cd62c3769b9880d38a258a91fc6dd1cfb6b4d1a8f'
  is: '0x696e6a612f676c6f62616c2f7265736f6c76652f7b73656e6465727d2f7b6461'
  says: it goes on with inja/global/resolve/{sender}/{da
  for:
  - what
- id: signer-set
  logs: '0xab09f8c3007e526a413e4d72dd84840dbf95720b'
  topic: '0xaf1646002fe3d76b6c6626b35e84dff5c401d73bc4c00fbdeea2eb595b048a5f'
  from: 24254621
  to: 24254621
  has: 77ed968f322c544ff0da4543c9947d101e82a272
  says: the deployment set the signer list to one key, 0x77ed…a272
  for:
  - evidence-3
- id: signer-eoa
  code: '0x77ed968f322c544ff0da4543c9947d101e82a272'
  is: empty
  says: that signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x77ed968f322c544ff0da4543c9947d101e82a272'
  is: 0
  says: 'the signer key has sent no transaction: it signs answers off chain'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab09f8c3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WildcardResolver: resolveWithProof accepts a gateway''s answer only if ECDSA recovers a key on
    the current signer list; no ERC-1271. The owner, a live 2-of-3 Safe 1.3.0 (nonce 29), can replace the whole
    list with setSigners. Live: list version 1 holds one key, 0x77ed...a272, set at deployment (no code, signs off
    chain). LOW -> INFORMATIONAL PQ-17, liveness. Reader''s correction before the refuter: answered the author''s
    open question (who the signers are) from the deployment''s SignerChanged log, added checks signer-set, signer-eoa
    and signer-nonce and an Evidence bullet, so the card is confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only gateway verification and owner-only signer replacement; pinned reads establish a live signer and 2-of-3 Safe owner, fitting PQ-17 with no duplicate."
  claims: "a7742bb9dc0b49d49486992f815d95f390ae698e0cba8b7e98f7be02081f849f"
related: []
---

## What happens

WildcardResolver accepts a gateway's answer for a subname only if a key on the owner's signer list signed it with ECDSA. If that key's account takes real code, its answers are refused; an EIP-7702 delegation keeps working. The owner, a 2-of-3 Safe, can replace the list.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) recovers the signer with ECDSA and reverts unless it is on the current signer list; it never asks that account.
- [setSigners](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) installs a new signer list in place of the old one; only the owner, a 2-of-3 Safe, can call it.
- The only signer, [0x77ed…a272](https://etherscan.io/address/0x77ed968f322c544ff0da4543c9947d101e82a272), was set at deployment and has no code.

## Reviewer notes

### Mechanism

resolve (WildcardResolver.sol, lines 106-122) answers on chain for a name with its own resolver in the ENS registry; otherwise it reverts with OffchainLookup and the owner's gateway URL (celo-gateway.namespace.ninja at the block). The client then calls resolveWithProof (lines 153-164) with the gateway's signed answer. verify recovers the signer with ECDSA.recover (line 209), which calls ecrecover with all remaining gas (ECDSA.sol, line 148) and reverts on a zero result; resolveWithProof reverts with InvalidSignature unless the signer is on the current list (lines 159-160). Neither isValidSignature selector is in the code. Under EIP-8151 a signer with real code recovers nothing, so its answers are refused until the list changes. setSigners (lines 243-249, onlyOwner) increments signers_version and marks the new addresses, so each call replaces the whole list. signers_version is 1 (slot 6): the constructor's list (line 91). The owner is a Safe 1.3.0, 2 of 3, nonce 29. The deployment transaction 0x213a6fe4 (block 24,254,621) emitted SignerChanged with one key, 0x77ed968f322c544ff0da4543c9947d101e82a272, an account without code that has sent no transaction (it signs off chain; presumed live). The path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: neither isValidSignature selector is in the code; resolveWithProof has no such branch.
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount (ECDSA.sol, line 148); no replay is on record.
- Ruled out: unused implementation code: not a proxy; its constructor set its state (owner, signer list version 1, one gateway URL).
- Ruled out: a dead owner: a Safe 1.3.0, threshold 2 of 3, nonce 29 at the block.
- Ruled out: a second path: a subname with its own resolver in the ENS registry resolves on chain without a signature (lines 115-117); others depend on the gateway.
- Ruled out: the signer's identity: neither the Safe nor its three owners is on list version 1 (mapping reads); the list needs logs.
- Ruled out: use and copies: which ENS names use this resolver needs logs; the study counts one more address with this code, not named in the dossier.
- Ruled out: the project: the gateway URL names namespace.ninja, but no verified source or team record names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
