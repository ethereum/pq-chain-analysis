---
id: ico-ce75a553-rotate-signer-before-migrating
format: 2
title: "Token sale purchases stop when the sale signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the sale signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xce75a55313822859745679a8775d3997d9985531"
  name: "Ico"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code
  proxy_of:
  copies: 1
  family: "0x3d60d074659c4b6558ea68ba89a7d803b902a00843de820af90375bccd9bf203"
  upgradeable: "no"
  admin: "0x8471a5f1c068193ec4605be8a5cf308940593621"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another sale signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: buy-recover
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  lines: [4776, 4776]
  has: "require(keyer == signer, \"Invalid signature!\");"
  says: every purchase requires a signature that recovers to the stored sale signer
  for: [what, evidence-1]
- id: recover-site
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  line: 4857
  has: "keyer = ECDSA.recover(digest, signature);"
  says: validateSign recovers the EIP-712 digest with ECDSA only
  for: [what, evidence-1]
- id: struct
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  lines: [4840, 4847]
  has: "bytes memory structHash = abi.encode("
  says: the signed terms are the buyer, token, price, amount, the buyer's nonce and the deadline block
  for: [what]
- id: no-1271
  bytecode: "0xce75a55313822859745679a8775d3997d9985531"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xce75a55313822859745679a8775d3997d9985531"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: signer
  call: "0xce75a55313822859745679a8775d3997d9985531"
  fn: signer()(address)
  is: "0x64df59d14c4d02845da49e21fa20011aec574497"
  says: the stored sale signer
  for: [what, notes]
- id: signer-code
  code: "0x64df59d14c4d02845da49e21fa20011aec574497"
  is: empty
  says: the sale signer has no code today
  for: [notes]
- id: signer-nonce
  nonce: "0x64df59d14c4d02845da49e21fa20011aec574497"
  is: 0
  says: the sale signer has sent no transaction, so it is presumed live
  for: [notes]
- id: owner-nonce
  nonce: "0x8471a5f1c068193ec4605be8a5cf308940593621"
  is: 0
  says: the owner has sent no transaction, so it is presumed live
  for: [notes]
- id: other-key
  call: "0xce75a55313822859745679a8775d3997d9985531"
  data: "0x247d525e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000195bb3500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Invalid signature!"
  says: a well-formed 65-byte low-s signature by another key, inside the deadline window, passes recovery and is refused at the signer comparison
  for: [what, evidence-1]
- id: signer-set
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  lines: [4688, 4691]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the sale signer
  for: [justification, action, evidence-2]
- id: owner
  call: "0xce75a55313822859745679a8775d3997d9985531"
  fn: owner()(address)
  is: "0x8471a5f1c068193ec4605be8a5cf308940593621"
  says: the owner that can call setSigner is set; ownership is not renounced
  for: [justification, action, evidence-2]
- id: owner-code
  code: "0x8471a5f1c068193ec4605be8a5cf308940593621"
  is: empty
  says: the owner is an account without code
  for: [action, notes]
- id: sold-token
  call: "0xce75a55313822859745679a8775d3997d9985531"
  fn: nativeToken()(address)
  is: "0x2d4ea5df81c773df7afe5dd7d90e59fdc5fd5f78"
  says: the token the sale pays out to buyers
  for: [notes]
- id: unfunded
  call: "0x2d4ea5df81c773df7afe5dd7d90e59fdc5fd5f78"
  fn: balanceOf(address)(uint256)
  args: ["0xce75a55313822859745679a8775d3997d9985531"]
  is: 0
  says: the sale holds none of the token it sells, so no purchase completes until it is funded
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (HireIco.sol:4776) requires ECDSA.recover == stored signer (4857), no 1271 in code, other-key call refused; owner-only setSigner (4688) rotates"
  claims: "f197833a7699dd9e4372d0185a4231383b54f516e577bbb54029672269567301"
related: []
---

## What happens

This token sale accepts a purchase only with a signature from the sale signer it keeps in storage, on the buyer's terms and a deadline block. If that signer's account takes real code, its signatures are no longer recovered and every purchase is refused until the owner sets another signer.

## Evidence

- [buy](https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code) accepts only a signature that recovers to the stored signer; the code never asks the signer's account.
- [setSigner](https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code) replaces the sale signer; only the owner can call it.

## Reviewer notes

### Mechanism

buy() checks the whitelist, the zero amounts and the deadline window (deadBlk within expiryBlock of the current block), then validateSign() builds the EIP-712 digest through a proof verifier's action hash and requires ECDSA.recover to return the stored signer, consuming a per-buyer nonce. The sale then takes the payment (ETH or a whitelisted token) and transfers the native token out. setSigner (onlyOwner) rotates the key. Under EIP-8151 a sale signer whose account has real code is not recovered: ecrecover returns no address, the library's recover reverts with ECDSAInvalidSignature, and every buy reverts until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 354 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x3d60d074`, 1 address of the sweep runs this code.
- Signer 0x64df…4497 and owner 0x8471…3621 have no code and nonce 0 at the block; a key that has never sent a transaction is presumed live.
- Ruled out: an ERC-1271 path (neither selector is in the runtime code; the linked SignatureChecker is not compiled in), a proxy (EIP-1967 slot empty) and any other writer of the signer slot than setSigner.
- Probe: buy with a valid 65-byte low-s signature by private key 1 over an arbitrary digest, deadline block 26,590,005, reverts Invalid signature!, so it reaches the comparison with the stored signer.
- At the block the sale holds none of its token (HRE at 0x2d4e…5f78), so purchases cannot complete today until the sale is funded; the notice applies once it is.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): title no longer names the source file; split Evidence into two bullets; added checks for the signed terms, no ERC-1271, the stored signer, a well-formed other-key probe, the owner and the unfunded sale; corrected the revert reason in the mechanism.
