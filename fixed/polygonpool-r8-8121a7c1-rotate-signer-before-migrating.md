---
id: polygonpool-r8-8121a7c1-rotate-signer-before-migrating
format: 2
title: Ankr pool notary must rotate its key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the notary account takes real code; the key is replaceable, and a 7702 delegation
  still works.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  name: PolygonPool_R8
  project: ankr
  code: verified
  code_url: https://etherscan.io/address/0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd#code
  copies: 3
  family: d551081c3cf0f1bbcb86afbef4a52c9c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the notary key with setNotary before that account takes real code.
evidence_level: source
checks:
- id: owncode
  code: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  is: contract
  bytes: 15167
  says: the address runs the 15,167-byte verified pool contract itself, not a proxy or delegation
  for:
  - project
- id: unstakefee
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 269
  - 270
  has: _collectFee(msg.sender, fee, useBeforeBlock, signature);
  says: each unstake entry passes the caller's fee, use-before block and signature to the fee collector
  for:
  - what
- id: owner
  call: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner exists at the block
  for:
  - what
- id: notary
  storage: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  slot: '0xcc'
  is: 0
  says: the stored notary key the signature is compared with reads zero
  for:
  - evidence-1
  - what
- id: setnotary
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 451
  - 452
  has: function setNotary(address notary) public onlyOwner
  says: the owner alone replaces the key, with one call
  for:
  - action
  - justification
  - what
- id: sigcheck
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: contracts/upgrades/PolygonPool_R8.sol
  line: 488
  has: return ECDSAUpgradeable.recover(payloadHash, signature) == _notary;
  says: the fee signature is recovered with ECDSA and compared with the stored notary key
  for:
  - evidence-1
  - justification
  - what
- id: feebranch
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 333
  - 339
  has: 'PolygonPool: invalid unstake fee signature'
  says: a token-fee unstake reverts unless that check passes, then takes the fee from the staker's ankr token balance
  for:
  - evidence-1
  - what
- id: recoverzero
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: cryptography/ECDSAUpgradeable.sol
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the library treats a zero answer from the precompile as an invalid signature
  for:
  - justification
  - what
- id: recoverrevert
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: cryptography/ECDSAUpgradeable.sol
  lines:
  - 100
  - 102
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: the library's recover throws that error, which reverts the call
  for:
  - what
- id: execfalse
  call: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  fn: _checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)
  args:
  - 1
  - 26439000
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x9ff2b84e7c804d2aaa1e5a44ff8c9175345dd40922ea17fe806665503117645f0d8ec0fad65d407095f6dc8759d54ca18e6a38fcaa3c0e3980e63fa5d777022b1c'
  is: false
  says: 'a valid signature by a working account still fails: the stored key it must match is unset'
  for:
  - what
- id: execunstake
  call: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  fn: unstake(uint256,uint256,uint256,bytes)
  args:
  - 1000000000000000000
  - 1
  - 26439000
  - '0x9ff2b84e7c804d2aaa1e5a44ff8c9175345dd40922ea17fe806665503117645f0d8ec0fad65d407095f6dc8759d54ca18e6a38fcaa3c0e3980e63fa5d777022b1c'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'PolygonPool: invalid unstake fee signature'
  says: the signed unstake reverts end to end at the block
  for:
  - notes
- id: execnosig
  call: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  fn: unstake(uint256,uint256,uint256,bytes)
  args:
  - 1000000000000000000
  - 0
  - 0
  - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts: true
  says: 'the branch that takes no signature also cannot complete: it calls the unset bond contract'
  for:
  - notes
- id: ethbalance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: stakes
  storage: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  slot: '0xca'
  is: 0
  says: no pending staker is recorded here
  for:
  - notes
- id: claims
  storage: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  slot: '0xd2'
  is: 0
  says: no pending claimer is recorded here
  for:
  - notes
- id: tokpol
  storage: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  slot: '0xd4'
  is: 0
  says: the staking token the pool would move is unset
  for:
  - notes
- id: tokankr
  storage: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  slot: '0xd5'
  is: 0
  says: the fee token is unset
  for:
  - notes
- id: team
  ref: https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx
  says: Ankr's own documentation names the proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 its POL pool
  for:
  - project
- id: proxytarget
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x82af704a46d358b979f64b2e43823097312adf3d'
  says: that documented pool's implementation slot names 0x82af704a46d358b979f64b2e43823097312adf3d at the block
  for:
  - project
- id: copyimpl
  code: '0x82af704a46d358b979f64b2e43823097312adf3d'
  is: contract
  bytes: 15167
  says: the implementation behind the documented pool is a 15,167-byte contract, this code's size
  for:
  - project
