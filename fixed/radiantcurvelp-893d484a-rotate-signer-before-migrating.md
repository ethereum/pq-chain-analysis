---
id: radiantcurvelp-893d484a-rotate-signer-before-migrating
format: 2
title: Unstarted RadiantCurveLP stops graduating if its keeper takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a keeper takes code; the owner, a plain account presumed live, can set another keeper
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  name: RadiantCurveLP
  code: verified
  code_url: https://etherscan.io/address/0x893d484a2e31771e485f3925c9039ffc8598a6a1#code
  copies: 1
  admin: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the keeper with setKeeper before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  line: 119
  has: if (ECDSA.recover(digest, sig) != keeper) revert BadSig();
  says: _verify requires the ECDSA recovery of the digest to equal the stored keeper
  for:
  - evidence-1
  - justification
  - what
- id: nosigner
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  line: 117
  has: if (keeper == address(0)) revert NoSigner();
  says: _verify reverts while no keeper is set
  for:
  - what
- id: verify-call
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  lines:
  - 136
  - 139
  has: if (!armed) revert NotArmed();
  says: graduate requires armed, initialized and not seeded, then checks the keeper's signature
  for:
  - evidence-1
  - what
- id: seeded-set
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  line: 161
  has: seeded = true;
  says: graduate marks the pool seeded
  for:
  - what
- id: seed-unlock
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  line: 163
  has: poolManager.unlock(abi.encode(uint8(1), abi.encode(wethForLp, radForLp, tickLower, tickUpper, bufferBps)));
  says: graduate is the call that unlocks the pool manager to add liquidity
  for:
  - what
- id: v4
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  line: 4
  has: import {IPoolManager} from "v4-core/interfaces/IPoolManager.sol";
  says: the pool manager is Uniswap v4's
  for:
  - what
- id: pm
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: poolManager()(address)
  is: '0x000000000004444c5dc75cb358380d2e3de08a90'
  says: the pool manager the contract uses
  for:
  - what
- id: init
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  lines:
  - 92
  - 98
  has: function init(address bridge_, address radiant_) external onlyOwner {
  says: the owner initializes the contract once with a bridge and a radiant address
  for:
  - what
- id: arm
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  lines:
  - 106
  - 109
  has: function arm(bool a) external onlyOwner {
  says: the owner arms or disarms graduate
  for:
  - what
- id: setkeeper
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: src/RadiantCurveLP.sol
  lines:
  - 110
  - 113
  has: function setKeeper(address signer) external onlyOwner {
  says: the owner replaces the keeper with any address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: ozthrow
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: ecr
  source: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount
  for:
  - notes
- id: keeper0
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: keeper()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no keeper is set
  for:
  - evidence-2
  - what
- id: init-false
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: initialized()(bool)
  is: false
  says: the contract is not initialized
  for:
  - evidence-2
  - what
- id: armed-false
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: armed()(bool)
  is: false
  says: graduate is not armed
  for:
  - evidence-2
  - what
- id: seeded-false
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: seeded()(bool)
  is: false
  says: the pool has not been seeded
  for:
  - evidence-2
- id: owner
  call: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  fn: owner()(address)
  is: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  says: the owner who can call init, arm and setKeeper
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
  - what
- id: ownernonce-before
  nonce: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  is: 26
  at: 25297303
  says: the owner's nonce is 26 at block 25,297,303
  for:
  - justification
- id: ownernonce-last
  nonce: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  is: 27
  at: 25297304
  says: the owner's nonce is 27 at block 25,297,304
  for:
  - justification
- id: ownernonce
  nonce: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  is: 27
  says: the owner's nonce is still 27 at block 26,438,999, so it sent nothing after block 25,297,304
  for:
  - justification
- id: ownernonce-deploy
  nonce: '0x09976d91a1222b261f909ce083c9b97255fbaf20'
  is: 2
  at: 25296837
  says: the owner's nonce was 2 at the deployment block
  for:
  - notes
- id: before
  code: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  is: empty
  at: 25296836
  says: no code at block 25,296,836
  for:
  - notes
- id: deployed
  code: '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  is: contract
  at: 25296837
  says: the contract exists from block 25,296,837
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x893d484a2e31771e485f3925c9039ffc8598a6a1'
  is: 0
  says: the contract holds no WETH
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
- who: r-893d484a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RadiantCurveLP 0x893d484a: graduate seeds a Uniswap v4 pool only if OZ ECDSA.recover of the EIP-712
    digest equals the stored keeper (line 119), with no ERC-1271 path. Under EIP-8151 a keeper with code recovers
    zero, so recover reverts and graduate stops. Only the owner can change the keeper (setKeeper, onlyOwner), and
    init and arm are owner only too. At block 26,438,999 the contract is dormant: initialized, armed and seeded
    are false, keeper is zero, and it holds no ETH and no WETH. The owner 0x0997...af20 has no code and is presumed
    live. Its nonce was 2 at deployment block 25,296,837, 26 at 25,297,303, and 27 at 25,297,304 and at 26,438,999,
    so it has sent nothing since block 25,297,304. It can set another keeper first. Rating INFORMATIONAL, impact
    liveness, pattern PQ-17. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms graduate requires keeper ECDSA with no alternate seeding path; pinned reads establish dormancy and an owner able to initialize, arm and replace the keeper; no duplicate exists."
  claims: "83650b084f11173f0858cd9ded63231189962dab6bfd42120ad45770c80b9355"
related: []
---

## What happens

RadiantCurveLP seeds a Uniswap v4 pool with WETH and a token only when its stored keeper signs graduate with ECDSA. At block 26,438,999 it is not initialized or armed and has no keeper; its owner can start it. A keeper whose account takes real code stops graduate until the owner sets another.

## Evidence

- [graduate](https://etherscan.io/address/0x893d484a2e31771e485f3925c9039ffc8598a6a1#code) needs ECDSA to recover the stored keeper; setKeeper, owner only, replaces it.
- [initialized, armed and seeded](https://etherscan.io/address/0x893d484a2e31771e485f3925c9039ffc8598a6a1#readContract) are false and keeper is zero at block 26,438,999.

## Reviewer notes

### Mechanism

graduate (lines 125-165) requires armed, initialized and not seeded, then calls _verify (lines 114-121): an unexpired deadline, an unused nonce, a non-zero keeper, and ECDSA.recover of the EIP-712 digest equal to keeper (line 119). It then pulls WETH from the radiant address through the bridge, sets seeded and unlocks the pool manager to add liquidity (line 163). The callback (lines 170-209) only runs for the pool manager, and harvest unlocks only for fees, so graduate is the only path that seeds. Under EIP-8151 a keeper with real code makes ecrecover return zero; OpenZeppelin's tryRecover turns that into ECDSAInvalidSignature, so graduate reverts. An EIP-7702 delegation at the keeper still recovers. setKeeper (lines 110-113, onlyOwner) replaces the key; init (lines 92-98) and arm (lines 106-109) are owner only. At block 26,438,999 initialized, armed and seeded are false and keeper is zero, so graduate reverts today; the owner 0x0997...af20 is an account with no code whose nonce was 2 at the deployment block 25,296,837, 26 at block 25,297,303 and 27 at blocks 25,297,304 and 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a keeper with code: _verify compares only the ECDSA recovery with keeper (line 119).
- Ruled out: a path closed for good: the owner is an account with no code, presumed live, and init, arm and setKeeper are owner only.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (ECDSA line 190).
- Ruled out: value at stake today: the contract holds no ETH and no WETH at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
