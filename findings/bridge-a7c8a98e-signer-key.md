---
id: bridge-a7c8a98e-signer-key
format: 2
title: "Bridge releases and mints on one authority key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes all deposits; that key can sign an upgrade to a new check, and it is in use."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa7c8a98e276b89fb757faa6759240b6a51dd491f#code
  proxy_of: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the authority sign an upgrade that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Authority.sol"
  lines: [39, 40]
  has: "ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);"
  says: "each signature is recovered with ECDSA and must equal the stored authority at its index"
  for: [evidence-1, what, justification, action]
- id: "quorum"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Authority.sol"
  line: 52
  has: "return sigLength >= (allKeys * 2) / 3 + 1;"
  says: "a message needs signatures from two thirds of the authorities plus one"
  for: [evidence-1, what, justification, action]
- id: "bridgein"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/BridgeIn.sol"
  lines: [24, 27]
  has: "(bool isValid, string memory reason) = verifyMessage(message, messageHash);"
  says: "bridgeIn releases or mints tokens only for a message the authorities signed"
  for: [what]
- id: "rotate"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Governance.sol"
  lines: [23, 29]
  has: "setAuthorities(keys);"
  says: "changeAuthorities installs a new authority set from a governance message the current authorities signed"
  for: [evidence-2, what]
- id: "upgrade"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Governance.sol"
  lines: [37, 46]
  has: "_upgradeToAndCall(bu.newImplementation, bu.init, false);"
  says: "upgrade changes the implementation on a governance message the authorities signed"
  for: [what, upgradeable]
- id: "owner-fns"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Admin.sol"
  lines: [65, 80]
  has: "function pause() external whenNotPaused onlyOwner"
  says: "the owner's functions configure token bridges and pause; none sets authorities"
  for: [what]
- id: "no-upgradeto"
  selector: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  fn: "upgradeTo(address)"
  absent: true
  says: "the implementation has no direct upgradeTo"
  for: [what]
- id: "no-upgradetoandcall"
  selector: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the implementation has no direct upgradeToAndCall"
  for: [what]
- id: "auth-len"
  call: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  fn: "authoritiesLength()(uint256)"
  is: 1
  says: "the authority set holds one key"
  for: [evidence-2, what]
- id: "auth-0"
  call: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  fn: "getAuthority(uint256)(address)"
  args: [0]
  is: "0x8ad12ece771fa4e1ccf310ccf1c8948d57fd116e"
  says: "the one authority key"
  for: [evidence-2, what]
- id: "owner"
  call: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  fn: "owner()(address)"
  is: "0x7c63e722a7d3ca4fafc29270d82b07e6b07fc564"
  says: "the owner, who can only configure token bridges and pause"
  for: [what]
- id: "open-submit"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/BridgeIn.sol"
  lines: [24, 24]
  has: "function bridgeIn(Structs.VSM calldata message) external {"
  says: "bridgeIn has no caller check"
  for: [what]
- id: "impl-slot"
  storage: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000781808d2978dd2646ee4735eb07b425130dd3203"
  says: "the proxy runs this implementation"
  for: [upgradeable]
- id: "auth-nonce"
  nonce: "0x8ad12ece771fa4e1ccf310ccf1c8948d57fd116e"
  min: 100000
  says: "the authority key has sent over 100,000 transactions, so it is in use"
  for: [justification, action, notes]
- id: "no-bridge-initialized"
  logs: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  topic: "0xc3101dae71c94df4dc3fcd71f100b459c624f9a061f3aeb2f6991239677a6e70"
  from: 15862160
  count: 0
  says: "no BridgeInitialized event from deployment block 15,862,160 to the block: no token bridge was set up"
  for: [what, evidence-3, notes]
- id: "deploy-upgraded"
  logs: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  from: 15862160
  to: 15862160
  count: 2
  says: "two Upgraded events, both in deployment block 15,862,160"
  for: [evidence-3, notes]
- id: "deploy-owner"
  logs: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  topic: "0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0"
  from: 15862160
  to: 15862160
  count: 1
  says: "one OwnershipTransferred event, in deployment block 15,862,160"
  for: [evidence-3, notes]
- id: "deploy-initialized"
  logs: "0xa7c8a98e276b89fb757faa6759240b6a51dd491f"
  topic: "0x7f26b83ff96e1f2b6a682f133852f6798a09c465da95921460cefb3847402498"
  from: 15862160
  to: 15862160
  count: 1
  says: "one Initialized event, in deployment block 15,862,160"
  for: [evidence-3, notes]
