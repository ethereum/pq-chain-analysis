---
id: wchainbridge-d3cc0e2d-signer-quorum
format: 2
title: "WCO bridge mints on forgeable signatures of two thirds of its signers"
status: confirmed
severity: MEDIUM
justification: "Forged keys would mint WCO without limit; the owner sets the signers by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  name: "WChainBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3cc0e2df84b94087bd1874e01e58a85c2d41788#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures instead of adding signers here."
evidence_level: source
checks:
- id: "recover"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  line: 92
  has: "address signer = ecrecover(prefixedHashMessage, _v[i], _r[i], _s[i]);"
  says: "each signature is recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action, notes]
- id: "contains"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  line: 93
  has: "if (_signers.contains(signer)) {"
  says: "a recovery counts only if it is in the stored signer set"
  for: [evidence-1, what, justification, action, notes]
- id: "mintquorum"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  lines: [195, 196]
  has: "if (valid_count > (_signers.length() * 2) / 3) {"
  says: "mint needs more than two thirds of the signers"
  for: [evidence-1, what, notes]
- id: "mintcall"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  line: 201
  has: "wco_token.mint(msg.sender, _amount);"
  says: "a signed mint mints WCO to the caller"
  for: [what, notes]
- id: "mintrevert"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  lines: [202, 203]
  has: "revert CustomError(\"There are no enough signers\");"
  says: "without enough counted signers the mint reverts"
  for: [what, notes]
- id: "burnquorum"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  lines: [175, 176]
  has: "if (valid_count > (_signers.length() * 2) / 3) {"
  says: "burn needs more than two thirds of the signers"
  for: [evidence-1, what, notes]
- id: "burncall"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  line: 181
  has: "wco_token.burn(msg.sender, _amount);"
  says: "a signed burn burns the caller's WCO"
  for: [what, notes]
- id: "nozero"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  line: 152
  has: "_new_signer == address(0)) revert CustomError(\"invalid address\");"
  says: "the zero address can never be a signer, so a zero recovery never counts"
  for: [what, notes]
- id: "addsigner"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  lines: [151, 153]
  has: "function addSigner(address _new_signer) external onlyOwner {"
  says: "the owner adds signers"
  for: [evidence-1, what, notes]
- id: "removesigner"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/Bridge.sol"
  lines: [156, 158]
  has: "function removeSigner(address _signer) external onlyOwner {"
  says: "the owner removes signers"
  for: [evidence-1, notes]
- id: "tokenowner"
  source: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  file: "contracts/BridgedWcoToken.sol"
  lines: [17, 22]
  has: "function burn(address from, uint256 amount) external onlyOwner {"
  says: "only the token's owner, the bridge that created it, mints and burns WCO"
  for: [what, notes]
- id: "tokenname"
  call: "0xb4c0200284ea695263bf4a1894ede07c18d48eca"
  fn: "name()(string)"
  is: "Bridged WCO"
  says: "the token is Bridged WCO"
  for: [what, notes]
- id: "signers"
  call: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  fn: "getSigners()(address[])"
  is: []
  says: "no signer is set at the block"
  for: [what, notes]
- id: "signerslot"
  storage: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  slot: "0x4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the signer set's length is 0"
  for: [what, notes]
- id: "owner"
  call: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  fn: "owner()(address)"
  is: "0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d"
  says: "the owner at the block"
  for: [evidence-1, what, notes]
- id: "add-signer"
  call: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  data: "0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d"
  is: "0x"
  says: "the owner can add a signer"
  for: [evidence-1, justification, action, notes]
- id: "add-signer-other"
  call: "0xd3cc0e2df84b94087bd1874e01e58a85c2d41788"
  data: "0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-1, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: wCO bridge mints on forgeable signatures of two thirds of its signers."
  claims: "76d15d660700a9d7bf86f91b8de8225e23979fe061f55a24b542b0db012737b1"
related:
- wchainbridge-d3cc0e2d-rotate-signer-before-migrating
---

## What happens

This bridge mints and burns Bridged WCO when over two thirds of its signers sign with ECDSA. No signer is stored at this block; the owner can add them. A quantum attacker who then derives those keys can mint any amount.

## Evidence

- [mint and burn](https://etherscan.io/address/0xd3cc0e2df84b94087bd1874e01e58a85c2d41788#code) count only ECDSA recoveries in the stored signer set; the owner edits it with addSigner and removeSigner.

## Reviewer notes

### Mechanism

mint (Bridge.sol 187-205) and burn (167-185) hash the request with the chain id and nonce and call getValidSignerCount (88-110): ecrecover for each signature, distinct stored signers counted, more than two thirds needed. addSigner and removeSigner are the owner's. Not a proxy. The signed path is live: signers are stored and mint is open to any account. Rated MEDIUM (exposure rubric, step 3): a new bridge; the owner controls the signer set.

### Checks

- eth_getCode at block 26,700,000: 13,430 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x92acbc7e96fc1852bdf5fcb51450ce7fc9e1885d
- Sourcify for 0xd3cc0e2df84b94087bd1874e01e58a85c2d41788: verified, name WChainBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: with no signer stored none counts.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
