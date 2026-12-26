---
id: contract-c352c9a4-signature-rechecked
format: 2
title: Celer ledger peers moving to real code can void co-signed channel states
status: confirmed
severity: CRITICAL
justification: "A peer that relied on a co-signed state loses what it was paid, and nobody can change the ledger."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0e923b9870bcd13cb30937931a5bf4633963fefa268c1edee8158ebbe787c430.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Open no channels through this ledger: none is open today, and nobody can change its signature check."
evidence_level: bytecode
checks:
- id: library
  bytecode: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  has: 736cba6f52ea367ca8f3e53a7b4bcccf67e977b312
  says: the ledger delegatecalls a fixed LedgerOperation library
  for:
  - what
  - evidence-1
  - upgradeable
- id: library-code
  code: '0x6cba6f52ea367ca8f3e53a7b4bcccf67e977b312'
  is: contract
  says: the library is deployed code
  for:
  - evidence-1
- id: cosig
  source: '0x6cba6f52ea367ca8f3e53a7b4bcccf67e977b312'
  file: LedgerChannel.sol
  line: 1609
  has: if (addr != _c.peerProfiles[i].peerAddr) {
  says: each of the two signatures must recover to the stored peer
  for:
  - what
  - evidence-1
  - justification
- id: settle-cosig
  source: '0x6cba6f52ea367ca8f3e53a7b4bcccf67e977b312'
  file: LedgerChannel.sol
  line: 2386
  has: require(c._checkCoSignatures(stateHash, sigs), "Check co-sigs failed");
  says: every non-empty state in a settlement needs both peers' signatures
  for:
  - what
  - evidence-1
  - justification
- id: confirm-pays
  source: '0x6cba6f52ea367ca8f3e53a7b4bcccf67e977b312'
  file: LedgerChannel.sol
  line: 2512
  has: '[peerProfiles[0].peerAddr, peerProfiles[1].peerAddr],'
  says: after the deadline the stored balances are paid to the peers
  for:
  - what
  - justification
- id: intend
  selector: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: intendSettle(bytes)
  says: a peer starts a unilateral settlement with co-signed simplex states
  for:
  - what
  - evidence-1
- id: confirm
  selector: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: confirmSettle(bytes32)
  says: after the deadline the stored balances are paid
  for:
  - what
  - justification
- id: snapshot
  selector: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: snapshotStates(bytes)
  says: peers can record co-signed states on chain
  for:
  - action
  - notes
- id: wallet
  call: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: getCelerWallet()(address)
  is: '0x639C326F68F0F90BE71214B696c0a5d483930B71'
  says: the wallet that holds this ledger's channel deposits
  for:
  - evidence-2
  - whose
- id: wallet-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x639C326F68F0F90BE71214B696c0a5d483930B71'
  is: '0'
  says: the channel wallet holds no ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: owner()(address)
  is: '0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
  says: the owner address
  for:
  - admin
- id: no-upgrade
  selector: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: no-channels
  call: '0x639c326f68f0f90be71214b696c0a5d483930b71'
  fn: walletNum()(uint256)
  is: '0'
  says: the channel wallet has never created a channel
  for:
  - what
  - evidence-2
  - action
  - notes
- id: open-funded
  call: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  data: '0x93b7b3ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000d40a4c0a410a02080112200a14317b0b6b0e320368a3b5deedc58653aa0e342ac612080de0b6b3a764000012190a149add95b696bbbbcab9846eff99b8fa432cbb7ae112010010ffc1d72f186420001241ca5790bb462bc31501b5454e45ee3363a9ab48a20c49babbfa44c48f444823641695c956531154873ae3db3be31e9d4b649979c66259b387b4f75db3d3189f701b1241706712430938541059523a405856c5ae1416405d65e21534bf318832e6ce4f0814f76aab00f276a8b3b104d54926d4020bfc8ac3041cad47c940d4b6c29c53b91b000000000000000000000000'
  from: '0xbe0eb53f46cd790cd13851d5eff43d12404d33e8'
  value: '1000000000000000000'
  is: '0x'
  says: two stand-in peers can open a channel here today with 1 ETH in it
  for:
  - what
  - justification
  - notes
- id: open-other-key
  call: '0xc352c9a47eb1db9f4eea4e3a5e03c937e6bd0d35'
  data: '0x93b7b3ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000d40a4c0a410a02080112200a14317b0b6b0e320368a3b5deedc58653aa0e342ac612080de0b6b3a764000012190a149add95b696bbbbcab9846eff99b8fa432cbb7ae112010010ffc1d72f186420001241ca5790bb462bc31501b5454e45ee3363a9ab48a20c49babbfa44c48f444823641695c956531154873ae3db3be31e9d4b649979c66259b387b4f75db3d3189f701b12412aee2e3278da9ba85d27a0e3e1ccc73689d42f4c58a52386b8034d2e943889972f47ab998c5e771c8126499bb4d7a28617e429049bcab3b7ae8fe33f80c458f41c000000000000000000000000'
  from: '0xbe0eb53f46cd790cd13851d5eff43d12404d33e8'
  value: '1000000000000000000'
  reverts_with: Check co-sigs failed
  says: the same request with another key's signature is refused
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: same library checks at LedgerChannel 1609 and 2386; no upgrade path; the relying peer can't make the other's code vouch; walletNum is 0, but two peers can open and fund one today (run)"
  claims: "292e301ae54870e51f9938d644d85558f4fc94c723dc8e3e035c57fa8635ad3e"
related: []
---

## What happens

A Celer ledger settles a dispute on the last states both peers signed. A peer can put an old one on chain in its own call; the answer, a newer state, needs that peer's signature too. If it takes real code, the answer fails and the old balances are paid. No channel was ever opened here.

## Evidence

- [intendSettle](code/0e923b9870bcd13cb30937931a5bf4633963fefa268c1edee8158ebbe787c430.sol) needs both peers' signatures for every non-empty state; confirmSettle pays after the deadline.
- [The channel wallet](https://etherscan.io/address/0x639C326F68F0F90BE71214B696c0a5d483930B71) has no channel and no ETH; the ledger's owner can only set balance limits and cannot upgrade it.

## Reviewer notes

### Mechanism

intendSettle delegates to the LedgerOperation library, where _checkCoSignatures recovers both peers' signatures for every non-null state; a null state can be started by one peer. confirmSettle pays the stored balances after the deadline. A peer whose account has real code can vouch for its own old state in its own call, but the counterparty's newer state carries that peer's signature, which its code gains by refusing; the old balances are paid. For this build, the verified LedgerOperation library recovers each peer's signature with ecrecover.

### Checks

- Header facts: this address alone, at block 26,660,000; the LedgerOperation library is fixed in the code.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it can only set balance limits and transfer ownership; there is no upgrade function.
- The channel wallet 0x639C326F68F0F90BE71214B696c0a5d483930B71 has created no channel (walletNum) and holds no ETH at the block, and an index of mainnet transfers shows no ERC-20 token ever reaching it or the ledger. Any two peers can still open and fund a channel here, up to 20 ETH: run at the block with stand-in keys (open-funded). The live ledger, 0x4f7f56d5, has its own card.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
- 2026-12-26: #3916: confirmed by another reader. It now says that no channel was ever opened; rated CRITICAL as the live ledger is: no update path, and the peer that relied on a state loses.
- 2026-12-26: rated by its design, as the owner's census session ruled for unused contracts (#5330): value can still come in, so CRITICAL stands.
