---
id: wagies-56a4806b-signer-upgrade-only
format: 2
title: Wagies mints stop if its fixed signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  name: Wagies
  code: verified
  code_url: https://etherscan.io/address/0x436548d4a07ef18923f417a75ef89d83d5dcf384#code
  proxy_of: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  copies: 1
  upgradeable: 'yes'
  admin: '0x032171e9e94780015e60cb553a39d63a36663e8d'
value:
  usd: 1288
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the contract to a new signer before the signer key's account takes real code.
evidence_level: source
checks:
- id: signer
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  line: 53
  has: address constant SIGNER = 0x084C03d1Abb45b34e842762995fC8bA7D8489436;
  says: the signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: signer-bytes
  bytecode: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  has: 084c03d1abb45b34e842762995fc8ba7d8489436
  says: the implementation's runtime code holds the signer address
  for:
  - what
- id: verify
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  line: 258
  has: toEthSignedMessageHash().recover(v, r, s) != SIGNER) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  lines:
  - 125
  - 134
  has: _verifySignature(msg.sender, v, r, s);
  says: mint checks the signature before minting
  for:
  - evidence-1
  - what
- id: authorize
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  line: 325
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmint
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  lines:
  - 232
  - 235
  has: if((_isManualEnabler[msg.sender] == false) && (msg.sender != owner())) revert();
  says: the owner or an enabler can open a new mint period
  for:
  - what
- id: withdraw
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  lines:
  - 250
  - 253
  has: function withdraw(address to) external onlyOwner {
  says: the owner withdraws the ETH the contract holds
  for:
  - whose
- id: impl
  storage: '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000436548d4a07ef18923f417a75ef89d83d5dcf384'
  says: the proxy runs the Wagies implementation
  for:
  - evidence-2
  - what
- id: owner
  call: '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  fn: owner()(address)
  is: '0x032171e9e94780015e60cb553a39d63a36663e8d'
  says: the owner is a Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x032171e9e94780015e60cb553a39d63a36663e8d'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - action
  - evidence-2
- id: remaining
  call: '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  fn: remainingMints()(uint256)
  is: '0'
  says: no mints are available at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  is: '714000000000000000'
  says: the contract holds 0.714 ETH
  for:
  - whose
- id: signer-code
  code: '0x084c03d1abb45b34e842762995fc8ba7d8489436'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x084c03d1abb45b34e842762995fc8ba7d8489436'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: paused
  call: '0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69'
  fn: isPaused()(bool)
  is: 'false'
  says: the mint is not paused
  for:
  - notes
- id: version
  call: '0x032171e9e94780015e60cb553a39d63a36663e8d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: indicators
  source: '0x436548d4a07ef18923f417a75ef89d83d5dcf384'
  file: src/Wagies.sol
  lines:
  - 148
  - 159
  has: function ethPriceIndicatorEnable(uint256 difference) external onlyIndicator(_ethPriceIndicator) {
  says: two indicator contracts can also open a mint period
  for:
  - notes
- id: "who-sends"
  source: "0x436548d4a07ef18923f417a75ef89d83d5dcf384"
  file: "src/Wagies.sol"
  line: 133
  has: "_mint(msg.sender, amount);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56a4806b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: Wagies mints only on a signature from a signer constant in the code;
    the owner, a live 2-of-3 Safe, can upgrade to a new signer, and nothing breaks unless the signer key''s account
    takes real code first. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Wagies.sol:125-134) requires recovery to constant SIGNER (line 53, 258), changeable only via onlyOwner upgrade (line 325); owner is a 2-of-3 Safe, checks pass"
  claims: "530616b5558718a5f39d16d5246ddd538121b2529b0b0b95a89227dc2a3966d9"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only a reopened mint stops (remainingMints 0); the owner withdraws the ETH; SIGNER is a constant, only a 2-of-3 Safe upgrade replaces it, so third-party."
  claims: "2785b17474db38ed37e1f3d09d4998a6a8a30ccfd7ea28d7e1a940993843442d"
related: []
---

## What happens

Wagies mints NFTs to buyers who present a signature from a signer key written into its code. If that key's account takes real code, mints fail until the owner upgrades the contract. Buyers cannot make it vouch. No mint period is open at the block, and the owner can open one.

## Evidence

- [mint](https://etherscan.io/address/0x436548d4a07ef18923f417a75ef89d83d5dcf384#code) reverts unless the signature recovers to the signer address fixed in the code.
- [The proxy](https://etherscan.io/address/0x56a4806bac3ac0a35b41dee8ff7d7f19a00b8e69#code) can be upgraded by its owner, a Safe with a 2-of-3 threshold.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to the Wagies implementation (UUPS). mint (Wagies.sol, lines 125-134) is the signed path: _verifySignature (line 258) hashes the buyer's address, recovers the signer with OpenZeppelin ECDSA and reverts unless it equals the constant SIGNER (line 53), 0x084c03d1abb45b34e842762995fc8ba7d8489436. Nothing stores the signer, so only a new implementation can change it; _authorizeUpgrade (line 325) is onlyOwner, and the owner is a Safe 1.4.1 with threshold 2 of 3 owners. At the block remainingMints() is 0 (the period ended or the cap was reached) and the mint is not paused; setMintManual (lines 232-235) lets the owner or an enabler open a new period, and two indicator contracts can also open one. The contract holds 0.714 ETH from sales, which withdraw (lines 250-253) sends wherever the owner says. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature (line 258) only compares the ECDSA result with the constant.
- Ruled out: a stored signer that a setter could replace: SIGNER is a constant (line 53) and appears in the implementation's runtime bytecode.
- Ruled out: a closed path: the owner Safe is a live contract and setMintManual (lines 232-235) lets it open a new mint period.
- Ruled out: the signer already having code: its account is empty at the block, and its nonce is 0 (it signs off chain).
- Ruled out: a rated issue: the recovery goes through the Solidity ecrecover call with all gas, so nothing breaks under the change with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
