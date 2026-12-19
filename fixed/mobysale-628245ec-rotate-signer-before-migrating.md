---
id: mobysale-628245ec-rotate-signer-before-migrating
format: 2
title: 'MobySale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed purchase is shut for good unless the proxy is upgraded; only an upgrade can make a coded signer matter.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  name: MobySale
  code: verified
  code_url: https://etherscan.io/address/0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b#code
  proxy_of: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  copies: 2
  family: 2802f6410a7646046805a3138e1fefc0
  upgradeable: 'yes'
  admin: '0xe981f1def268952930e52d598238e53203d0baf4'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 577
  has: address signer = _getSignerForPurchaseRequest(_purchaseRequest, _signature);
  says: verifyPurchaseRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 578
  has: return signer == verifier;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 216
  has: function setVerifier(address _verifier) external onlyOwner {
  says: only the owner can change the signer with setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  fn: verifier()(address)
  is: '0x60e31441549992d9f43541fcdcd2691fd9950dd6'
  says: The signer it keeps in storage is 0x60e31441549992d9f43541fcdcd2691fd9950dd6 at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x60e31441549992d9f43541fcdcd2691fd9950dd6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: window-condition
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  lines:
  - 361
  - 362
  has: if (block.timestamp > _hardCapConfig.endTime) revert SaleEnded(); if (block.timestamp < _softLaunchConfig.endTime && totalSoftCapPurchasedAmount < _softLaunchConfig.cap) {
  says: the signature is checked only while the soft launch runs, and purchases revert after the hard cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: soft-launch
  call: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  fn: softLaunchConfig()(uint256,uint256,uint256)
  is:
  - 11493840000000000000000000
  - 1706796000
  - 1706968800
  says: the soft launch (cap, start, end) ended at 1706968800
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: hard-cap
  call: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  fn: hardCapConfig()(uint256,uint256,uint256)
  is:
  - 21006096000000000000000000
  - 1707314400
  - 1707573600
  says: the hard cap (cap, start, end) ended at 1707573600
  for:
  - evidence-3
  - notes
- id: soft-setter
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 158
  has: function setSoftLaunchConfig(SoftLaunchConfig memory _softLaunchConfig) external onlyOwner onlyWhenNotStarted {
  says: the soft-launch window can be set only before the sale starts
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: not-started-guard
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 136
  has: if (block.timestamp >= softLaunchConfig.startTime) revert SaleStarted();
  says: onlyWhenNotStarted reverts once the soft launch has started
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: hard-setter
  source: '0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b'
  file: contracts/MobySale.sol
  line: 181
  has: function setHardCapConfig(HardCapConfig memory _hardCapConfig) external onlyOwner {
  says: the owner can set the hard cap after the start, which does not reach the signature check
  for:
  - notes
- id: proxy-admin
  storage: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xe981f1def268952930e52d598238e53203d0baf4'
  says: the proxy admin (EIP-1967 slot) is the ProxyAdmin 0xe981…baf4
  for:
  - what
  - action
  - evidence-2
  - notes
- id: proxy-admin-upgrade
  bytecode: '0xe981f1def268952930e52d598238e53203d0baf4'
  has: 99a88ec4
  says: the ProxyAdmin has upgrade(address,address)
  for:
  - what
  - evidence-2
  - notes
- id: proxy-admin-owner
  call: '0xe981f1def268952930e52d598238e53203d0baf4'
  fn: owner()(address)
  is: '0xcc630026208e7d1d45cc4a4edbf7b4c3bb4e346a'
  says: the ProxyAdmin's owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: proxy-admin-owner-code
  code: '0xcc630026208e7d1d45cc4a4edbf7b4c3bb4e346a'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - evidence-3
  - notes
- id: proxy-admin-owner-live
  nonce: '0xcc630026208e7d1d45cc4a4edbf7b4c3bb4e346a'
  min: 1
  says: the ProxyAdmin's owner has sent transactions, so it can upgrade
  for:
  - what
  - action
  - notes
- id: owner
  call: '0x628245ecedb180e4ccbe31a3c05e19b6bcbd1f8e'
  fn: owner()(address)
  is: '0x9c199c4e810251864862b20bfcda290ae9db1808'
  says: MobySale's owner, who can call setVerifier, at the block
  for:
  - action
  - notes
- id: owner-threshold
  call: '0x9c199c4e810251864862b20bfcda290ae9db1808'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - notes
- id: owner-signers
  call: '0x9c199c4e810251864862b20bfcda290ae9db1808'
  fn: getOwners()(address[])
  is:
  - '0xcc630026208e7d1d45cc4a4edbf7b4c3bb4e346a'
  - '0x6fca7270b4ab33ec62093630ecd08aa805fef58a'
  - '0x91af49a250d1ecab7f2b0aae8f8cda56b5753f4e'
  says: the Safe has 3 signers
  for:
  - notes
- id: owner-live
  call: '0x9c199c4e810251864862b20bfcda290ae9db1808'
  fn: nonce()(uint256)
  is: 8
  says: the Safe has executed 8 transactions, so it can act
  for:
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok and source agrees: _purchase recovers ECDSA against the stored verifier only in the ended soft launch; setVerifier rotates it; only the live ProxyAdmin can reopen the window."
  claims: "076cb7823e9152dd097cb39aaa99cc08756cd11214bde2aa2808ad6ee8b01ab8"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok: _purchase (MobySale.sol:361-362) checks the stored verifier's ECDSA (577-578) only in the soft launch ended 1706968800; setVerifier (216) rotates it; no duplicate filed"
  claims: "99d75c644e8de2a933404034d7ea88f677308d28cfba11402352727a92d77401"
related: []
---

## What happens

MobySale checks the stored verifier's ECDSA signature only during its soft launch, which ended in February 2024, and the soft-launch window cannot be set once the sale has started. Only an upgrade of the proxy can reopen it; then a coded signer would break it. EIP-7702 delegations still work.

## Evidence

- [_purchase](https://etherscan.io/address/0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b#code) checks the signature against the stored verifier only while the soft launch runs, and reverts after the hard cap ends.
- [setSoftLaunchConfig](https://etherscan.io/address/0xbc9e588d279b797a16fa71f2f1dcdfcd53276b5b#code) works only before the sale starts; the [ProxyAdmin](https://etherscan.io/address/0xe981f1def268952930e52d598238e53203d0baf4) can upgrade the proxy.
- The soft launch ended at 1706968800 and the hard cap at 1707573600; the ProxyAdmin's owner is [0xcc63…346a](https://etherscan.io/address/0xcc630026208e7d1d45cc4a4edbf7b4c3bb4e346a), an account without code.

## Reviewer notes

### Mechanism

verifyPurchaseRequest (contracts/MobySale.sol, line 575) recovers a signer on line 577 and tests it on line 578 against the signer it keeps in storage (verifier() returns 0x60e31441549992d9f43541fcdcd2691fd9950dd6). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/MobySale.sol, line 216) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is shut by its own logic: _purchase checks the signature only while block.timestamp < softLaunchConfig.endTime (line 361), which was 1706968800, and reverts after hardCapConfig.endTime 1707573600. setSoftLaunchConfig is onlyWhenNotStarted (lines 158, 136), and the sale started at 1706796000, so no setter can reopen the signed window. The owner can still move the hard cap with setHardCapConfig (line 181), but purchases it reopens skip the signature. Only an upgrade through the ProxyAdmin 0xe981…baf4, owned by an account without code that has sent transactions, can; the path is not closed for good. MobySale's owner, a 2-of-3 Safe that has executed transactions, can replace the signer with setVerifier.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended soft launch, which only a proxy upgrade can reopen; migration notice and rating stand.
