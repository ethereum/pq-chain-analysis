---
id: bridge-a7c8a98e-signer-key
format: 2
title: "Bridge releases and mints on one authority key's forgeable signature"
status: candidate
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-a7c8a98e-rotate-signer-before-migrating
---

## What happens

This bridge releases locked tokens or mints new ones when its one authority key signs with ECDSA. Anyone sends the call. A quantum attacker who derives that key can take every deposit, mint without limit and replace the bridge's code.

## Evidence

- [verifyMessage](https://etherscan.io/address/0x781808d2978dd2646ee4735eb07b425130dd3203#code) recovers each signature with ECDSA and compares it with the stored authority at its index.
- The [authority set](https://etherscan.io/address/0xa7c8a98e276b89fb757faa6759240b6a51dd491f#readProxyContract) holds one key, which changeAuthorities replaces on a message that key signs.

## Reviewer notes

### Mechanism

verifyMessage recovers each signature with ECDSA and compares it with the stored authority at its index; the set is one plain account. bridgeIn pays or mints on it, changeAuthorities replaces the key and the upgrade runs on it too. The owner only sets up tokens and pauses. No call to this address was found up to block 26.7 million. The authority can sign an upgrade of the code, and its account has sent 133,412 transactions. Rated MEDIUM (exposure rubric): forging the signers takes what the contract holds or can release, and the signers can bring a new check.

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

### Questions

- Is any token set up? bridgeIn asks getTokenAndBaseType, which reverts NOT_INITIALIZED until the owner's setupTokenBridge has run for that token class, and setupTokenBridge emits BridgeInitialized. An index of the chain's logs shows this proxy emitting events only in its deployment block, 15,862,160. If none is set up, the signed release is dormant until the owner sets one up, and the card and its rating should say so.
