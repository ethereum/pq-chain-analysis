---
id: bearntokengateway-8c8369e2-signer-key
format: 2
title: "Token gateway mints on one stored key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints at will; the owner can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  name: "BearnTokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum signature and give it the mint right."
evidence_level: source
checks:
- id: "recover"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  line: 1521
  has: "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"
  says: "verifySignature recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "no-1271-legacy"
  bytecode: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what]
- id: "match"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  line: 1522
  has: "return mintAuthority == signer;"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action]
- id: "setter"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  line: 1357
  has: "function updateMintAuthority"
  says: "updateMintAuthority changes the signer"
  for: [evidence-2, what]
- id: "setter-guard"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  lines: [1303, 1306]
  has: "msg.sender == mintAuthority || msg.sender == owner()"
  says: "onlyOwnerOrMintAuthority lets the owner or the current signer call updateMintAuthority"
  for: [evidence-2]
- id: "set-authority"
  call: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  data: "0x0130a33b0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36"
  is: "0x"
  says: "the owner can store another key"
  for: [evidence-2, justification, action]
- id: "set-authority-other"
  call: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  data: "0x0130a33b0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
- id: "mint-path"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  line: 1457
  has: "token.mint(_recipient, receivedAmount);"
  says: "a mint with a valid signature mints the token to the recipient"
  for: [what, notes]
- id: "token"
  call: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  fn: "token()(address)"
  is: "0x81859801b01764d4f0fa5e64729f5a6c3b91435b"
  says: "the gateway mints the token at 0x81859801"
  for: [notes]
- id: "token-owner"
  call: "0x81859801b01764d4f0fa5e64729f5a6c3b91435b"
  fn: "owner()(address)"
  is: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  says: "the token's owner, the one account that may mint it, is this gateway"
  for: [what, notes]
- id: "token-symbol"
  call: "0x81859801b01764d4f0fa5e64729f5a6c3b91435b"
  fn: "symbol()(string)"
  is: "BFIE"
  says: "the token's symbol"
  for: [notes]
- id: "token-mint-guard"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  line: 1209
  has: "function mint(address _to, uint _amount) external onlyOwner {"
  says: "the token mints only for its owner"
  for: [notes]
- id: "handover"
  source: "0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05"
  file: "BearnTokenGateway.sol"
  lines: [1346, 1350]
  has: "token.transferOwnership(address(_nextTokenOwner));"
  says: "the gateway's owner can hand the token to another gateway"
  for: [notes, action]
- id: "owner-eoa"
  code: "0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36"
  is: empty
  says: "the gateway's owner is an account without code"
  for: [notes]
- id: "owner-live"
  nonce: "0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36"
  is: 48
  says: "it has sent 48 transactions"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (1521-1522) gates mint, which mints BFIE (1457); the gateway owns the token; the owner can replace the key (set-authority) or hand the token on (1346-1350)"
  claims: "6abebfa7f69e01773990a65b1513c77ff1110cafedd7cc2b2e420c77c9ef14ef"
related:
- bearntokengateway-8c8369e2-rotate-signer-before-migrating
---

## What happens

This gateway mints tokens to a caller whose request one stored key signed with ECDSA. A quantum attacker who derives that key can mint any amount to itself and dilute every holder.

## Evidence

- [verifySignature](https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateMintAuthority](https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code) changes the signer; the owner or the current signer can call it.

## Reviewer notes

### Mechanism

The mint path calls verifySignature (BearnTokenGateway.sol 1515), which recovers the signer with ECDSA and requires mintAuthority() (1522). updateMintAuthority (1357-1368) takes the owner or the current signer. mint (1408-1457) then mints the BFIE token, which this gateway owns at the block, so the path is open. The owner, an account without code that has sent 48 transactions, can hand the token to another gateway with transferTokenOwnership (1346-1350). Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner can replace the key meanwhile.

### Checks

- eth_getCode at block 26,700,000: 14,340 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36
- Sourcify for 0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05: verified, name BearnTokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second check on a mint: the signature decides.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the gateway owns the token, so the mint path is open; its owner can move the token to a new gateway, so MEDIUM stands. Dropped a last-mint date no check backs.
