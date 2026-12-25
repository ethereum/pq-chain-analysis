---
id: cashmerecctp-d156ffb5-signer-key
format: 2
title: "USDC transfer service sets its fee on one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging it only changes the terms of the caller's own transfer; the admin can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  name: "CashmereCCTP"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd156ffb54871f4562744d6be5d6321b5bffca3b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a version that checks its transfer terms with a post-quantum signature."
evidence_level: source
checks:
- id: "compare"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  lines: [154, 156]
  has: "if (ecrecover(_hash, v, r, s) != state.signer) { revert InvalidSignature(); }"
  says: "the recovered address must equal the stored signer, or the call reverts"
  for: [what, evidence-1, justification, action]
- id: "v2-guarded"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  lines: [375, 392]
  has: "_verifySignature("
  says: "the internal transferV2 function carries the signature check"
  for: [what, evidence-1]
- id: "deposit"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  line: 402
  has: "tokenMessengerV2.depositForBurnWithHook("
  says: "the guarded transfer is what sends the USDC to Circle"
  for: [what]
- id: "pull"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  line: 308
  has: "_transferFrom(sender, address(this), usdcTransferAmount);"
  says: "the user's USDC is pulled in the same call that forwards it"
  for: [what, justification]
- id: "setter"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  line: 210
  has: "function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "setSigner replaces the stored signer and only an admin role holder can call it"
  for: [evidence-2, justification]
- id: "admin"
  call: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3a2de028a50779236eb9c4315522e66b7c9cbc8d"]
  is: true
  says: "0x3a2de028a50779236eb9c4315522e66b7c9cbc8d holds the admin role at the block"
  for: [evidence-2]
- id: "tx"
  tx: "0x6bc056844a93949e421bfbf30ae4f2df2d3197844c29c3b864be6d6e886c06fe"
  to: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  ok: true
  says: "a real transferV2 call with a signature succeeded"
  for: [what]
- id: "withdraw"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  lines: [231, 235]
  has: ") external onlyRole(DEFAULT_ADMIN_ROLE) nonReentrant {"
  says: "withdrawFee is callable only by an admin role holder"
  for: [evidence-2]
- id: "withdraw-pay"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  lines: [245, 246]
  has: "IERC20(usdc).transfer(_destination, _usdcAmount);"
  says: "withdrawFee sends the contract's USDC to the destination the admin names"
  for: [evidence-2]
- id: "signer-now"
  call: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  fn: "state()(address)"
  is: "0x37b92888c1fc6f10d35a5f687e508a5c1107becf"
  says: "the stored signer key"
  for: [what]
- id: "eth-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd156ffb54871f4562744d6be5d6321b5bffca3b6"]
  is: 229034028534049
  says: "the contract holds 0.000229 ETH"
  for: [whose]
- id: "withdraw-eth"
  source: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  file: "src/CashmereCCTP.sol"
  line: 246
  has: "(bool success, ) = payable(_destination).call{value: _nativeAmount}(\"\");"
  says: "withdrawFee sends the contract's ETH to the same destination"
  for: [whose]
- id: "forge-terms"
  call: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  data: "0x6827806f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000007d0424242424242424242424242424242424242424242424242424242424242424200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b4dfaeba5416f3b953fcebc42f9d6457115b9bf901687f47dea129d659a672f7475ddffa86a5418c5234c02162ac7c21867eecac2d25aba80496d363db9c64a11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xd156ffb54871f4562744d6be5d6321b5bffca3b6": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000001c9c3800000163cd2431ca38735c2fd438e2caa23f094191d89675b"}}}
  reverts_with: "0x90b8ec18"
  says: "zero-fee terms signed by a test key set as signer pass the check; the call then stops at TransferFailed pulling the sender's USDC"
  for: [what, evidence-1, justification, notes]
- id: "forge-terms-refused"
  call: "0xd156ffb54871f4562744d6be5d6321b5bffca3b6"
  data: "0x6827806f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000007d0424242424242424242424242424242424242424242424242424242424242424200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b4dfaeba5416f3b953fcebc42f9d6457115b9bf901687f47dea129d659a672f7475ddffa86a5418c5234c02162ac7c21867eecac2d25aba80496d363db9c64a11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: "the same terms revert with InvalidSignature while the test key is not the signer"
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-terms passes the signature check on a test signer and then only pulls the sender's own USDC; forge-terms-refused reverts with InvalidSignature; nothing held moves through it, so LOW."
  claims: "015aa33417bceef94306705d86bf4ce00ced5e6537b76dd7c7b1ba422a88d482"
related:
- cashmerecctp-d156ffb5-rotate-signer-before-migrating
---

## What happens

This contract sends a caller's own USDC to another chain through Circle, on terms signed with ECDSA by one stored key. A quantum attacker who derives that key can sign itself a transfer with almost no fee. Other people's funds aren't exposed.

## Evidence

- [The signature check](https://etherscan.io/address/0xd156ffb54871f4562744d6be5d6321b5bffca3b6#code) recovers the terms' signer with ecrecover and requires the stored key.
- The [admin](https://etherscan.io/address/0x3a2de028a50779236eb9c4315522e66b7c9cbc8d) can store another key, which still signs with ECDSA, and withdraws the fees.

## Reviewer notes

### Mechanism

_verifySignature (CashmereCCTP.sol 128-159) guards _transfer and _transferV2: ecrecover over the terms must equal state.signer. The USDC is pulled from the caller in the same call (308) and forwarded to Circle's messenger, so a forged signature only sets the caller's fee and gas drop. setSigner and withdrawFee need the admin role. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 11,937 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xd156ffb54871f4562744d6be5d6321b5bffca3b6: verified, name CashmereCCTP
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's USDC: the contract pulls it from the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; zero-fee terms signed by a test key pass the check, and the call then only pulls the sender's own USDC.
