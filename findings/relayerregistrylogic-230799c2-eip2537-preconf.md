---
id: relayerregistrylogic-230799c2-eip2537-preconf
format: 2
title: Highway's relayer registry checks BLS proofs of possession for its signing keys
status: confirmed
severity: MEDIUM
justification: 'Relayer keys it registers sign messages the executor pays on; their secrets follow from the keys. The proxy upgrades.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9"
  name: "RelayerRegistryLogic"
  project: highway
  label:
  code: verified
  code_url: https://etherscan.io/address/0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9#code
  proxy_of: "0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2"
  copies: 1
  family: highway-registry
  upgradeable: "yes"
  admin: "0x87767893f12be975f0a1c54259041f95dbf1b56f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last: 2026-12-15
impact: funds-loss
action: Upgrade the registry and executor to post-quantum relayer keys before the escrow grows.
evidence_level: source
checks:
- id: pop-register
  source: "0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2"
  file: RelayerRegistryLogic.sol
  line: 141
  has: _verifyPop(blsPublicKey, popSignature);
  says: registering a relayer needs an on-chain BLS proof of possession of its key
  for: [what, evidence-1, justification]
- id: pop-rotate
  source: "0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2"
  file: RelayerRegistryLogic.sol
  line: 218
  has: _verifyPop(newBlsPublicKey, popSignature);
  says: a rotated key also proves possession on chain
  for: [notes]
- id: pop-check
  source: "0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2"
  file: RelayerRegistryLogic.sol
  line: 406
  has: function _verifyPop(bytes calldata blsPublicKey, bytes calldata popSignature) internal view {
  says: the proof of possession is checked in the library over the EIP-2537 precompiles
  for: [what, evidence-1]
- id: team
  source: "0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2"
  file: src/libraries/BridgeConstants.sol
  line: 69
  has: bytes public constant BLS_POP_DOMAIN = "highway:bls-pop:v1";
  says: the proof-of-possession domain names Highway
  for: [project]
- id: storage-tie
  storage: "0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000efd426a93a1e9fff9474de27b876789bdb2fded8"
  says: the facade's slot 1 names the RelayerRegistryStorage contract at 0xefd4…ded8
  for: [notes]
- id: executor-tie
  storage: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  slot: 3
  is: "0x000000000000000000000000efd426a93a1e9fff9474de27b876789bdb2fded8"
  says: the filed Highway executor reads relayers from the same storage contract this registry writes
  for: [justification, notes, action]
- id: fresh-registration
  tx: "0xfa0a826e2b139c8500f35bc58eb1fbbcdaea9ccb37aea7b9d668fc50d58ec5c4"
  to: "0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9"
  ok: true
  says: a relayer was registered through this facade on 2026-12-15
  for: [evidence-2]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "1483b9362fd9dea00e730897e0693bbf67e2494caa00f22fa3b34f56fade6df8"
related: []
---

## What happens

Highway's relayer registry takes a relayer's BLS12-381 key with an on-chain proof of possession; the executor aggregates these keys to pay out bridge messages. Recovering enough relayer keys fakes the committee's signature and releases the escrow; the proxy can adopt a new registry.

## Evidence

- [registerRelayer](https://etherscan.io/address/0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9#code) verifies a BLS proof of possession on chain before writing the key.
- The [filed Highway executor](https://etherscan.io/address/0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc#code) pays out on an aggregate BLS signature of the keys this registry stores.

## Reviewer notes

### Mechanism

`registerRelayer` (line 97) validates the 128-byte G1 key, checks uniqueness, then `_verifyPop` (line 141, defined at 406) runs the proof of possession through the shared BLS12381 library (the same library the executor card cites at libraries/BLS12381.sol line 249 for the pairing precompile). The proxy delegatecalls this logic; its storage slots name the Authorization (slot 0, 0x9047…30b5), RelayerRegistryStorage (slot 1, 0xefd4…ded8) and ActiveSetProxy (slot 3, 0xad9c…7187) contracts.

### Checks

- eth_getCode at block 26,438,999: 1,428 bytes
- EIP-1967 implementation slot at block 26,438,999: 0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2
- EIP-1967 admin slot at block 26,438,999: 0x87767893f12be975f0a1c54259041f95dbf1b56f
- Sourcify/Blockscout/Routescan for 0x230799c2cbe4cdd5d8165fce364cd7a1c61182a9: verified, name RelayerRegistryProxy
- Sourcify/Blockscout/Routescan for 0xd640787ee67e36ba2d728363e9b8ebfd49f9a1d2: verified, name RelayerRegistryLogic
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and MEDIUM rating re-judged against the classical-exposure rubric (the proxy upgrades, so the fix is a contract upgrade; a fresh registration on 2026-12-15 shows the registry in use). The escrow impact is carried by the filed executor card this registry feeds.
