---
id: contract-9904d7d4-fixed-signer
format: 2
title: Nobody can launch a token here once the stored signing key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each launch needs a signature by one key set at deployment; with real code there, launchers cannot vouch for it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x9904d7d486468035dcd65872b326545f172b3512'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/d9696a128c41b8c32759b246c1ec89d10f68469e331ef365957addd18b65db63.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy the launcher with a new key and stop using this one.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real launch passes one block before it was sent and fails with one digit changed; the signing key is in slot 0, with no setter and no function that changes it."
  claims: "e784bc5a0576fa344a740e5378552ed2eecc2d95ee9a559b96b3496b4b4a083a"
related: []
unfixed: third-party
checks:
- id: signer
  storage: '0x9904d7d486468035dcd65872b326545f172b3512'
  slot: '0x0'
  is: '0x000000000000000000000000e3bcc5827bff3df8496ae640c8afef5a27cb26cd'
  says: the signing key, in slot 0
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: launched
  tx: '0xaaabe9ac3dfb41ebb3d71ad4b4f6fad7675beb6e2ed5557b5dd7e0ca39dfb7ab'
  to: '0x9904d7d486468035dcd65872b326545f172b3512'
  ok: true
  says: a token was launched with such a signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x9904d7d486468035dcd65872b326545f172b3512'
  data: '0xcf4cf46d00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001002a10b2e9897803a769cf0a133aba74d994b5a6a800037e2ab9ccbfee047d6897000000000000000000000000000000000000000000000000000000006b1472af00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000a5034354642546f6b656e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005503435464200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416a1d57b332d5717c8224e239615b2d86c6cd3d523e62784e10519337328b90170c600ef94319b9260dc62b2e34d7797588cf46bb85c1d48ac77958a3de75a4e41b00000000000000000000000000000000000000000000000000000000000000'
  at: 26566043
  is: '0x000000000000000000000000686adfa64b6e2ed7729e4859e05a1e992bce093f'
  from: '0xe3bcc5827bff3df8496ae640c8afef5a27cb26cd'
  says: the real launch passes in the block before it was sent
  for:
  - what
  - notes
  - evidence-1
- id: changed
  call: '0x9904d7d486468035dcd65872b326545f172b3512'
  data: '0xcf4cf46d00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001002a10b2e9897803a769cf0a133aba74d994b5a6a800037e2ab9ccbfee047d6897000000000000000000000000000000000000000000000000000000006b1472af00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000a5034354642546f6b656e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005503435464200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416a1d57b332d5717c8224e239615b2d86c6cd3d523e62784e10519337328b90170c600ef94319b9260dc61b2e34d7797588cf46bb85c1d48ac77958a3de75a4e41b00000000000000000000000000000000000000000000000000000000000000'
  at: 26566043
  reverts_with: '0x8baa579f'
  from: '0xe3bcc5827bff3df8496ae640c8afef5a27cb26cd'
  says: the same launch with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-setter
  selector: '0x9904d7d486468035dcd65872b326545f172b3512'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address) function
  for:
  - justification
  - action
  - notes
- id: no-transfer
  selector: '0x9904d7d486468035dcd65872b326545f172b3512'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - notes
- id: no-1271
  bytecode: '0x9904d7d486468035dcd65872b326545f172b3512'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This launcher creates a token and its Uniswap v4 pool, only with a signature by one key stored at deployment. If that key's account takes real code, every launch is refused. The launcher who sends the call cannot make the key vouch, and no function stores another key. The path is open.

## Evidence

- [A launch](https://etherscan.io/tx/0xaaabe9ac3dfb41ebb3d71ad4b4f6fad7675beb6e2ed5557b5dd7e0ca39dfb7ab) carried such a signature; with one digit of it changed, the same call is refused.
- The [decompiled code](code/d9696a128c41b8c32759b246c1ec89d10f68469e331ef365957addd18b65db63.sol) compares the signer with slot 0, which no function writes.

## Reviewer notes

### Mechanism

0xcf4cf46d `(bytes,bytes,uint256,uint256,uint256,bytes)` hashes the name, symbol, terms, the caller and a nonce, recovers the signer with ecrecover and compares it with slot 0. It marks the nonce used, creates the token, opens the pool in the Uniswap v4 PoolManager and adds the liquidity through unlockCallback (0x91dd7346), which only the PoolManager may call. It has no other function that changes state.

### Checks

- eth_getCode at block 26,660,000: 8,233 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x9904d7d486468035dcd65872b326545f172b3512: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The one launch so far was sent by the signing key itself, which can vouch for itself. Another sender of the same signature is refused, so the signature names its caller; the path is open to any launcher the key signs for.
- The contract holds nothing.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: a launcher sends the key's signature and loses the service.
