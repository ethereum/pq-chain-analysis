---
id: wormholebridgeadapter-734abbce-guardian-signatures
format: 2
title: Moonwell's Wormhole adapter mints WELL on forgeable guardian signatures
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures mint WELL to any address; the fix is a Moonwell governance vote or the guardians moving.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7"
  name: "WormholeBridgeAdapter"
  project: moonwell
  label:
  code: verified
  code_url: https://etherscan.io/address/0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7#code
  proxy_of: "0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7f566868659b683a3bb06fb6747053fc06243cee"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: By governance vote, switch the adapter to a post-quantum verifier once one exists, or remove it from WELL's minters.
evidence_level: source
checks:
- id: verify
  source: '0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29'
  file: src/xWELL/WormholeBridgeAdapter.sol
  lines:
  - 455
  - 456
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole
  says: the adapter has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: mint
  source: '0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29'
  file: src/xWELL/xERC20BridgeAdapter.sol
  line: 89
  has: xERC20.mint(user, amount);
  says: the adapter mints WELL to the recipient named in the message
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: token
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: xERC20()(address)
  is: '0xa88594d404727625a9437c3f886c7643872296ae'
  says: the adapter mints the WELL token
  for:
  - what
  - evidence-2
- id: supply
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: totalSupply()(uint256)
  is: '133082919993805404471419350'
  says: WELL's supply is 133,082,919.99 tokens at the block
  for:
  - whose
  - notes
- id: core
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the adapter verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: owner
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: owner()(address)
  is: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  says: the Moonwell cross-chain governor owns the adapter
  for:
  - action
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-3
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-3
  - justification
- id: project
  ref: https://github.com/moonwell-fi/moonwell-contracts-v2/blob/a1678882e027ce3e78ce0dcfa9f905a6856a512b/src/xWELL/WormholeBridgeAdapter.sol
  says: Moonwell's own repository holds this adapter's source at that commit
  for:
  - project
- id: trusted-emitter
  source: '0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29'
  file: src/xWELL/WormholeBridgeAdapter.sol
  line: 460
  has: isTrustedSender(vm.emitterChainId, vm.emitterAddress),
  says: the adapter acts only on a message from a trusted emitter
  for:
  - what
  - notes
