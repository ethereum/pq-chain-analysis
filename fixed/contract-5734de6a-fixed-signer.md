---
id: contract-5734de6a-fixed-signer
format: 2
title: Trading contract's signed calls stop if its fixed owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can upgrade to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5734de6a4680765adbc63d891ad5efdea014ef4e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5734de6a4680765adbc63d891ad5efdea014ef4e#code
  proxy_of: "0xb64c1242a202ca0971ec206f3ded7252f1c58a26"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe4552abd65a3a9de01d776fce36c6a73ecfaa33d"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade to logic that trusts another key before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x5734de6a4680765adbc63d891ad5efdea014ef4e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b64c1242a202ca0971ec206f3ded7252f1c58a26'
  says: the contract's EIP-1967 slot names the logic 0xb64c1242
  for:
  - what
- id: owner
  call: '0x5734de6a4680765adbc63d891ad5efdea014ef4e'
  fn: OWNER()(address)
  is: '0xe4552abd65a3a9de01d776fce36c6a73ecfaa33d'
  says: the logic names a fixed OWNER, 0xe455...a33d
  for:
  - what
  - evidence-1
  - admin
- id: owner-in-code
  bytecode: '0xb64c1242a202ca0971ec206f3ded7252f1c58a26'
  has: e4552abd65a3a9de01d776fce36c6a73ecfaa33d
  says: OWNER is written into the logic's code, not stored
  for:
  - what
  - evidence-1
- id: signed-selectors
  bytecode: '0xb64c1242a202ca0971ec206f3ded7252f1c58a26'
  has: 637fb0395d
  says: the logic has the signed entry 0x7fb0395d (with 0x91dd7346 and 0x31f57072)
  for:
  - what
- id: owner-nonce
  nonce: '0xe4552abd65a3a9de01d776fce36c6a73ecfaa33d'
  min: 1
  says: OWNER is a plain account that has sent transactions
  for:
  - justification
- id: upgrade-owner
  call: '0x5734de6a4680765adbc63d891ad5efdea014ef4e'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xb64c1242a202ca0971ec206f3ded7252f1c58a26'
  - 0x
  from: '0xe4552abd65a3a9de01d776fce36c6a73ecfaa33d'
  is: []
  says: OWNER can upgrade the logic by a direct call
  for:
  - upgradeable
  - justification
  - action
  - evidence-2
  - admin
- id: upgrade-other
  call: '0x5734de6a4680765adbc63d891ad5efdea014ef4e'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xb64c1242a202ca0971ec206f3ded7252f1c58a26'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OWNER-gated upgrade probed at the block; the card's mechanism and checks match the code."
  claims: "aaf5437930c423b6195d7ec8683ac5a8941c09fdc090f320e3406b02c38d9e6d"
related: []
---

## What happens

This trading contract runs operator calls that carry an ECDSA signature of one owner key written into its code. If
the owner's account takes real code, those calls stop; the owner can still upgrade the contract directly. An
EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xb64c1242a202ca0971ec206f3ded7252f1c58a26#code) writes OWNER 0xe455...a33d into its code and compares recovered signers with it.
- OWNER can call upgradeToAndCall on the [contract](https://etherscan.io/address/0x5734de6a4680765adbc63d891ad5efdea014ef4e#code); others are refused.

## Reviewer notes

### Mechanism

The address is a UUPS proxy for unverified logic 0xb64c1242 (Balancer, Morpho and Uniswap v4 flash sources, an
operators map and a nonce). Selectors 0x7fb0395d, 0x91dd7346 and 0x31f57072 recover a signer with ecrecover and
revert unless it equals OWNER, a constant. upgradeToAndCall and bumpNonce answer only OWNER, so the
implementation is upgradeable by OWNER alone. Under EIP-8151 an OWNER whose account has real code is not
recovered; the direct upgrade stays.

### Checks

- eth_getCode at block 26,590,000: 130 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb64c1242a202ca0971ec206f3ded7252f1c58a26
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5734de6a4680765adbc63d891ad5efdea014ef4e: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xb64c1242a202ca0971ec206f3ded7252f1c58a26: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: deployed at block 26,506,216; holds nothing priced; OWNER has no code and nonce 65.
- Read from the decompiled logic (heimdall); no signed transaction found in the last 20,000 blocks to trace.
- upgradeToAndCall probes at block 26,590,000: a stranger's call reverts Unauthorized (0x82b42900); the constant OWNER's call, re-targeting the present logic, completes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 101).
- 2026-12-10: confirmed on a second reading; probed the OWNER-gated upgrade path at block 26590000 (task #849).
