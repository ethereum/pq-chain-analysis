---
id: katananft-31e189e2-rotate-signer-before-migrating
format: 2
title: Katana NFT whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  name: KatanaNFT
  code: verified
  code_url: https://etherscan.io/address/0x31e189e2595007fe911c64e5fa53be2ed9a21aca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb024b0d2fa51e56ea7ad4bbe179df23c7b7a8267'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Set a new signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: '@grexie/signable/contracts/Signable.sol'
  lines:
  - 33
  - 42
  has: ecrecover(
  says: the stored signer must equal the address ecrecover returns, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: mintwl
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: /src/contracts/KatanaNFT.sol
  lines:
  - 137
  - 148
  has: verifySignature(
  says: mintWhitelist runs the signature check and is gated by whenNotPaused
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: /src/contracts/KatanaNFT.sol
  lines:
  - 93
  - 95
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: /src/contracts/KatanaNFT.sol
  lines:
  - 113
  - 115
  has: function unpause() public onlyOwner {
  says: the owner can unpause minting
  for:
  - what
- id: withdraw
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: /src/contracts/Withdrawable.sol
  lines:
  - 26
  - 28
  has: function withdraw() external onlyOwner {
  says: only the owner withdraws the ETH paid for mints
  for:
  - whose
- id: owner
  call: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  fn: owner()(address)
  is: '0xb024b0d2fa51e56ea7ad4bbe179df23c7b7a8267'
  says: the owner that can set the signer and unpause
  for:
  - action
  - justification
  - what
- id: ownereoa
  nonce: '0xb024b0d2fa51e56ea7ad4bbe179df23c7b7a8267'
  min: 97
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  fn: signer()(address)
  is: '0x807572cfd7cf54f8659be5f0dde81236f11b4796'
  says: the stored signer key is set
  for:
  - what
- id: signercode
  code: '0x807572cfd7cf54f8659be5f0dde81236f11b4796'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: paused
  call: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: wltx
  tx: '0xab59d046034b4d1bd63238c0ad0e7d6c92dfa40ab7c5adf179dc5a4a4be5d2d3'
  to: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  ok: true
  says: a mintWhitelist call (selector 0x8ea466b9) succeeded
  for:
  - evidence-2
- id: signerthen
  call: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  fn: signer()(address)
  is: '0x807572cfd7cf54f8659be5f0dde81236f11b4796'
  at: 14390480
  says: the same signer key was stored when that mint went through
  for:
  - evidence-2
- id: publicmint
  source: '0x31e189e2595007fe911c64e5fa53be2ed9a21aca'
  file: /src/contracts/KatanaNFT.sol
  line: 117
  has: function mint(uint256 amount) external payable whenNotPaused {
  says: the public mint takes no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-31e189e2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; KatanaNFT whitelist mint accepts only the stored signer''s ECDSA
    signature, owner setSigner. Dormant: paused, live owner can unpause; 999 of 10,000. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist ECDSA vs stored signer, owner setSigner; state stated: paused, owner can unpause"
  claims: "7ab9176b3e8b35c57deb1bddfd44583a49ff02e52bb135afb3386c13f12fdc1b"
related: []
---

## What happens

This NFT contract's whitelist mint needs an ECDSA signature from one stored signer key; the public mint needs none. If that key's account takes real code, the signature fails; an EIP-7702 delegation keeps working. Minting is paused now; the owner can unpause it and replace the signer.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x31e189e2595007fe911c64e5fa53be2ed9a21aca#code) requires the stored signer to equal the ecrecover result; the owner can change it with setSigner.
- [A whitelist mint](https://etherscan.io/tx/0xab59d046034b4d1bd63238c0ad0e7d6c92dfa40ab7c5adf179dc5a4a4be5d2d3) signed by that key succeeded in March 2022.

## Reviewer notes

### Mechanism

mintWhitelist (KatanaNFT.sol 137-175) is whenNotPaused and runs the verifySignature modifier (Signable.sol 26-45): it reads signer(), requires it non-zero, and requires ecrecover over keccak(uniq, nonce, msg.sender, message) to equal it. There is no ERC-1271 branch. setSigner (KatanaNFT.sol 93-95) is onlyOwner and overwrites _signer. The owner at the block is an EOA with nonce 97. The contract is paused (paused() true); unpause is onlyOwner. The public mint and mintOwner need no signature, so only the whitelist mint at a buyer-specific price and allocation depends on the key. ETH paid for mints goes to the contract, and only the owner withdraws it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (Signable.sol 26-45).
- Ruled out: a closed path: the contract is paused, but the owner is a live EOA (nonce 97) that can unpause it, so the path is dormant, not closed.
- Ruled out: a gas limit fixed in code: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: copies, proxies or dependents: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
