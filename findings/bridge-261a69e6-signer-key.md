---
id: bridge-261a69e6-signer-key
format: 2
title: "Bridge mints and pays its pools out on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints tokens and empties the pools; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x261a69e6315b95d9ef824b72d983f8089f982f17"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x261a69e6315b95d9ef824b72d983f8089f982f17#code
  proxy_of: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe1d284abf585da9898e094e0991a153a088c03ef"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each request."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  file: "contracts/lib/Verify.sol"
  line: 25
  has: "address addr = ecrecover(hashMessage, v, r, s);"
  says: "verify recovers the signer of the message with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  file: "contracts/lib/Verify.sol"
  line: 26
  has: "if (publicKey == addr) {"
  says: "verify accepts the signature only when the recovered address equals the stored key"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  file: "contracts/lib/Verify.sol"
  lines: [32, 33]
  has: "function setPublicKey(address _key) public onlyOwner {"
  says: "the owner replaces the stored key with setPublicKey"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x261a69e6315b95d9ef824b72d983f8089f982f17"
  fn: "owner()(address)"
  is: "0x43f970fb4256763b3c03bed26df01ebda6f488a5"
  says: "the owner that can call setPublicKey"
  for:
  - evidence-2
  - justification
  - action
- id: "setkey-stranger"
  call: "0x261a69e6315b95d9ef824b72d983f8089f982f17"
  data: "0x097eb7590000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "setPublicKey from an account that is not the owner reverts"
  for:
  - evidence-2
- id: "mint"
  source: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  file: "contracts/Bridge.sol"
  lines: [140, 158]
  has: "\"Invalid signature\""
  says: "mintToken requires a valid signature before paying out"
  for:
  - what
- id: "revoke"
  source: "0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59"
  file: "contracts/Pool.sol"
  line: 78
  has: "require(verify(hash_, _sign), \"Invalid signature\");"
  says: "revokeLiquidity requires a valid signature before sending out the pool balance"
  for:
  - what
- id: "paused"
  call: "0x261a69e6315b95d9ef824b72d983f8089f982f17"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "key"
  call: "0x261a69e6315b95d9ef824b72d983f8089f982f17"
  fn: "getPublicKey()(address)"
  from: "0x43f970fb4256763b3c03bed26df01ebda6f488a5"
  is: "0x5767a8ede4d14595162920c4019a5e79d685ff67"
  says: "the stored signing key at the block, read as the owner"
  for:
  - notes
  - justification
- id: "signercode"
  code: "0x5767a8ede4d14595162920c4019a5e79d685ff67"
  is: "empty"
  says: "the signing key's account has no code at the block"
  for:
  - notes
  - justification
- id: "ownerlive"
  nonce: "0x43f970fb4256763b3c03bed26df01ebda6f488a5"
  is: "96"
  says: "the owner account has sent 96 transactions"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Verify.sol 25-26) compares ecrecover with the stored key; not paused, codeless key, live owner replaces it; proxy upgradeable"
  claims: "8bad669d29fe09d6a74f0fa8ab9586c0f3d30ad9cb133497e3dde207fbaa995e"
related:
- bridge-261a69e6-rotate-signer-before-migrating
---

## What happens

This bridge mints tokens and pays out its pools when one stored key has signed the request with ECDSA. A quantum attacker who derives that key can mint tokens and withdraw what the pools hold.

## Evidence

- The [verified source](https://etherscan.io/address/0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59#code) recovers the signer with ecrecover and accepts it only if it equals the stored key.
- setPublicKey replaces the key and only the [owner](https://etherscan.io/address/0x43f970fb4256763b3c03bed26df01ebda6f488a5) can call it.

## Reviewer notes

### Mechanism

The proxy runs Bridge. mintToken and mintTokens (Bridge.sol 132-258) and revokeLiquidity (Pool.sol 70-111) call verify (Verify.sol 11-30), which reads r, s, v from the signature, calls ecrecover and returns true only when the result equals the private publicKey. setPublicKey (Verify.sol 32-34, onlyOwner) replaces the key. The owner calls setPublicKey directly, not by signature, so it can still rotate after migrating its own account. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The path is live at the block: the bridge is not paused and the stored key has no code; the owner, a key account with transactions, replaces it.

### Checks

- eth_getCode at block 26,700,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59
- EIP-1967 admin slot at block 26,700,000: 0xe1d284abf585da9898e094e0991a153a088c03ef
- Sourcify for 0x261a69e6315b95d9ef824b72d983f8089f982f17: verified, name TransparentUpgradeableProxy
- Sourcify for 0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the stored key and the owner read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).