- id: replay
  source: '0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29'
  file: src/xWELL/WormholeBridgeAdapter.sol
  line: 472
  has: SequenceReplayProtectionLib.replayProtect(
  says: each message sequence is used once
  for:
  - notes
- id: senders-base
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: allTrustedSenders(uint16)(bytes32[])
  args:
  - '30'
  is:
  - '0x000000000000000000000000734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  says: on Base (Wormhole chain 30) the trusted emitter is the adapter's own address
  for:
  - notes
- id: senders-op
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: allTrustedSenders(uint16)(bytes32[])
  args:
  - '24'
  is:
  - '0x000000000000000000000000734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  says: on Optimism (Wormhole chain 24) the trusted emitter is the adapter's own address
  for:
  - notes
- id: senders-moonbeam
  call: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  fn: allTrustedSenders(uint16)(bytes32[])
  args:
  - '16'
  is:
  - '0x000000000000000000000000734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  says: on Moonbeam (Wormhole chain 16) the trusted emitter is the adapter's own address
  for:
  - notes
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-3
- id: quorum-19
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a set of 19 guardians needs 13 signatures
  for:
  - what
  - evidence-3
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: symbol()(string)
  is: WELL
  says: the minted token is WELL
  for:
  - what
  - evidence-2
- id: mint-paused
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: src/xWELL/xWELL.sol
  line: 154
  has: function mint(address user, uint256 amount) public override whenNotPaused {
  says: WELL's mint stops while the token is paused
  for:
  - notes
- id: paused
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: paused()(bool)
  is: false
  says: WELL is not paused, so the adapter can mint
  for:
  - what
  - notes
- id: pause-used
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: pauseUsed()(bool)
  is: false
  says: WELL's pause guardian has not used its one pause
  for:
  - notes
- id: mint-limit
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: src/xWELL/xERC20.sol
  line: 65
  has: _depleteBuffer(msg.sender, amount);
  says: each mint draws on the calling bridge's rate-limit buffer
  for:
  - notes
- id: buffer
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: buffer(address)(uint256)
  args:
  - '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  is: 50000000000000000000000000
  says: the adapter can mint 50 million WELL at once at the block
  for:
  - what
  - notes
- id: buffer-cap
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: bufferCap(address)(uint256)
  args:
  - '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  is: 100000000000000000000000000
  says: the adapter's buffer cap is 100 million WELL, midpoint 50 million
  for:
  - notes
- id: rate
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: rateLimitPerSecond(address)(uint256)
  args:
  - '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  is: 1158000000000000000000
  says: the buffer refills at 1,158 WELL a second, about 100 million a day
  for:
  - what
  - notes
- id: max-supply
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: maxSupply()(uint256)
  is: 5000000000000000000000000000
  says: WELL's supply can grow to 5 billion
  for:
  - notes
- id: held-well
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  is: 0
  says: the adapter holds no WELL; it mints, it does not release a balance
  for:
  - whose
  - notes
- id: token-owner
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: owner()(address)
  is: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  says: the Moonwell governor owns WELL, and so sets its bridges and limits
  for:
  - action
  - notes
- id: remove-bridge
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: src/xWELL/xWELL.sol
  line: 248
  has: function removeBridge(address bridge) external onlyOwner {
  says: WELL's owner can remove a bridge from its minters
  for:
  - action
- id: admin-owner
  call: '0x7f566868659b683a3bb06fb6747053fc06243cee'
  fn: owner()(address)
  is: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  says: the Moonwell governor owns the proxy admin that upgrades the adapter
  for:
  - action
  - admin
  - notes
- id: governor-impl
  storage: '0x8769b70ac7c93af0e75de0d69877709b66d75838'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000078c504b6c0ea2adbf6a58b208c9888f3692db169'
  says: the governor runs implementation 0x78c504b6, MultichainGovernorV2
  for:
  - notes
- id: no-setter
  source: '0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29'
  file: src/xWELL/WormholeBridgeAdapter.sol
  lines:
  - 185
  - 187
  has: wormhole = IWormhole(_wormhole);
  says: the core bridge address is written only by the one-time initializeV3
  for:
  - notes
- id: init-version
  storage: '0x734abbce07679c9a6b4fe3bc16325e028fa6dbb7'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the adapter is initialized to version 5, so initializeV3 cannot run again
  for:
  - notes
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeVAAv1 (WormholeBridgeAdapter.sol:452-491) trusts parseAndVerifyVM (13-of-19 ecrecover, Messages.sol:54,93) then mints WELL; live: paused false, buffer 50M"
  claims: "e3178d7c49ada41008298966e8be66d2dffe9404c0b57c432ca55606e38c6fe7"
related:
- wormhole-98f3c9e6-guardian-signatures
- multichaingovernorv2-8769b70a-guardian-votes
---

## What happens

Moonwell's Wormhole adapter mints WELL to the recipient named in a transfer message once Wormhole's core bridge accepts it, which takes 13 of 19 guardian ECDSA signatures. A quantum attacker with 13 keys can mint 50 million WELL at once, and about 100 million more a day, to any address.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the message and checks its emitter before the adapter acts.
- [_bridgeIn](https://etherscan.io/address/0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29#code) mints [WELL](https://etherscan.io/token/0xa88594d404727625a9437c3f886c7643872296ae) to the message's recipient; WELL's supply is 133,082,919.99 tokens.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ecrecover and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (WormholeBridgeAdapter.sol 452-491) is permissionless. It calls wormhole.parseAndVerifyVM (455-457), requires the emitter to be a trusted sender (459-462): the adapter's own address on Moonbeam (16), Optimism (24) and Base (30). It marks the VAA hash used and applies sequence replay protection (465-476), requires the target chain to be this one (484-487), and calls _bridgeIn, which calls xERC20.mint(user, amount) (xERC20BridgeAdapter.sol 89). WELL's mint is whenNotPaused and draws on the adapter's rate-limit buffer: 50 million at the block, refilling at 1,158 WELL a second toward a 50 million midpoint (cap 100 million), up to a 5 billion maximum supply. A forger with 13 guardian keys signs a transfer as a trusted emitter with a fresh sequence; the limit slows the mint but does not stop it. The core bridge accepts 13 of the 19 keys of set 7 with ecrecover and is upgraded only by guardian messages (see its card). The adapter has no setter for wormhole: initializeV3 (185-188) is its only write and the adapter is at version 5. The proxy admin 0x7f566868 upgrades it and the Moonwell governor owns that admin, the adapter and WELL, so a governance vote can upgrade the adapter, remove its trusted emitters, or remove it from WELL's minters. That governor's vote counts also arrive by guardian-signed messages (see its card).

### Checks

- eth_getCode at block 26,600,000: 2,643 bytes; EIP-1967 implementation 0x826d8ecd; EIP-1967 admin 0x7f566868, a ProxyAdmin (Sourcify) whose owner() is the governor 0x8769b70a.
- Sourcify: the proxy is TransparentUpgradeableProxy; the implementation is WormholeBridgeAdapter; WELL's implementation 0xb84543e0 is xWELL; the governor's implementation 0x78c504b6 is MultichainGovernorV2.
- Holdings at the block: 0 ETH (eth_getBalance) and 0 WELL; the adapter mints and holds no pool, so basis is held and value $0. WELL is not in the priced list, so the mintable amount is not priced.
- Guards read: WELL paused() false, pauseUsed() false (its guardian 0x5b710010 can pause once, which stops an attack it sees but does not fix the path); buffer, cap, rate and max supply as above; trusted senders read on chains 16, 24 and 30.
- Ruled out: another verifier. The only signature check on the path is parseAndVerifyVM.
- Rated MEDIUM like the Wormhole NTT manager and MayanSwift cards: a Moonwell governance vote or the guardians moving fixes it.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: checked for #2178 against Sourcify source and the node at the block: added the emitter, replay and target guards, the trusted senders, WELL's pause, rate limit and owner, the proxy admin owner, the guardian set and quorum, and the holdings; basis set to held, xWELL renamed WELL as the token's symbol reads; MEDIUM kept, as a Moonwell governance vote can switch or remove the adapter.
