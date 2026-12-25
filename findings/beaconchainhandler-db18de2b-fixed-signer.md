---
id: beaconchainhandler-db18de2b-fixed-signer
format: 2
title: RaptorChain messages cannot run on Ethereum if the fixed relayer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the relayer account takes real code; its key is fixed and it is the one relayer registered.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  name: BeaconChainHandler
  project: raptorchain
  code: verified
  code_url: https://etherscan.io/address/0xdb18de2bec4ddf3b12b01193ae9d0a35141de159#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new handler with another relayer key for RaptorChain messages before the relayer's account takes
  real code.
evidence_level: source
checks:
- id: push
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  line: 490
  has: function pushBeacon(Beacon memory _beacon) public {
  says: pushBeacon is public with no caller modifier
  for:
  - evidence-1
  - what
- id: require
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 491
  - 498
  has: require(sigsMatched, "UNMATCHED_RELAYER_SIGNATURES");
  says: pushBeacon reverts unless the relayer signatures match, before it stores the beacon and runs its messages
  for:
  - evidence-1
  - what
- id: exec
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 472
  - 488
  has: recipient.call(
  says: each message of an accepted beacon is executed as a call on this chain
  for:
  - what
- id: recover
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 368
  - 371
  has: return ecrecover(hash, v, r, s);
  says: a relayer signature is recovered with ecrecover and nothing else
  for:
  - what
- id: match
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 379
  - 388
  has: controlSigMatch = (controlSigMatch || _controlReleased || (_controlSigner == addr));
  says: a match needs active relayers and the control signer, unless control was released
  for:
  - justification
  - what
- id: key
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 437
  - 438
  has: address bootstrapRelayer = 0xE12Ca65C7A260bF91687A2e1763FA603eCCd812a;
  says: the relayer address is a constant in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: control-set
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 329
  - 335
  has: controlSigner = bootstrapRelayer;
  says: the signer set's constructor makes that address the control signer and first relayer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: renounce
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 392
  - 397
  has: require(msg.sender == controlSigner, "UNMATCHED_CONTROL_SIGNER");
  says: the control signer can release its veto by a direct call; the function sets no new key
  for:
  - notes
- id: create
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 341
  - 344
  has: stakingToken.transferFrom(msg.sender, address(this), collateral)
  says: anyone who stakes the collateral can add a relayer
  for:
  - notes
- id: disable
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  lines:
  - 297
  - 300
  has: require(relayerInfo[operator].owner == msg.sender
  says: only a relayer's recorded owner can disable it
  for:
  - notes
- id: miner
  source: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  file: BeaconChainHandler.sol
  line: 462
  has: '!= _beacon.miner'
  says: the beacon's miner signature is compared with the miner the beacon names
  for:
  - notes
- id: set
  call: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  fn: relayerSet()(address)
  is: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  says: the signer set this contract asks
  for:
  - evidence-3
- id: control
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: controlSigner()(address)
  is: '0xe12ca65c7a260bf91687a2e1763fa603eccd812a'
  says: the control signer at the block
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: released
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: controlSignerReleased()(bool)
  is: 'false'
  says: control is not released
  for:
  - evidence-3
  - what
- id: active-count
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: activeRelayers()(uint256)
  is: '1'
  says: one relayer is active
  for:
  - evidence-3
  - justification
- id: key-active
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: getActiveness(address)(bool)
  args:
  - '0xe12ca65c7a260bf91687a2e1763fa603eccd812a'
  is: 'true'
  says: the control signer is that active relayer
  for:
  - evidence-3
  - justification
- id: sig-passes
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: recoverRelayerSigs(bytes32,bytes[])(uint256,bool)
  args:
  - '0xe545974ebbe254b8315309d8b808f030bc2344c8b6fca74e72913dc241d26678'
  - - '0x77b3203443a24ba45efd22d80ffbbf4691340d22724172c6a138c92c0586be130a4bc36dea487b5b4864c607ac404732fd3e7af2f6794634ac077252038d321b1c'
  is:
  - 1
  - true
  says: the last beacon's stored signature passes the signer set's check at the block
  for:
  - what
- id: no-sig
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: recoverRelayerSigs(bytes32,bytes[])(uint256,bool)
  args:
  - '0xe545974ebbe254b8315309d8b808f030bc2344c8b6fca74e72913dc241d26678'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 0
  - false
  says: a signature that recovers nobody gives no match
  for:
  - what
- id: key-code
  code: '0xe12ca65c7a260bf91687a2e1763fa603eccd812a'
  is: empty
  says: the relayer account has no code at the block
  for:
  - action
  - what
- id: renounce-call
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  data: '0xeb7d5858'
  from: '0xe12ca65c7a260bf91687a2e1763fa603eccd812a'
  is: 0x
  says: the control signer could release its veto at the block
  for:
  - notes
- id: length
  call: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  fn: chainLength()(uint256)
  is: '7'
  says: seven beacons are stored, the genesis one included
  for:
  - what
- id: last-date
  storage: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e5c2'
  is: '0x00000000000000000000000000000000000000000000000000000000631dd613'
  says: the last beacon's timestamp, 2022-09-11
  for:
  - notes
- id: stake-token
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: stakingToken()(address)
  is: '0xce310ec5f864f61cca78da3a114dfb5a51ecef4a'
  says: relayers stake this token
  for:
  - notes
- id: collateral
  call: '0xbbcbaec74d585dd6317f4c66bbad0082473f6e19'
  fn: collateral()(uint256)
  is: '1000000000000000000000000'
  says: a new relayer stakes 1,000,000 tokens
  for:
  - notes
- id: supply
  call: '0xce310ec5f864f61cca78da3a114dfb5a51ecef4a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the staking token has no supply on Ethereum
  for:
  - notes
- id: token-bridge
  call: '0xce310ec5f864f61cca78da3a114dfb5a51ecef4a'
  fn: bridge()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the staking token has no bridge set
  for:
  - notes
- id: team
  ref: https://github.com/raptor-finance/raptorchain/blob/9864c296ca88bdd03eddb1ba1ad14d2203637e96/bscPusher.py#L21
  says: RaptorChain's own beacon pusher names this address for Ethereum
  for:
  - project
- id: genesis-name
  call: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  data: '0x67fdf7890000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000062d842c05361792068656c6c6f20746f20526170746f72436861696e204d61696e6e6574e1ffbed45ab5c4adbb363ea48519877f11988d56748bfa76b5845fac371bfc3c00000000000000000000000000000000000000000000000000000000000000006d67128e8d7bad0e670cf5843cffb0b095ca79b014a386b7e41500eed20df0340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'beacons(0) returns the genesis beacon, whose message reads Say hello to RaptorChain Mainnet'
  for:
  - project
- id: r-len-2023
  call: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  fn: chainLength()(uint256)
  is: '7'
  says: the same seven beacons were already stored at block 16,964,150, in April 2023
  at: 16964150
  for:
  - what
- id: r-dismissed-1
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0xb22437759da2e56aa68b20c6c5b9f2a6b30a3fea06f0e4e0d4db865f2332d6cc'
  from: 16926936
  to: 16928936
  count: 3
  says: 'beacons sent in this window: 3 message(s) dismissed as naming another chain'
  for:
  - notes
- id: r-executed-1
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0x6eb7af0fe8761c066484ab6b41c49a1eecb9025e21f258e3e7f0ef3631d67b4a'
  from: 16926936
  to: 16928936
  count: 0
  says: no message was executed in this window
  for:
  - notes
- id: r-dismissed-2
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0xb22437759da2e56aa68b20c6c5b9f2a6b30a3fea06f0e4e0d4db865f2332d6cc'
  from: 16960618
  to: 16960620
  count: 2
  says: 'beacons sent in this window: 2 message(s) dismissed as naming another chain'
  for:
  - notes
- id: r-executed-2
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0x6eb7af0fe8761c066484ab6b41c49a1eecb9025e21f258e3e7f0ef3631d67b4a'
  from: 16960618
  to: 16960620
  count: 0
  says: no message was executed in this window
  for:
  - notes
- id: r-dismissed-3
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0xb22437759da2e56aa68b20c6c5b9f2a6b30a3fea06f0e4e0d4db865f2332d6cc'
  from: 16964150
  to: 16964150
  count: 1
  says: 'beacons sent in this window: 1 message(s) dismissed as naming another chain'
  for:
  - notes
- id: r-executed-3
  logs: '0xdb18de2bec4ddf3b12b01193ae9d0a35141de159'
  topic: '0x6eb7af0fe8761c066484ab6b41c49a1eecb9025e21f258e3e7f0ef3631d67b4a'
  from: 16964150
  to: 16964150
  count: 0
  says: no message was executed in this window
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db18de2b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''move the bridge to it'' is unproven; the bridged token has no bridge or operator set
    and the data feed''s operator cannot change. Say: Deploy a new handler with another relayer key, and use it
    for RaptorChain messages, before the relayer account takes real code.; title: messages to Ethereum do not run
    now, so they do not ''stop''; all six sent so far named another chain and were dismissed. Say: RaptorChain messages
    cannot run on Ethereum if the fixed relayer takes real code. What happens sh (the card was edited after this
    answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on title and action; both corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on title and action; both corrected"
  claims: "b24119d9590ee26bc44ebef823879071101d48ff92aef4d30dccc7888682934c"
- who: "skylenet:T-01a2a2ea-f18b-7197-a32e-8f9efaa4ae26, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project raptorchain is backed by beacons(0) on chain reading Say hello to RaptorChain Mainnet; all checks pass on the node."
  claims: "7ec61c07d22d23b6822933a330c252508c9a739cf194b37d7c629ce21d7f2a71"
related: []
---

## What happens

This contract runs RaptorChain messages on Ethereum when a beacon has its relayer's signature; anyone may submit one. That key is fixed in the code. If its account takes real code, new beacons fail, and users cannot make it vouch. The path is open, but no beacon was added since April 2023.

## Evidence

- [pushBeacon](https://etherscan.io/address/0xdb18de2bec4ddf3b12b01193ae9d0a35141de159#code) has no caller check and reverts unless the relayer signatures match.
- [The code](https://etherscan.io/address/0xdb18de2bec4ddf3b12b01193ae9d0a35141de159#code) fixes the relayer's address and sets it as control signer at deployment.
- [The signer set](https://etherscan.io/address/0xbbcbaec74d585dd6317f4c66bbad0082473f6e19#code) lists one active relayer, the control signer.

## Reviewer notes

### Mechanism

pushBeacon (lines 490-500) checks the beacon, passes its hash and relayer signatures to the RelayerSet this contract deployed, and reverts unless recoverRelayerSigs reports a match. That function (lines 373-390) recovers each signature with a plain ecrecover, counts active relayers, and needs a majority plus the control signer's signature unless control was released. Both the first relayer and the control signer are the address written at line 437. A failed recovery gives the zero address, which is not a relayer, so the push reverts and the beacon's messages do not run. controlSigner is assigned at line 334 only; there is no proxy. The control signer can call renounceControlSigner directly, also after its account takes real code. That drops its veto but does not replace it as a relayer: it stays the one active relayer, and with no owner recorded for it disableRelayer refuses everyone. Others can join through createRelayer with a stake of 1,000,000 RPTR; two more would form a majority without it. At the block that token has no supply on Ethereum and no bridge set, so nobody can stake until its owner sets one. The beacon's miner also signs (line 462), but the beacon names its own miner, so another miner can take over. Seven beacons are stored, the genesis one included; the last is dated 2022-09-11 and no beacon was added after 2 April 2023. The six after genesis each carried one message for another chain, which was dismissed, so none has run here yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a relayer with code: recoverSig is a bare ecrecover (lines 368-371).
- Ruled out: a setter or upgrade for the key: controlSigner is written in the constructor (line 334); the contract is not a proxy.
- Ruled out: a way round the key by a direct call: renounceControlSigner answers the control signer, but the one active relayer is still that same account and the staking token has no supply at the block.
- Ruled out: a relayer that already has real code: its account has no code at the block.
- Ruled out: a closed path: no pause exists, control is not released, and the last beacon's stored signature still passes the signer set's check.
- Ruled out: a fixed gas amount: ecrecover is the plain Solidity call (lines 370 and 462).
- Ruled out: a claim on holdings: the card makes none; the token list was not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
