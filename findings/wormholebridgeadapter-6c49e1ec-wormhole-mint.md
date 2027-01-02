---
id: wormholebridgeadapter-6c49e1ec-wormhole-mint
format: 2
title: "Forged Wormhole messages mint POKT without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint POKT within its bridge limit; the fix is an upgrade, and no post-quantum verifier exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  name: "WormholeBridgeAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f#code
  proxy_of: "0xece4abe44dd13cc605725cc50b3b7bb6dd91864e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0197a01a7a64a215efefb06268a6fe939068edef"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the adapter to require a verifier that checks post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xece4abe44dd13cc605725cc50b3b7bb6dd91864e"
  file: "src/xPOKT/xERC20BridgeAdapter.sol"
  line: 88
  has: "xERC20.mint(user, amount);"
  says: "a delivered message mints the amount it states"
  for: [what, evidence-1]
- id: "only-relayer"
  source: "0xece4abe44dd13cc605725cc50b3b7bb6dd91864e"
  file: "src/xPOKT/WormholeBridgeAdapter.sol"
  line: 264
  has: "msg.sender == address(wormholeRelayer),"
  says: "only Wormhole's relayer may deliver"
  for: [what, notes]
- id: "trusted-rule"
  source: "0xece4abe44dd13cc605725cc50b3b7bb6dd91864e"
  file: "src/xPOKT/WormholeBridgeAdapter.sol"
  line: 268
  has: "isTrustedSender(sourceChain, senderAddress),"
  says: "and only from a trusted sender"
  for: [notes]
- id: "relayer"
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  fn: "wormholeRelayer()(address)"
  is: "0x27428dd2d3dd32a4d7f7c497eaaa23130d894911"
  says: "Wormhole's standard relayer"
  for: [what, evidence-2]
- id: "relayer-verifies"
  source: "0x90995dbd1aae85872451b50a569de947d34ac4ee"
  file: "contracts/relayer/wormholeRelayer/WormholeRelayerDelivery.sol"
  line: 67
  has: "getWormhole().parseAndVerifyVM(encodedDeliveryVAA);"
  says: "the relayer delivers what the core bridge verifies"
  for: [what, evidence-2]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: [19]
  is: 13
  says: "13 of the 19 guardians must sign"
  for: [what, evidence-2, justification]
- id: "guardians-ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "each guardian signature is recovered with ECDSA"
  for: [what, evidence-2]
- id: "trusted"
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  fn: "isTrustedSender(uint16,bytes32)(bool)"
  args: [30, "0x0000000000000000000000006c49e1ecfbe1ab0184ddf5f2200b58827293940f"]
  is: true
  says: "its twin on Base is a trusted sender"
  for: [what, notes]
- id: "registered-relayer"
  call: "0x27428dd2d3dd32a4d7f7c497eaaa23130d894911"
  fn: "getRegisteredWormholeRelayerContract(uint16)(bytes32)"
  args: [30]
  is: "0x000000000000000000000000706f82e9bb5b0813501714ab5974216704980e31"
  says: "the relayer on Base whose delivery messages count"
  for: [notes]
- id: "mint-limit"
  call: "0x764a726d9ced0433a8d7643335919deb03a9a935"
  fn: "mintingCurrentLimitOf(address)(uint256)"
  args: ["0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"]
  is: 50000000000000
  says: "the token lets this bridge mint 50,000,000 POKT now"
  for: [what, notes]
- id: "mint-limit-max"
  call: "0x764a726d9ced0433a8d7643335919deb03a9a935"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"]
  is: 100000000000000
  says: "and refills to this"
  for: [notes]
- id: "supply"
  call: "0x764a726d9ced0433a8d7643335919deb03a9a935"
  fn: "totalSupply()(uint256)"
  is: 17695911814295
  says: "the supply here is 17,695,911 POKT"
  for: [evidence-3, notes]
- id: "owner"
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  fn: "owner()(address)"
  is: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-safe"
  call: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "a Safe that needs 2 signatures"
  for: [notes]
- id: "proxy-admin"
  call: "0x0197a01a7a64a215efefb06268a6fe939068edef"
  fn: "owner()(address)"
  is: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  says: "the same Safe can upgrade the adapter"
  for: [justification, action, notes]