- id: "setup-owner"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Admin.sol"
  lines: [24, 31]
  has: ") external onlyOwner {"
  says: "only the owner sets up a token bridge"
  for: [what, notes]
- id: "setup-emits"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Admin.sol"
  line: 41
  has: "emit BridgeInitialized(tokenClassKey, token, baseType, tokenType, burning);"
  says: "setupTokenBridge emits BridgeInitialized"
  for: [evidence-3, notes]
- id: "needs-setup"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/Getters.sol"
  line: 14
  has: 'require(bridge.initialized, "NOT_INITIALIZED");'
  says: "a token lookup reverts NOT_INITIALIZED until that token bridge is set up"
  for: [what, notes]
- id: "bridgein-lookup"
  source: "0x781808d2978dd2646ee4735eb07b425130dd3203"
  file: "contracts/BridgeIn.sol"
  line: 37
  has: "(address token, uint256 baseType) = getTokenAndBaseType(bt.tokenClassKey);"
  says: "bridgeIn looks the token up through getTokenAndBaseType"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: verifyMessage recovers the authority with ECDSA, the set holds one key, and the proxy emitted no BridgeInitialized from deployment block 15,862,160 to the block, so no token bridge is set up and the signed bridge-in is dormant until the owner sets one up. The other card at this address is PQ-17, a different issue."
  claims: "7cc0c1756cff71903d6a52fda4657597ce41014ee85ee711e40cfafcd933a8d0"
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: verifyMessage recovers the authority with ECDSA, the set holds one key, and the proxy emitted no BridgeInitialized from deployment block 15,862,160 to the block, so no token bridge is set up and the signed bridge-in is dormant until the owner sets one up. The other card at this address is PQ-17, a different issue."
  claims: "b314293d1e655ae3200a5d264a091704f3c015fd39b73ee3b1f0908bfaa8b6ef"
related:
- bridge-a7c8a98e-rotate-signer-before-migrating
---

## What happens

This bridge releases locked tokens or mints new ones on one authority key's ECDSA signature. Anyone can call it. An attacker who derives that key can take every deposit, mint without limit and replace its code. No token bridge is set up, so the signed release is dormant until the owner sets one up.

## Evidence

- [verifyMessage](https://etherscan.io/address/0x781808d2978dd2646ee4735eb07b425130dd3203#code) recovers each signature with ECDSA and compares it with the stored authority at its index.
- The [authority set](https://etherscan.io/address/0xa7c8a98e276b89fb757faa6759240b6a51dd491f#readProxyContract) holds one key, which changeAuthorities replaces on a message that key signs.
- The [bridge](https://etherscan.io/address/0xa7c8a98e276b89fb757faa6759240b6a51dd491f#events) emitted four logs, all in its deployment block 15,862,160, and none is BridgeInitialized: no token bridge is set up.

## Reviewer notes

### Mechanism

verifyMessage recovers each signature with ECDSA and compares it with the stored authority at its index; the set is one plain account. bridgeIn pays or mints on it, changeAuthorities replaces the key and the upgrade runs on it too. The owner only sets up tokens and pauses. No call to this address was found up to block 26.7 million. No token bridge is set up: the proxy emitted four logs, all in its deployment block 15,862,160 (two Upgraded, one OwnershipTransferred, one Initialized), and none is BridgeInitialized, which the owner's setupTokenBridge emits. bridgeIn looks the token up through getTokenAndBaseType, which reverts NOT_INITIALIZED until then, so the signed bridge-in is dormant until the owner sets up a token bridge. The authority can sign an upgrade of the code, and its account has sent 133,412 transactions. Rated MEDIUM (exposure rubric): forging the signers takes what the contract holds or can release, and the signers can bring a new check.

### Checks

- eth_getCode at block 26,700,000: 698 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x781808d2978dd2646ee4735eb07b425130dd3203
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xa7c8a98e276b89fb757faa6759240b6a51dd491f: verified, name GalaBridge
- Sourcify for 0x781808d2978dd2646ee4735eb07b425130dd3203: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the owner replacing the key or the code: it has no such function.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated CRITICAL in the first draft, MEDIUM since its authority key was read (step 3): it can sign an upgrade and is in use.
- 2026-12-25: read for #5237 (skylenet): left a candidate; whether any token bridge is set up is not shown by a check.
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). No token bridge is set up: the proxy's four logs are all from its deployment block 15,862,160, and none is BridgeInitialized. The signed bridge-in stays dormant until the owner runs setupTokenBridge. The card says so. MEDIUM kept.
