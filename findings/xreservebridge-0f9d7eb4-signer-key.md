---
id: xreservebridge-0f9d7eb4-signer-key
format: 2
title: "Deposit bridge sets its terms on one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging it only changes the terms of the caller's own deposit; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xad938b235df9db4aad9963f84b451d834a871153"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a version that checks its deposit terms with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 79
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "fundsInXReserve recovers a signer with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "signer"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  fn: "getSignerAddress()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block"
  for: [what]
- id: "setter"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 151
  has: "function setSignerAddress"
  says: "setSignerAddress changes the signer"
  for: [evidence-2, justification]
- id: "pull"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 87
  has: "safeTransferFrom(msg.sender, address(this), params.amount);"
  says: "the tokens come from the caller"
  for: [what, justification]
- id: "set-signer"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0x046dc1660000000000000000000000000000000000000000000000000000000000000001"
  from: "0xad938b235df9db4aad9963f84b451d834a871153"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-2, justification]
- id: "set-signer-other"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0x046dc1660000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification]
- id: "forge-terms"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0xc7609405000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000742424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004122d8ac383a6d192da6e84cd0e7406943bc280edf67ef72711cd42eca33bad37039b34c76b4947d2b5743ec989d113349f92ae58c5d0b42b4d286bfe986d3227c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0f9d7eb4e21f0ab2a286222e3108241678c592af": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  reverts_with: "ERC20: transfer amount exceeds allowance"
  says: "terms signed by a test key stored as signer pass the check; the call then stops pulling the sender's own USDC"
  for: [what, evidence-1, justification, notes]
- id: "forge-terms-refused"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0xc7609405000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000742424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004122d8ac383a6d192da6e84cd0e7406943bc280edf67ef72711cd42eca33bad37039b34c76b4947d2b5743ec989d113349f92ae58c5d0b42b4d286bfe986d3227c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "InvalidSignature"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-terms passes the signature check on a test signer and then only pulls the sender's own tokens; forge-terms-refused reverts with InvalidSignature; nothing held moves through it, so LOW."
  claims: "614ec32ca4135a663c6dbabb271e6369ee5b7d5c9fc09f00cffc0a86f0ff021a"
related:
- xreservebridge-0f9d7eb4-rotate-signer-before-migrating
---

## What happens

This contract forwards a caller's own tokens to another chain on terms signed with ECDSA by one stored key. A quantum attacker who derives that key can sign the terms of its own deposits. Other people's funds aren't exposed.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code) recovers the terms' signer with ECDSA and requires the stored key.
- [setSignerAddress](https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code) lets the operator store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

fundsInXReserve (XReserveBridge.sol 67-112) recovers the signer of the hash of its terms and the sender with ECDSA (79), requires the stored signer, pulls the amount from the caller (87), keeps the commission and passes the rest to the reserve contract. A forged signature sets only the caller's commission and limits. setSignerAddress is the owner's. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 6,116 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xad938b235df9db4aad9963f84b451d834a871153
- Sourcify for 0x0f9d7eb4e21f0ab2a286222e3108241678c592af: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: another person's tokens: the contract pulls them from the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; terms signed by a test key pass the check, and the call then only pulls the sender's own tokens.