- id: "shut"
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  data: "0x6cf0e20800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000006c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  from: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  is: "0x"
  says: "the owner can stop trusting the sender on Base"
  for: [notes]
- id: "shut-other"
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  data: "0x6cf0e20800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000006c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9e105954787777acfde9659e3344c88bbd1267ef/wormhole-relayer-minters/run-1.txt"
  says: "the run on a fork: minted with test guardian keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9e105954787777acfde9659e3344c88bbd1267ef/wormhole-relayer-minters/WhRelayerMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the other ends, on six chains, mint POKT too; none has a lock box"
  for: [notes]
- id: token-owner
  call: "0x764a726d9ced0433a8d7643335919deb03a9a935"
  fn: "owner()(address)"
  is: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  says: "the same Safe owns the token, which sets the minting limit"
  for: [notes]
- id: own-sender
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  data: "0xd68d945b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  is: "0x"
  says: "the owner can trust another sender, whose genuine messages then mint"
  for: [what, justification, notes]
- id: own-sender-other
  call: "0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f"
  data: "0xd68d945b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: owner-list
  call: "0xa6830f8f02903b66900b61b887e31d5f9b691f55"
  fn: "getOwners()(address[])"
  is: ["0xb90754fb9f25c305f9cd936dd8ada40dbb65a1ec", "0xcc6e1f2a9339b2ac5624f83e970089005a174c70"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: owner-list-1
  code: "0xb90754fb9f25c305f9cd936dd8ada40dbb65a1ec"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-2
  code: "0xcc6e1f2a9339b2ac5624f83e970089005a174c70"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: POKT: 13 of 19 guardians on all six routes, within the mint limit; a 2-of-2 Safe can upgrade it; the run mints the supply again; no end has a lock box"
  claims: "a09c82ccba4f41f2899dda6d21fb3174dad2ffeed69a73b47652120dd2f6fb0f"
related: []
---

## What happens

This Wormhole bridge mints POKT on messages from Base and five more chains, up to a limit (50,000,000 now). A message counts once 13 of Wormhole's 19 guardians sign it with ECDSA keys. A quantum attacker needs 13 of those keys, or the two keys of the owner Safe, which can first trust its own sender.

## Evidence

- [Its code](https://etherscan.io/address/0xece4abe44dd13cc605725cc50b3b7bb6dd91864e#code) mints what a message from Wormhole's relayer states, if a trusted sender sent it.
- [The relayer](https://etherscan.io/address/0x90995dbd1aae85872451b50a569de947d34ac4ee#code) delivers what the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/9e105954787777acfde9659e3344c88bbd1267ef/wormhole-relayer-minters/run-1.txt), test guardian keys mint 17,695,911 POKT, the whole supply here again; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

Wormhole's relayer 0x27428dd2 verifies the delivery VAA with the core bridge (WormholeRelayerDelivery.sol line 67), which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of 19; the VAA must come from the relayer registered for the source chain. It then calls receiveWormholeMessages, which takes only the relayer (WormholeBridgeAdapter.sol line 264) and a trusted sender (line 268), decodes (to, amount) and mints through the xERC20 (xERC20BridgeAdapter.sol line 88). The token lets this bridge mint 50,000,000 POKT now, refilling toward 100,000,000.

Who can change it: the Safe 0xa6830f8f (2 of 2) owns the adapter, its proxy admin and the token; it can stop trusting senders, lower the minting limit or upgrade the adapter. So a shorter way in is both keys of that Safe.

Rating: no setting switches the verification to a post-quantum one; the fix is an upgrade once such a verifier exists: MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,190 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xece4abe44dd13cc605725cc50b3b7bb6dd91864e
- EIP-1967 admin slot at block 26,740,000: 0x0197a01a7a64a215efefb06268a6fe939068edef
- Sourcify for 0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f: verified, name TransparentUpgradeableProxy
- Sourcify for 0xece4abe44dd13cc605725cc50b3b7bb6dd91864e: verified, name WormholeBridgeAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the adapter itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys, signs a delivery VAA from the relayer registered for Base, and calls the relayer's deliver. With 12 signatures it is refused ("no quorum").
- Not run: the other trusted chains, BNB Chain, Polygon, Avalanche, Arbitrum and OP Mainnet. The same guardians sign for them.
- Where forged POKT can go: nowhere that pays out something else. On each of the six other chains the token mints too (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
