---
id: arc20factory-483cc2fb-signer-quorum
format: 2
title: "ARC20 factory mints bridged tokens on three forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Three forged signer keys mint any of its tokens; the factory's code is fixed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  name: "ARC20Factory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x483cc2fbc0cb4f1961847078baaf9c684df09ceb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2f0237da8a4196772a243d47443eb27f64743622"
value:
  usd: 140
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a factory that checks post-quantum signer signatures and move the tokens to it."
evidence_level: source
checks:
- id: "ecrecover"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  lines: [92, 93]
  has: "address signer = ecrecover(digest, v[i], r[i], s[i]);"
  says: "each signature is recovered with ecrecover and the recovered address must be authorized"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "all"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  line: 84
  has: "require(v.length == signers.length, \"invalid signatures\");"
  says: "mint takes exactly one signature per stored signer"
  for:
  - what
  - evidence-1
- id: "count"
  storage: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  slot: "0x7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the signer list holds three addresses"
  for:
  - what
- id: "mintcall"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  line: 100
  has: "ARC20(token).mint(to, amount);"
  says: "after the signatures pass, the factory mints the token"
  for:
  - what
  - evidence-1
- id: "add"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  lines: [129, 137]
  has: "function addSigner(address account) external onlyOwner {"
  says: "the owner can add a signer"
  for:
  - evidence-3
  - justification
- id: "remove"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  lines: [139, 157]
  has: "function removeSigner(address account) external onlyOwner {"
  says: "the owner can remove a signer, which shrinks the list"
  for:
  - evidence-3
- id: "owner"
  call: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  fn: "owner()(address)"
  is: "0x2f0237da8a4196772a243d47443eb27f64743622"
  says: "the owner at the block"
  for:
  - evidence-3
  - justification
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"]
  is: "90000000000000000"
  says: "the factory holds 0.09 ETH of fees"
  for:
  - whose
  - notes
- id: "tx"
  tx: "0xd41f748f611d4bdf18f6f5b8d148f1c6a8f5acb023d30c0ed738c2c162a2cac5"
  to: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  ok: true
  says: "a mint with three signatures succeeded"
  for:
  - evidence-2
- id: "burn-fee"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  line: 106
  has: "require(msg.value >= fee, \"invalid ether\");"
  says: "the ETH comes in as burn fees"
  for:
  - whose
  - notes
- id: "fee-out"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "factory.sol"
  line: 114
  has: "function withdraw(address to) external onlyOwner {"
  says: "only the owner takes the ETH out"
  for:
  - whose
- id: "token-mint-gate"
  source: "0x483cc2fbc0cb4f1961847078baaf9c684df09ceb"
  file: "ARC20.sol"
  lines: [37, 39]
  has: "require(msg.sender == factory, \"unauthorized\");"
  says: "an ARC20 token mints only on its factory's call"
  for:
  - what
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: mint needs one ecrecover'd signature per stored signer (factory.sol:84-100), ARC20 mints only for the factory; three signers; the 0.09 ETH is burn fees the owner withdraws"
  claims: "6208104d5b1352445e42cdf0fc156638d317f48949bc2ecd18f59085ba0454af"
related:
- arc20factory-483cc2fb-rotate-signer-before-migrating
---

## What happens

This factory mints ARC20 tokens on Ethereum for a bridge when all three of its signers sign with ECDSA. A quantum attacker who derives the three keys can mint any of its tokens with nothing behind them, at the cost of those who hold them.

## Evidence

- [mint](https://etherscan.io/address/0x483cc2fbc0cb4f1961847078baaf9c684df09ceb#code) recovers each signature with ecrecover and needs one from every stored signer.
- [A mint](https://etherscan.io/tx/0xd41f748f611d4bdf18f6f5b8d148f1c6a8f5acb023d30c0ed738c2c162a2cac5) succeeded.
- The owner can replace [signers](https://etherscan.io/address/0x483cc2fbc0cb4f1961847078baaf9c684df09ceb), who still sign with ECDSA.

## Reviewer notes

### Mechanism

mint requires v.length == signers.length, marks the EIP-712 digest used, recovers each signature with ecrecover, requires authorized[signer] without repeats and calls the token's mint, which only the factory may call. The ETH held is burn fees. The factory isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new factory and new tokens.

### Checks

- eth_getCode at block 26,700,000: 10,768 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x2f0237da8a4196772a243d47443eb27f64743622
- Sourcify for 0x483cc2fbc0cb4f1961847078baaf9c684df09ceb: verified, name ARC20Factory
- value at block 26,700,000: 0.09 ETH + 0 priced tokens = $140
- Ruled out: a pause, cap or window on mint: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on mint at the block: a signature from each of the three listed signers and an unused digest; no pause, cap or window exists. The path is live.
- whose: the 0.09 ETH is burn fees that only the owner withdraws.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and whose checked; MEDIUM kept (step 3: the scheme cannot change, so a new factory and tokens that holders move to).
