---
id: brc20factory-861e3c82-signer-quorum
format: 2
title: "BRC20 factory mints bridged tokens on three forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Three forged signer keys mint any of its tokens; the factory's code is fixed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  name: "BRC20Factory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
value:
  usd: 218
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a factory that checks post-quantum signer signatures and move the tokens to it."
evidence_level: source
checks:
- id: "team"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 121
  has: "bytes32 private constant DOMAIN_NAME = keccak256(\"MultiBit\");"
  says: "the contract signs mints under the MultiBit domain name"
  for:
  - notes
- id: "all"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 195
  has: "require(v.length == signers.length, \"invalid signatures\");"
  says: "a mint carries one signature per listed signer"
  for:
  - what
  - evidence-1
- id: "ecdsa"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 203
  has: "address signer = ecrecover(digest, v[i], r[i], s[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "auth"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  lines: [204, 207]
  has: "require(authorized[signer], \"invalid signer\");"
  says: "every recovered address must be an authorized signer, with no duplicates"
  for:
  - what
  - evidence-1
- id: "mintcall"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 211
  has: "BRC20(token).mint(to, amount);"
  says: "after the signature checks the factory mints the tokens"
  for:
  - what
  - evidence-1
- id: "add"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  lines: [240, 248]
  has: "function addSigner(address account) external onlyOwner {"
  says: "the owner adds a signer"
  for:
  - evidence-3
  - justification
- id: "remove"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  lines: [250, 268]
  has: "function removeSigner(address account) external onlyOwner {"
  says: "the owner removes a signer"
  for:
  - evidence-3
- id: "owner"
  call: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  fn: "owner()(address)"
  is: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
  says: "the owner at the block"
  for:
  - evidence-3
  - justification
- id: "s0"
  call: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  fn: "signers(uint256)(address)"
  args: [0]
  is: "0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e"
  says: "first listed signer"
  for:
  - what
- id: "s1"
  call: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  fn: "signers(uint256)(address)"
  args: [1]
  is: "0xb87f548fe0cfd057605e6c59283c8bd436554006"
  says: "second listed signer"
  for:
  - what
- id: "s2"
  call: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  fn: "signers(uint256)(address)"
  args: [2]
  is: "0xa998f18fb5fe798a8f85574362eb9cad9204b43e"
  says: "third listed signer"
  for:
  - what
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x861e3c82bc2753ea64ae5f962d993df6853a6700"]
  is: 140000000000000000
  says: "the contract holds 0.14 ETH"
  for:
  - notes
- id: "mint-tx"
  tx: "0x744cccaf94f97848efb0894a0b4c9c7bec4b23bb468e61451fc951bc3b0afd1c"
  to: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  ok: true
  says: "a mint call to this contract succeeded"
  for:
  - evidence-2
- id: "token-mint-gate"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  lines: [38, 40]
  has: "require(msg.sender == factory, \"unauthorized\");"
  says: "a BRC20 token mints only on its factory's call"
  for:
  - what
  - notes
- id: "burn-fee"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 217
  has: "require(msg.value >= fee, \"invalid ether\");"
  says: "the ETH comes in as burn fees"
  for:
  - whose
  - notes
- id: "fee-out"
  source: "0x861e3c82bc2753ea64ae5f962d993df6853a6700"
  file: "BRC20Factory.sol"
  line: 225
  has: "function withdraw(address to) external onlyOwner {"
  says: "only the owner takes the ETH out"
  for:
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs one ecrecover'd signature per listed signer (BRC20Factory.sol:195-207) and tokens mint only for the factory; three signers; the ETH is burn fees the owner withdraws"
  claims: "298ed5e379393065603cfcb71b100dc04e8a0a8d907dc10fe42234d95598f421"
related:
- brc20factory-861e3c82-rotate-signer-before-migrating
---

## What happens

This factory mints BRC20 tokens on Ethereum for a bridge when all three of its signers sign with ECDSA. A quantum attacker who derives the three keys can mint any of its tokens with nothing behind them, at the cost of those who hold them.

## Evidence

- [mint](https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700#code) recovers each signature with ecrecover and needs one from every stored signer.
- [A mint](https://etherscan.io/tx/0x744cccaf94f97848efb0894a0b4c9c7bec4b23bb468e61451fc951bc3b0afd1c) succeeded.
- The owner can replace [signers](https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700), who still sign with ECDSA.

## Reviewer notes

### Mechanism

mint requires v.length == signers.length, marks the EIP-712 digest used, recovers each signature with ecrecover, requires authorized[signer] without repeats and calls the token's mint, which only the factory may call. The ETH held is burn fees. The factory isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new factory and new tokens.

### Checks

- eth_getCode at block 26,700,000: 10,886 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x0935e6ffd0a43acaf463d18e22f3d974309db7f7
- Sourcify for 0x861e3c82bc2753ea64ae5f962d993df6853a6700: verified, name BRC20Factory
- value at block 26,700,000: 0.14 ETH + 1 priced token = $218
- Ruled out: a pause, cap or window on mint: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on mint at the block: a signature from each of the three listed signers and an unused digest; no pause, cap or window exists. The path is live.
- whose: the 0.14 ETH is burn fees that only the owner withdraws.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and whose checked; MEDIUM kept (step 3: the scheme cannot change, so a new factory and tokens that holders move to).
