---
id: silentkeyregistry-b67c702d-leak-proof-voided
format: 2
title: A keeper can void the leak proof against it by giving its share key code
status: candidate
severity: CRITICAL
justification: A keeper whose share key takes code voids leak proofs and keeps its bond; no update path. Nothing is staked
  today.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26670000
contract:
  address: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  name: SilentKeyRegistry
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code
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
reviews: []
related:
- silentkeyregistry-b67c702d-revealed-secret-blocked
checks:
- id: keeper-key
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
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
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 396
  has: address keyAddress = address(uint160(uint256(keccak256(publicKey))));
  says: accept stores the address of the public key the keeper posts as the share's key address
  for:
  - what
  - evidence-2
- id: leak-recover
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 444
  has: ECDSA.tryRecover(digest, signature);
  says: reportLeak recovers the signer of the leak report
  for:
  - what
  - evidence-1
- id: leak-compare
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 445
  has: signer != sh.keyAddress) revert BadSignature();
  says: a leak report counts only if it recovers to the share's key address, with no ERC-1271 path
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - what
  - evidence-1
- id: leak-slash
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 449
  has: _slash(owner, epoch, slot, sh.keeper, ShareStatus.Leaked, LEAK_REPORTER_BPS);
  says: a proven leak slashes the keeper's bond for that share
  for:
  - what
  - evidence-1
  - justification
- id: leak-split
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 59
  has: uint256 public constant LEAK_REPORTER_BPS = 5_000; // 50% reporter / 50% burned
  says: a leak report pays the reporter half the bond and burns the rest
  for:
  - notes
- id: bond
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 53
  has: uint256 public constant BOND_PER_SHARE = 10_000 ether;
  says: each share a keeper holds locks a bond of 10,000 of the registry's token
  for:
  - justification
  - notes
- id: leak-window
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 438
  has: if (s.status != Status.Pending && s.status != Status.Armed) revert WrongStatus();
  says: a leak can be reported only before release
  for:
  - notes
- id: locked
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 350
  has: if (amount > k.stake - k.locked) revert InsufficientFreeStake();
  says: a keeper cannot unbond the bond locked behind a share
  for:
  - notes
- id: no-admin
  source: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  file: contracts/SilentKeyRegistry.sol
  line: 44
  has: There is no admin, no upgrade path and no parameter that can be changed.
  says: the source declares no admin and no upgrade path
  for:
  - evidence-3
  - justification
  - action
- id: no-proxy
  storage: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
  - justification
- id: no-upgrade
  selector: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
  - action
- id: no-stake
  call: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  fn: totalStake()(uint256)
  is: 0
  says: no keeper has stake in the registry at the block
  for:
  - justification
  - notes
- id: no-staked
  logs: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  topic: '0x9e71bc8eea02a63969f509818f2dafb9254532904319f9dbda79b67bd34a5f3d'
  from: 26580397
  count: 0
  says: no keeper has staked since the registry was created
  for:
  - justification
  - notes
- id: no-proposed
  logs: '0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2'
  topic: '0x6808e8ae3b3837a5abedccb69a8e68f581f188a58794ccea2dbd8c4f5e11d6d5'
  from: 26580397
  count: 0
  says: no owner has proposed a switch since the registry was created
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

- [reportLeak](https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code) recovers the leak report's signer with ecrecover, with no ERC-1271 path, and slashes the
  keeper's bond only if it is the share's key address.
- [accept](https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code) takes the share's key address from the public key the keeper posts: the keeper generates and holds
  that key.
- [The verified source](https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code) says there is no admin, no upgrade path and no parameter that can be changed.

## Reviewer notes

### Mechanism

A keeper accepts a share by posting the public key of a key pair it generated; the registry stores its address and
locks a 10,000-token bond, which the keeper cannot unbond while the share is accepted. Before release, anyone who holds
that key proves a leak by signing LeakReport(owner, epoch, slot, reporter = msg.sender) with it; reportLeak recovers
the signer with OpenZeppelin ECDSA (ecrecover, no ERC-1271 path), and on a match slashes the bond: half to the
reporter, half burned. The keeper holds the key too. Under EIP-8151, once the key's address has real code (an
ECDSA-disabled delegation under EIP-7851, or code under EIP-8298), ecrecover returns nothing for it, so every leak
proof reverts BadSignature and the keeper keeps its bond. An EIP-7702 delegation still recovers. The amended text does
not help: only the key's own code can vouch, and the keeper gains when the proof fails. The owner, who sealed its file
to that key relying on the bond, and the reporter, who holds the proof, lose. The keeper's own code can still vouch for
its key check in deliver at release, so migrating costs it nothing there. No other function slashes a leak:
reportLate punishes only a missed delivery after release.

### Checks

- Block 26,670,000: not a proxy, no upgrade function; the source says no admin and no changeable parameter.
- Stake: totalStake is 0, and no Staked or Proposed log since creation at 26,580,397 (10,000-block windows, emitter
  and topic set): no keeper has staked and no switch was proposed, so no bond is at stake today.
- Ruled out: taken back without migrating: the keeper cannot unbond a locked bond; only the owner's disarm unlocks it.
- Same deployer: its three creations are the registry's token, this registry and a wallet delegate (nonces read at
  the block); the delegate has no leak proof. The other deployment, 0x2f118b5c, is its own entry.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000 and judged (task #3933, lead from #3906). The
  blocked-delivery issue of this contract is a separate card (PQ-35).

### Questions

- Copies at other addresses are not established: no bytecode scan was run; only the deployers' own creations were
  read.
