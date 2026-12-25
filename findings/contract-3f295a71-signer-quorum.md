---
id: contract-3f295a71-signer-quorum
format: 2
title: "Bridge pays withdrawals on validators' forgeable ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys withdraw what the bridge holds; its owner can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/a4ac47d6ffdf79f4b7e46940265e3f22dcb797271d773916364b52b3d7271649.sol"
  proxy_of: "0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa0fce335075de9f33a91a629ebb314fcee4493da"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "withdrawn"
  tx: "0x93ad1d5a1c302f90d1eaa82c5cf146bb3d91f054ba5cecd3eb15903d62a7a579"
  to: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  ok: true
  says: "a withdrawal was paid with validators' signatures"
  for:
  - evidence-1
  - what
- id: "set"
  storage: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  slot: "0x0"
  is: "0xbabc34cd99bc4268e1467b926d68a7e58e6b408c6af3c70af528a696ca943566"
  says: "the bridge stores only a hash of its validators"
  for:
  - evidence-2
  - what
- id: "upgrade"
  call: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  data: "0x4f1ef286000000000000000000000000cbe0d91b7fbd8cc9fa207759b6c659c2b781c04c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  from: "0xa0fce335075de9f33a91a629ebb314fcee4493da"
  says: "the owner can upgrade the bridge by a direct call"
  for:
  - evidence-3
  - justification
  - action
  - upgradeable
- id: "paused"
  call: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  fn: "paused()(bool)"
  is: "false"
  says: "the bridge is not paused at the block"
  for:
  - what
- id: "upgrade-other"
  call: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  data: "0x4f1ef286000000000000000000000000cbe0d91b7fbd8cc9fa207759b6c659c2b781c04c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  from: "0x1111111111111111111111111111111111111122"
  says: "nobody else can"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x3f295a715848e31d00c04ce196a7cc666424c76a"
  fn: "owner()(address)"
  is: "0xa0fce335075de9f33a91a629ebb314fcee4493da"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f295a715848e31d00c04ce196a7cc666424c76a"]
  is: 0
  says: "the bridge holds no USDC at the block"
  for:
  - what
- id: "owner-live"
  nonce: "0xa0fce335075de9f33a91a629ebb314fcee4493da"
  min: 5
  says: "the owner key has sent 5 transactions"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdrawals pay on validator ECDSA signatures passing two thirds of power, unpaused; the owner key can upgrade by a direct call (checked), so MEDIUM fits; it holds no priced tokens."
  claims: "3f383ef42b5df07da9770ad758c1fe94ef53426c5e04d1e3f2b91cb0dc428604"
related:
- contract-3f295a71-fixed-signer
---

## What happens

This bridge pays withdrawals when validators with enough power have signed them with ECDSA. A quantum attacker who derives those keys can withdraw what the bridge holds and choose the next validators.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0x93ad1d5a1c302f90d1eaa82c5cf146bb3d91f054ba5cecd3eb15903d62a7a579) was paid this way; with one digit of a validator's signature changed, the same call is refused ("Insufficient validator power").
- The [decompiled code](code/a4ac47d6ffdf79f4b7e46940265e3f22dcb797271d773916364b52b3d7271649.sol) changes the validators only in updateValidatorSet, with the present validators' signatures.
- The [owner](https://etherscan.io/address/0xa0fce335075de9f33a91a629ebb314fcee4493da) can upgrade the contract by a direct call; run at the block.

## Reviewer notes

### Mechanism

The address is a UUPS proxy to 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c. batchedRequestWithdrawals (0x609d9e82) checks that the validator set in the call hashes to the stored one, recovers each signature with ecrecover, adds up the powers of the validators that signed and pays when they pass two thirds. updateValidatorSet (0xf062b884) uses the same check to store a new set. Neither checks its caller. The owner adds and removes tokens, pauses and upgrades. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xa0fce335075de9f33a91a629ebb314fcee4493da
- Sourcify and Etherscan for 0x3f295a715848e31d00c04ce196a7cc666424c76a: not verified
- Sourcify and Etherscan for 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: upgradeToAndCall to the same implementation succeeds from the owner and reverts from another address, so the implementation itself carries the upgrade path. The bridge holds no USDC or ETH, and 1e29 units of the unpriced Duhash.games token; its last USDC transfer was at block 26,176,058. The owner is a key with 5 transactions.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; the upgrade call answers the open question; added the holding and owner checks.
