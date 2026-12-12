---
id: wormholebridgeadapter-734abbce-guardian-signatures
format: 2
title: Moonwell's Wormhole adapter mints xWELL on forgeable guardian signatures
status: candidate
severity: MEDIUM
justification: Forged guardian signatures mint xWELL to any address; the fix needs the guardians and a Moonwell proxy upgrade.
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
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge and this adapter to check them.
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
  says: the adapter mints xWELL to the recipient named in the message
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
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Moonwell's Wormhole adapter mints xWELL to a recipient when 13 of the 19 guardians sign the transfer VAA. A quantum attacker who recovers 13 guardian keys can sign a message that mints xWELL to any address, diluting holders.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the VAA before the adapter acts.
- The adapter's [_bridgeIn](https://etherscan.io/address/0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29#code) calls xERC20.mint on the recipient; WELL's supply is 133,082,919.99 tokens.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (WormholeBridgeAdapter.sol 452-...) calls wormhole.parseAndVerifyVM (455-456), requires the emitter to be a trusted sender, applies sequence replay protection, checks the target chain, decodes (to, amount, targetChainId), and calls _bridgeIn (xERC20BridgeAdapter.sol 84-89), which calls xERC20.mint(user, amount) (89). The token is 0xa88594d404727625a9437c3f886c7643872296ae (WELL), supply 133,082,919.99 at the block. The adapter's wormhole is 0x98f3c9e6; the core accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). The adapter is a TransparentUpgradeableProxy with admin 0x7f566868659b683a3bb06fb6747053fc06243cee; its owner is Moonwell's MultichainGovernorV2 0x8769b70ac7c93af0e75de0d69877709b66d75838. The proxy admin can upgrade the adapter, and the guardians must move to post-quantum keys and upgrade the core bridge before the adapter can check them.

### Checks

- eth_getCode at block 26,600,000: 2,643 bytes; EIP-1967 implementation 0x826d8ecd5e9ec46a63f1b0a2da7a8929a8590c29; EIP-1967 admin 0x7f566868659b683a3bb06fb6747053fc06243cee; upgradeable yes by the admin slot.
- Sourcify: the proxy is TransparentUpgradeableProxy; the implementation is WormholeBridgeAdapter.
- xERC20() is 0xa88594d404727625a9437c3f886c7643872296ae; totalSupply() 133,082,919,993,805,404,471,419,350 (18 decimals). The header value is $0 because WELL is not in tools/tokens.json; the supply is the dilution base, not a balance held by the adapter.
- owner() is 0x8769b70ac7c93af0e75de0d69877709b66d75838, Moonwell's MultichainGovernorV2 (see the governor's card).
- Ruled out: another verifier. wormhole is a public variable set at initialization; the only signature check on the path is parseAndVerifyVM at 455-456.
- Not read: who controls the proxy admin 0x7f5668; the admin slot is a contract.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
