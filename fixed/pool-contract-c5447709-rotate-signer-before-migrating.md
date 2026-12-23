---
id: pool-contract-c5447709-rotate-signer-before-migrating
format: 2
title: UsePools pool stops honouring oracle signatures from accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle moves to real code; the main contract's owner can list a new oracle
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5447709f3b9ade23a7d5a88c43602332e36486f'
  name: Pool_Contract
  project: usepools
  code: verified
  code_url: https://etherscan.io/address/0xbd194aa3763b0fe80d941cad37c884a1496cfc55#code
  proxy_of: '0xbd194aa3763b0fe80d941cad37c884a1496cfc55'
  copies: 1
  admin: '0x62552b70b59c37b180fb613d7079c562da6dcff9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the UsePools main contract's owner list a new oracle with setOracle before the oracle's account moves
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0xbd194aa3763b0fe80d941cad37c884a1496cfc55'
  file: contracts/V2/Pool.sol
  line: 642
  has: address signer = _recoverSigner(_hash, _signature);
  says: isValidSignature recovers the signer of the hash
  for:
  - evidence-1
  - what
- id: oraclecheck
  source: '0xbd194aa3763b0fe80d941cad37c884a1496cfc55'
  file: contracts/V2/Pool.sol
  lines:
  - 643
  - 646
  has: usePools_main.getOracle(signer)
  says: the magic value is returned only when the main contract lists the signer as an oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xbd194aa3763b0fe80d941cad37c884a1496cfc55'
  file: contracts/V2/Helpers/Signature.sol
  line: 38
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery is plain ecrecover
  for:
  - evidence-1
  - what
- id: main
  storage: '0xc5447709f3b9ade23a7d5a88c43602332e36486f'
  slot: '0x3'
  is: '0x000000000000000000000000c73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  says: this pool's main contract is 0xc73b…6f88
  for:
  - action
  - evidence-1
  - what
- id: oracle
  call: '0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  fn: getOracle(address)(bool)
  args:
  - '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: true
  says: 0x3f53…916a is a listed oracle at the block
  for:
  - what
- id: oraclecode
  code: '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: empty
  says: the listed oracle has no code today
  for:
  - what
- id: setowner
  call: '0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  data: '0x65360843000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: 0x
  says: setOracle(address,bool) succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: setother
  call: '0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  data: '0x65360843000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: setOracle refuses a caller that is not the owner (OwnableUnauthorizedAccount)
  for:
  - evidence-2
  - justification
- id: mainowner
  call: '0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  fn: owner()(address)
  is: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  says: the main contract's owner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: state
  call: '0xc5447709f3b9ade23a7d5a88c43602332e36486f'
  fn: state()(uint8)
  is: 2
  says: the pool is BOUGHT
  for:
  - what
- id: owns
  call: '0x524cab2ec69124574082676e6f654a18df49a048'
  fn: ownerOf(uint256)(address)
  args:
  - 17744
  is: '0xc5447709f3b9ade23a7d5a88c43602332e36486f'
  says: 'the pool owns LilPudgys #17744'
  for:
  - what
- id: approved
  call: '0x524cab2ec69124574082676e6f654a18df49a048'
  fn: getApproved(uint256)(address)
  args:
  - 17744
  is: '0x1e0049783f008a0085193e00003d00cd54003c71'
  says: the token is approved to the OpenSea conduit
  for:
  - what
- id: conduit
  call: '0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88'
  fn: getConduit()(address)
  is: '0x1e0049783f008a0085193e00003d00cd54003c71'
  says: the main contract names that conduit
  for:
  - what
- id: supply
  call: '0xc5447709f3b9ade23a7d5a88c43602332e36486f'
  fn: totalSupply()(uint256)
  is: 1393800000000000000
  says: members hold 1.3938 shares
  for:
  - what
- id: team
  source: '0xbd194aa3763b0fe80d941cad37c884a1496cfc55'
  file: contracts/V2/Pool.sol
  line: 22
  has: '@author UsePools Team'
  says: the verified source names the UsePools team
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5447709, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pool clone: isValidSignature accepts an OpenSea order in the pool''s name only when ecrecover returns
    the oracle the main contract lists (0x3f53...916a, no code); the main contract''s owner (no code, live) replaces
    the oracle with setOracle by a direct call. PQ-17 INFORMATIONAL, covered, so no unfixed. The pool is live (state
    BOUGHT, holds LilPudgys #17744 approved to the conduit). Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (Pool.sol 642-646) gives the magic value only for an ecrecover signer the main contract lists; the codeless main owner can call setOracle directly (setowner, setother); getOracle(0) is false"
  claims: "0192bc398724f435e9ef889718b9659e170e79daa20642bcd76d10ca6f74449b"
related: []
---

## What happens

The pool holds a LilPudgys NFT for its members and has approved OpenSea to move it. Orders in its name count when an oracle listed by the UsePools main contract signs them with ECDSA. If the oracle's account moves to real code, its signatures stop counting.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc5447709f3b9ade23a7d5a88c43602332e36486f#code) recovers the signer with ecrecover and accepts it only if the main contract lists it as an oracle.
- [setOracle](https://etherscan.io/address/0xc73bc16d61b6bb9aa1bb8c47d14628effda56f88#code) runs for the main contract's owner, an account without code, and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Pool_Contract (0xbd19…cc55). isValidSignature (Pool.sol 638-647) recovers the signer with plain ecrecover (Signature.sol 38) and returns the ERC-1271 magic value only when usePools_main.getOracle(signer) is true; usePools_main is slot 3, 0xc73b…6f88. Seaport asks this when an order whose offerer is the pool is filled or validated. At the block the pool is BOUGHT (state 2), owns LilPudgys #17744, has listing allowed and the token approved to the OpenSea conduit that the main contract names; it holds no ETH or WETH, and 1.3938e18 shares are outstanding. The oracle 0x3f53…916a is listed at the block; it has no code and nonce 0. setOracle(address,bool) on the main contract (selector 0x65360843; source not in the dossier) succeeds in an eth_call from the owner 0x9e8c…172f (no code, nonce 29) and reverts with OwnableUnauthorizedAccount for another caller. Under the amended text the oracle's wallet could vouch, and the owner can rotate the oracle on a direct call, so nothing is lost for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: isValidSignature never asks the signer's code (Pool.sol 638-647).
- Ruled out: a gas issue: Solidity's ecrecover forwards all available gas.
- Ruled out: locked funds: withdrawNFT (Pool.sol 594-610, Validation.sol 218-229) returns the NFT to the creator without a signature when one holder has all shares; the oracle-gated pool functions (listTargetPool, acceptOffer, cancelOrder) are checked by the main contract's _verifyOracleSignature, which is the main contract's own row (0xc73b…6f88).
- Ruled out: copies: the dossier lists none; the card covers this address only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
