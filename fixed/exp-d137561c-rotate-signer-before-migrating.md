---
id: exp-d137561c-rotate-signer-before-migrating
format: 2
title: EXP token claims stop if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd137561c20be8e870d62e2ae92269f0950702f77'
  name: Exp
  code: verified
  code_url: https://etherscan.io/address/0x41062ded53728ac3a974bca3698789c72a7d4d33#code
  proxy_of: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42d8379b7c69c33b80ff9568491157b25d47c624'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: recover-mint
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  line: 259
  has: .toEthSignedMessageHash().recover(signature) == _signer, "Invalid signature");
  says: createInternetCoin requires the ECDSA-recovered signer to equal the stored _signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-deposit
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  line: 271
  has: '"ERC20-EXP-BURN", amount, timestamp, key)).toEthSignedMessageHash().recover(signature) == _signer'
  says: depositInternetCoin requires the ECDSA-recovered signer to equal the stored _signer
  for:
  - evidence-1
  - what
- id: mint
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  line: 260
  has: _mint(msg.sender, amount - costToClaim);
  says: a valid claim mints tokens to the calling user
  for:
  - what
- id: setter
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  lines:
  - 102
  - 104
  has: _signer = adr;
  says: setSignerAddress, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd137561c20be8e870d62e2ae92269f0950702f77'
  fn: owner()(address)
  is: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  says: the owner at the block is a live address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  min: 1344
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xd137561c20be8e870d62e2ae92269f0950702f77'
  slot: 255
  is: '0x000000000000000000000000bc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  says: the stored signer at the block is 0xbc9e…2ea7
  for:
  - what
- id: signer-code
  code: '0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: paused
  call: '0xd137561c20be8e870d62e2ae92269f0950702f77'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: tax-in
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  lines:
  - 211
  - 212
  has: _balances[address(this)] += sellCut;
  says: a taxed sale moves the sell tax to the contract itself
  for:
  - whose
- id: tax-out
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  lines:
  - 221
  - 223
  has: payable(walletAddress1).transfer(contractETHBalance * toWallet1Percentage / 100);
  says: the swapped tax proceeds go to the three team wallets
  for:
  - whose
- id: sweep
  source: '0x41062ded53728ac3a974bca3698789c72a7d4d33'
  file: contracts/Exp.sol
  lines:
  - 150
  - 153
  has: payable(msg.sender).transfer(contractETHBalance);
  says: the owner can send the contract's ETH to itself
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d137561c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds only sell-tax proceeds swept to the team wallets or the owner (Exp.sol
    150-153, 211-212, 221-223), not users'' money; the card should say operator (the card was edited after this
    answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EXP token proxy: mints claims and records deposits only when ECDSA matches the stored signer,
    no ERC-1271; the live owner can setSignerAddress first. Key-rotation notice: INFORMATIONAL (PQ-17). Refuter''s
    objection (whose) resolved: whose corrected to operator, backed by the sell-tax lines 150-153, 211-212, 221-223.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e37468c450de76f0d40f8f72bd4289684a0e9f70d7b7e0b736ab27dd270e72fb"
related: []
---

## What happens

The EXP token mints claimed tokens to a user, and records deposits, only with an ECDSA signature from one stored signer key. If that key's account moves to real code, both calls revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [createInternetCoin and depositInternetCoin](https://etherscan.io/address/0x41062ded53728ac3a974bca3698789c72a7d4d33#code) require the recovered signer to equal the stored _signer.
- [setSignerAddress](https://etherscan.io/address/0x41062ded53728ac3a974bca3698789c72a7d4d33#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running the Exp implementation. createInternetCoin (Exp.sol line 259) and depositInternetCoin (line 271) hash the caller, amount, timestamp and key, apply the Ethereum signed-message prefix, recover the signer with OpenZeppelin ECDSA and require it to equal _signer, then mint to the caller (line 260) or burn from the caller (line 272). _signer is in storage slot 255 (after the Initializable, Context, ERC20, Pausable, ERC20Pausable and Ownable slots and gaps, and the four Exp variables before it); at the block it holds 0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7, the constant set in initialize, an account without code that has sent no transaction. setSignerAddress (lines 102-104) is onlyOwner; owner() is 0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae, an account without code and nonce 1344, which also owns the proxy admin. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both functions only compare the ECDSA recovery with _signer (lines 259 and 271).
- Ruled out: a direct mint without a signature: no other public function mints; burn() lets holders burn directly but emits no deposit record for the backend.
- Ruled out: a key that is unset or already a contract: slot 255 holds the initialize constant, and that address has no code at the block.
- Ruled out: an unused implementation: this address is the initialized proxy (owner, signer and wallets set in its own storage).
- Ruled out: a break with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
