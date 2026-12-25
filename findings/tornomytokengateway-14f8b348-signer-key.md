---
id: tornomytokengateway-14f8b348-signer-key
format: 2
title: "tDOGE gateway mints on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints tDOGE with nothing behind it; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  name: "TornomyTokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand tDOGE to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  line: 1662
  has: "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"
  says: "the mint signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  line: 1663
  has: "return mintAuthority == signer;"
  says: "the recovered address must equal the stored mint authority"
  for:
  - evidence-1
- id: "mintcall"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  line: 1569
  has: "if (!verifySignature(signedMessageHash, _sig)) {"
  says: "mint reverts when the signature check fails"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  lines: [1498, 1508]
  has: "mintAuthority = _nextMintAuthority;"
  says: "updateMintAuthority stores a new mint authority"
  for:
  - evidence-2
- id: "guard"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  line: 1445
  has: "msg.sender == mintAuthority || msg.sender == owner(),"
  says: "the owner or the current mint authority may call updateMintAuthority"
  for:
  - evidence-2
  - justification
  - action
- id: "authority"
  call: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  fn: "mintAuthority()(address)"
  is: "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"
  says: "the mint authority at the block"
  for:
  - evidence-2
- id: "owner"
  call: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  fn: "owner()(address)"
  is: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "mints"
  source: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  file: "TornomyTokenGateway.sol"
  line: 1598
  has: "token.mint(_recipient, receivedAmount);"
  says: "a valid request mints tokens to the recipient"
  for:
  - what
- id: "tokenowner"
  call: "0x7e17c0247dfece6fa0f36396df4b46680c175156"
  fn: "owner()(address)"
  is: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  says: "the gateway owns the token, so it is the one that mints it"
  for:
  - what
- id: "authcode"
  code: "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"
  is: "empty"
  says: "the mint authority has no code at the block"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  is: "empty"
  says: "the owner has no code at the block"
  for:
  - notes
  - justification
- id: "ownernonce"
  nonce: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  says: "the owner has sent 36 transactions"
  for:
  - notes
  - justification
  min: 36
- id: "symbol"
  call: "0x7e17c0247dfece6fa0f36396df4b46680c175156"
  fn: "symbol()(string)"
  is: "tDOGE"
  says: "the token is tDOGE"
  for:
  - notes
  - justification
- id: "supply"
  call: "0x7e17c0247dfece6fa0f36396df4b46680c175156"
  fn: "totalSupply()(uint256)"
  is: "24977738750000000000"
  says: "about 24.98 tDOGE exist"
  for:
  - notes
  - justification
- id: "nextn"
  call: "0x14f8b3488d07118ca6885568a61797a9c93593c0"
  fn: "nextN()(uint256)"
  is: "4"
  says: "four mints and burns have been recorded"
  for:
  - notes
  - justification
- id: "tdogebal"
  call: "0x7e17c0247dfece6fa0f36396df4b46680c175156"
  fn: "balanceOf(address)(uint256)"
  args: ["0x14f8b3488d07118ca6885568a61797a9c93593c0"]
  is: "0"
  says: "the gateway holds no tDOGE"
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
  note: "tools/verify_card.py, another model, from --prepare: One mint key, owner live, gateway owns tDOGE, no upgrade: read at the block; MEDIUM per step 3; garbled evidence ending fixed."
  claims: "3f14675e2051a71b67bd6ebdd9536d182770ac729625e43079517041912471a7"
related:
- tornomytokengateway-14f8b348-rotate-signer-before-migrating
---

## What happens

This gateway owns the tDOGE token and mints it to whoever brings a request signed by one stored key, checked with ECDSA. A quantum attacker who derives that key can mint tDOGE with nothing behind it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) lets the owner or the mint authority replace the key.

## Reviewer notes

### Mechanism

mint hashes symbol, recipient, amount, caller and nHash, rejects a spent hash, and calls verifySignature (line 1569). verifySignature (lines 1655-1664) wraps the hash as an eth_sign message, recovers it with the ECDSA library (65-byte signature, low s, v 27/28, then ecrecover, line 134) and returns mintAuthority == signer. On success it marks the hash spent and mints the amount minus the fee to the recipient and the fee to feeRecipient through the tDOGE token, whose owner is this gateway (token mint is onlyOwner, line 1330). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway that the token is handed to. At the block about 24.98 tDOGE exist and four mints and burns are recorded; the mint authority and the owner are key accounts without code, and the owner has sent 36 transactions.

### Checks

- eth_getCode at block 26,700,000: 16,985 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- Sourcify for 0x14f8b3488d07118ca6885568a61797a9c93593c0: verified, name TornomyTokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the mint authority, the owner, the token owner and the supply read at the block; a garbled ending of the second Evidence line removed; MEDIUM kept (exposure rubric, step 3: a new gateway that the token is handed to).