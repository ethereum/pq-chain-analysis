---
id: vandvminter-d313e148-rotate-signer-before-migrating
format: 2
title: VAndVMinter owner key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks if the owner's account takes real code; the owner can hand ownership to another account first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  name: VAndVMinter
  code: verified
  code_url: https://etherscan.io/address/0xd313e1481404d62efedd5c831e4513b4334dfa8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd644ea99bb655c749502eb21f3b198605da64d12'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership with transferOwnership to a new account before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  file: C/Users/Luke/Projects/wolfgame-contract/contracts/VAndVMinter.sol
  line: 18
  has: contract VAndVMinter is
  says: the contract's name
  for:
  - name
- id: wl
  source: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  file: C/Users/Luke/Projects/wolfgame-contract/contracts/VAndVMinter.sol
  line: 105
  has: function mintWhitelist(uint256 amount, bytes memory nonce, bytes memory signature) external payable nonReentrant
    whenNotPaused
  says: the whitelist mint is guarded by the paused flag
  for:
  - what
- id: valid
  source: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  file: C/Users/Luke/Projects/wolfgame-contract/contracts/VAndVMinter.sol
  line: 307
  has: return owner() == result.recover(signature);
  says: the request is valid when the owner equals the address recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  file: C/Users/Luke/Projects/wolfgame-contract/contracts/Ownable.sol
  line: 61
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - justification
- id: setpaused
  source: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  file: C/Users/Luke/Projects/wolfgame-contract/contracts/VAndVMinter.sol
  line: 211
  has: function setPaused(bool enabled) external onlyOwner
  says: the owner can pause or unpause
  for:
  - what
- id: owner
  call: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  fn: owner()(address)
  is: '0xd644ea99bb655c749502eb21f3b198605da64d12'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xd644ea99bb655c749502eb21f3b198605da64d12'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xd644ea99bb655c749502eb21f3b198605da64d12'
  min: 1
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: paused
  call: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  fn: paused()(bool)
  is: true
  says: the paused flag reads true
  for:
  - what
- id: wl-active
  call: '0xd313e1481404d62efedd5c831e4513b4334dfa8b'
  fn: whitelistActive()(bool)
  is: true
  says: the whitelist flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd313e148, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Breaks if the owner''s account takes real code; the owner can hand ownership
    to another account first.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist (VAndVMinter.sol:105) needs _isValidRequest (line 307: owner() == result.recover(signature)); owner has no code (nonce 1773); paused and whitelistActive read true, setPaused is onlyOwner."
  claims: "cf01fcac21e69feb160874079fe120997cc1f2adfecd30a26f5b9c19ef4089cb"
related: []
---

## What happens

The whitelist mint needs a signature that recovers by ECDSA to the contract's owner, an account with no code. The paused flag reads true and the whitelist flag reads true; the owner can unpause. If the owner's account takes real code, no signature recovers to it.

## Evidence

- [The signature check](https://etherscan.io/address/0xd313e1481404d62efedd5c831e4513b4334dfa8b#code) compares the owner with the address recovered from the signature.
- [The owner](https://etherscan.io/address/0xd313e1481404d62efedd5c831e4513b4334dfa8b#readContract) is an account with no code that has sent transactions.

## Reviewer notes

### Mechanism

wl and valid: the whitelist mint calls the signature check, which returns whether owner() equals the address recovered from the signature (valid). transfer: transferOwnership(address) is onlyOwner, so it moves the signer. owner, owner-eoa, owner-nonce read the owner and its account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: the checks above read no gas amount (not a PQ-14 row).
- Ruled out: State at the block: paused reads true, whitelist flag reads true (paused, wl-active).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