- id: copyslice
  bytecode: '0x82af704a46d358b979f64b2e43823097312adf3d'
  has: '0x806331884332146103415780633f12b57e1461035757600080fd5b80628179701461024a57806306394c9b1461027657806306e508d21461029857806319c650'
  says: 'its code contains this address''s distinctive runtime bytes: the same code'
  for:
  - project
- id: ankrname
  source: '0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd'
  file: contracts/upgrades/PolygonPool_R8.sol
  line: 484
  has: function _checkUnstakeAnkrFeeSignature(
  says: the pool's own fee check is named for Ankr's token
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8121a7c1r2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-80, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PolygonPool_R8, a staking pool (verified source; the pool''s fields read at their true slots,
    not the base contracts'' gap the removed draft read): the unstake fee is accepted only against one stored notary
    key, which reads zero along with the owner, so no signed fee passes today. PQ-17 migration notice, INFORMATIONAL
    (the row was LOW), stating the dormancy: the key is replaceable with setNotary, and it must rotate before that
    account takes real code; a delegation keeps verifying. Nothing is held (no ETH, no ankrPOL, no POL), nothing
    called it in the 90 days to the block, and the family''s 14 calls went to its sibling copies - the copy rows
    are held for the lead. project=ankr rests on a re-runnable check chain (the team''s own docs at a pinned commit,
    the proxy''s implementation slot, identical code, the named fee check in verified source); the lead confirms
    the name. The removal first filed for this row was reopened on the deciding refuter''s verdict; the fresh notice
    survived its refuter with no objections (25 checks); reader settled from the sheet, keeping every sentence to
    the EIP-8151 point.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the unstake fee path requires the signature to recover to the stored notary key (line 488 re-read) with no gas constant (not PQ-14), the notary slot (0xcc) and owner() read zero at the block, the executed reads show a valid signature refused and the signed unstake reverting with the fee-signature error, and setNotary (owner-only, lines 451-452) is the replacement path - so the notice states the dormancy neutrally: no signed fee passes today, and the key must rotate before its account takes real code, with an EIP-7702 delegation still verifying. The zero balances and pending lists back the nothing-held state. project=ankr rests on a re-runnable chain (the team's docs at a pinned commit, the documented proxy's implementation slot naming a byte-identical contract, the Ankr-named fee check). PQ-17 and INFORMATIONAL fit; whose is honestly absent. No other card covers this address."
  claims: "462f4decbd86d262787d8cab90a619c6b34e604e1d847992d2d8c6038e355d88"
related: []
---

## What happens

An unstake fee paid in Ankr's token needs a signature from one stored notary key. That key and the owner read zero, so no signature passes today. If that key's account takes real code, the signed path fails until the key is replaced; a delegation keeps verifying.

## Evidence

- The [verified source](https://etherscan.io/address/0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd#code) takes a token fee on unstake only when a signature recovers to the stored notary key.

## Reviewer notes

### Mechanism

The five unstake entries (lines 269-325) hand (fee, useBeforeBlock, signature) to _collectFee. With fee and useBeforeBlock both zero the fee is ETH and no signature is read (lines 328-332). Otherwise the fee is taken in the ankr token from the staker only after _checkUnstakeAnkrFeeSignature (lines 333-339), which hashes (chainid, this address, fee, useBeforeBlock, staker) and requires ECDSAUpgradeable.recover(payloadHash, signature) == _notary (line 488). _notary is storage slot 204 (the pool's own fields start at slot 201); setNotary (lines 451-454, onlyOwner) replaces it. At block 26,438,999 the notary slot and owner() read zero, so no signature can pass: the library reverts when the precompile returns zero (ECDSAUpgradeable.sol lines 99-102 and 170-173), and a valid signature never recovers zero. Under EIP-8151 an account with real code at the recovered address makes ecrecover return zero, so the check reverts for a notary whose account takes real code; an EIP-7702 delegation still recovers. Run at the block: the check returns false for a valid signature and the signed unstake reverts with the fee-signature error.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 ask for a signer with code: the fee check only calls the ECDSA library (lines 487-488); no contract is asked to validate the signature.
- Ruled out: A fixed gas amount given to the precompile beside this notice: the study's scan of this code reports none, and nothing here rests on one.
- Ruled out: Copies: the study's family data counts two more addresses on this code. The proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89, which Ankr's documentation lists as its POL pool, points its implementation slot at 0x82af704a46d358b979f64b2e43823097312adf3d, whose code is byte-identical to this address's (same hash). This card is about 0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd alone; the study's 90-day read gives it no call, and the family's transactions belong to the copies in use, each a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
