---
id: bridgev2-55239859-rotate-signer-before-migrating
format: 2
title: Symbiosis's bridge stops when its MPC key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit the MPC signature; the MPC account cannot vouch there, and only its own signature
  replaces the key.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  name: "BridgeV2"
  project: symbiosis
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5523985926aa12ba58dc5ad00ddca99678d7227e#code
  proxy_of: "0x1995bb51aabe557ce119249289c37e0bf5282f32"
  copies: 1
  family: null
  upgradeable: "yes"
  admin: "0x1da522b35363c1eda4833bc121c8f3c67b2caa75"
value:
  usd: 1770
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Change the MPC key through changeMPCSigned before its account takes real code.
evidence_level: source
checks:
- id: mpc-check
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  lines:
  - 72
  - 73
  has: 'require(SignatureChecker.isValidSignatureNow(mpc(), hash, signature), "BridgeV2: invalid signature");'
  says: the bridge acts only on a signature that recovers to its stored MPC address
  for:
  - what
  - justification
  - evidence-1
- id: mpc-address
  call: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  fn: mpc()(address)
  is: '0x5037928c392612c8753b86b03383074172349143'
  says: the trusted MPC key is 0x5037928c392612c8753b86b03383074172349143
  for:
  - what
  - action
- id: mpc-replace
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  lines:
  - 215
  - 219
  has: onlySignedByMPC(this.getMpcHash(_newMPC), signature)
  says: only a signature of the current MPC key installs a new one
  for:
  - justification
  - action
  - evidence-2
- id: portal-gated
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: contracts/synth-core/Portal.sol
  line: 125
  has: modifier onlyBridge()
  says: the Ethereum portal's cross-chain releases run only through this bridge
  for:
  - what
  - notes
- id: project
  ref: https://github.com/DefiLlama/DefiLlama-Adapters/blob/4a7894cb9dbb9d1705b16320395167cf29b63422/projects/symbiosis-finance/config.js
  says: DefiLlama's symbiosis-finance adapter tracks the Symbiosis protocol and its Ethereum portal
  for:
  - project
sources:
- who: "skylenet:T-01a28ecd-1e7d-72b2-8e14-d26f5abdcc63, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Symbiosis's bridge checks each relayer-submitted request against one stored MPC key, and only that key's own
signature replaces it. If the key's account takes real code, its signature stops recovering, the Ethereum portal's
releases stop, and users' transfers wait until a new deployment.

## Evidence

- The [bridge](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) checks every signed
  request against its stored MPC address.
- Only a [signature of the current MPC](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code)
  installs a new one.

## Reviewer notes

### Mechanism

receiveRequestV2Signed (BridgeV2.sol 137-139) runs only through onlySignedByMPC (72-73), which asks
SignatureChecker.isValidSignatureNow against mpc() — 0x5037928c392612c8753b86b03383074172349143 at the block, an
account the MPC network controls. Relayers carry the signed request; the MPC account itself sends nothing here. A
signature from an account with real code recovers to nothing without a vouch, and the relayer has none to give, so
every gated request fails. changeMPCSigned (215-219) is the only setter and needs the current key's signature, so the
rotation must happen before that account takes code. The Ethereum portal 0xb8f275fbf7a959f4bce59999a2ef122a099e81a8
(implementation 0x4387bd011de13db2e7f22878337e4152d870e89b) gates its synthesize and revertSynthesize behind
onlyBridge (Portal.sol 125) with the bridge at 0x5523985926aa12ba58dc5ad00ddca99678d7227e, so the portal's releases
stop with the bridge. The proxy admin 0x1da522b35363c1eda4833bc121c8f3c67b2caa75 can upgrade the bridge instead.

### Checks

- The MPC address above was read at block 26,660,000 through the proxy.
- The bridge's proxy holds about $1,770; the users' bridged value sits in the portal the bridge serves.
- SignatureChecker falls back to an ERC-1271 call when the direct recovery fails; a key moved to ordinary code with
  7702 does not answer it, so the check still fails.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover
  (relayers submit).

