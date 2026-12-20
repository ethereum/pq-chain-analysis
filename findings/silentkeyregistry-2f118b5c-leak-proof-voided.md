---
id: silentkeyregistry-2f118b5c-leak-proof-voided
format: 2
title: A keeper can void the leak proof against it by giving its share key code
status: confirmed
severity: CRITICAL
justification: A keeper whose share key takes code voids leak proofs and keeps its bond; no update path. Nothing is staked
  today.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26670000
contract:
  address: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  name: SilentKeyRegistry
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check leak proofs without ecrecover in a new registry before EIP-8151 activates, and move keepers and switches to
  it.
evidence_level: source
sources:
- who: casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "skylenet:T-01a292c5-2b19-7612-b6b4-cb34822ef654, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reportLeak recovers the share key with ecrecover and slashes the keeper's bond; giving that key address real code voids the proof, with no admin or upgrade path. PQ-35 is a different issue."
  claims: "a6a0ddec2e8107c5ffa0d763384788c9cd8bb2ac1445ea19ea59bfe7dd30488a"
related:
- silentkeyregistry-2f118b5c-revealed-secret-blocked
checks:
- id: keeper-key
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  lines:
  - 30
  - 31
  has: the Keeper generates a fresh secp256k1 key pair and posts the public key
  says: the keeper generates each share's key pair and posts its public key
  for:
  - what
  - evidence-2
- id: key-address
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 394
  has: address keyAddress = address(uint160(uint256(keccak256(publicKey))));
  says: accept stores the address of the public key the keeper posts as the share's key address
  for:
  - what
  - evidence-2
- id: leak-recover
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 442
  has: ECDSA.tryRecover(digest, signature);
  says: reportLeak recovers the signer of the leak report
  for:
  - what
  - evidence-1
- id: leak-compare
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 443
  has: signer != sh.keyAddress) revert BadSignature();
  says: a leak report counts only if it recovers to the share's key address, with no ERC-1271 path
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - what
  - evidence-1
- id: leak-slash
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 447
  has: _slash(owner, epoch, slot, sh.keeper, ShareStatus.Leaked, LEAK_REPORTER_BPS);
  says: a proven leak slashes the keeper's bond for that share
  for:
  - what
  - evidence-1
  - justification
- id: leak-split
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 57
  has: uint256 public constant LEAK_REPORTER_BPS = 5_000; // 50% reporter / 50% burned
  says: a leak report pays the reporter half the bond and burns the rest
  for:
  - notes
- id: bond
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 51
  has: uint256 public constant BOND_PER_SHARE = 10_000 ether;
  says: each share a keeper holds locks a bond of 10,000 of the registry's token
  for:
  - justification
  - notes
- id: leak-window
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 436
  has: if (s.status != Status.Pending && s.status != Status.Armed) revert WrongStatus();
  says: a leak can be reported only before release
  for:
  - notes
- id: locked
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 348
  has: if (amount > k.stake - k.locked) revert InsufficientFreeStake();
  says: a keeper cannot unbond the bond locked behind a share
  for:
  - notes
- id: no-admin
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 44
  has: There is no admin, no upgrade path and no parameter that can be changed.
  says: the source declares no admin and no upgrade path
  for:
  - evidence-3
  - justification
  - action
- id: no-proxy
  storage: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
  - justification
- id: no-upgrade
  selector: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
  - action
- id: no-stake
  call: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  fn: totalStake()(uint256)
  is: 0
  says: no keeper has stake in the registry at the block
  for:
  - justification
  - notes
- id: no-staked
  logs: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  topic: '0x9e71bc8eea02a63969f509818f2dafb9254532904319f9dbda79b67bd34a5f3d'
  from: 26543823
  count: 0
  says: no keeper has staked since the registry was created
  for:
  - justification
  - notes
- id: no-proposed
  logs: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  topic: '0x6808e8ae3b3837a5abedccb69a8e68f581f188a58794ccea2dbd8c4f5e11d6d5'
  from: 26543823
  count: 0
  says: no owner has proposed a switch since the registry was created
  for:
  - notes
- id: disarm
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 300
  has: if (sh.status == ShareStatus.Accepted) keepers[sh.keeper].locked -= BOND_PER_SHARE;
  says: before release, the owner's disarm is the only path that unlocks a bond the keeper cannot unbond
  for:
  - notes
- id: late-slash
  source: '0x2f118b5cb1920b0366d96e5754dc94367580329a'
  file: contracts/SilentKeyRegistry.sol
  line: 462
  has: _slash(owner, epoch, slot, sh.keeper, ShareStatus.Late, LATE_REPORTER_BPS);
  says: reportLate slashes only a share left undelivered after the post-release window
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction
  for:
  - what
  - action
---

## What happens

Keepers lock a bond per share and must keep each share's key secret until release. A leak is proven by a signature from that key, recovered with ecrecover. A keeper who gives the key's address code first voids every leak proof and keeps its bond, so the reporter and the owner lose.

## Evidence

- [reportLeak](https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code) recovers the leak report's signer with ecrecover, with no ERC-1271 path, and slashes the
  keeper's bond only if it is the share's key address.
- [accept](https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code) takes the share's key address from the public key the keeper posts: the keeper generates and holds
  that key.
- [The verified source](https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code) says there is no admin, no upgrade path and no parameter that can be changed.

## Reviewer notes

### Mechanism

A keeper accepts a share by posting the public key of a key pair it generated; the registry stores its address and
locks a 10,000-token bond, which the keeper cannot unbond while the share is accepted. Before release, anyone who holds
that key proves a leak by signing LeakReport(owner, epoch, slot, reporter = msg.sender) with it; reportLeak recovers
the signer with OpenZeppelin ECDSA (ecrecover, no ERC-1271 path), and on a match slashes the bond: half to the
reporter, half burned. The keeper holds the key too. Under EIP-8151, once the key's address has real code (an
ECDSA-disabled delegation under EIP-7851, or code under EIP-8298), ecrecover returns nothing for it, so every leak
proof reverts BadSignature and the keeper keeps its bond. An EIP-7702 delegation still recovers. The owner, who sealed
its file to that key relying on the bond, and the reporter, who holds the proof, lose. No other function slashes a
leak: reportLate punishes only a missed delivery after release.

### Checks

- Header facts: this address alone, at block 26,670,000.
- Not a proxy, no upgrade function; the source says no admin and no changeable parameter (no-proxy, no-upgrade,
  no-admin).
- Stake: totalStake is 0, and no Staked or Proposed log since creation at 26,543,823 (10,000-block windows, emitter
  and topic set): no keeper has staked and no switch was proposed, so the leak path is dormant and no bond is at stake
  today (no-stake, no-staked, no-proposed).
- Ruled out: taken back without migrating: the keeper cannot unbond a locked bond; before release only the owner's
  disarm unlocks it (locked, disarm).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000 and judged (task #3933, lead from #3906). The
  blocked-delivery issue of this contract is a separate card (PQ-35).
- 2026-12-20: confirmed in #3963; every check re-run at the block, the severity checked against the
  voided-by-migration rubric, and no duplicate of the PQ-35 card.
