---
id: simple7702account-00550f7e-7702-own-key-only
format: 2
title: Simple7702Account logic stops signing if an account takes it as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  name: Simple7702Account
  code: verified
  code_url: https://etherscan.io/address/0x00550f7eb614fc689d0754eb007ab8a1cb105500#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking this logic as real
  code.
evidence_level: source
checks:
- id: own
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  line: 45
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uop
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  line: 37
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated with that own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  line: 41
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  lines:
  - 49
  - 51
  has: msg.sender == address(this) ||
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-2
- id: doc
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  line: 14
  has: A minimal account to be used with EIP-7702
  says: the logic is documented as an account for EIP-7702
  for:
  - what
- id: name
  source: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  file: Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is BaseAccount
  says: the verified contract at this address is Simple7702Account
  for:
  - evidence-3
- id: code
  code: '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  is: contract
  bytes: 6493
  says: this address holds the logic's own code, not a delegation
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00550f7eb614fc689d0754eb007ab8a1cb105500'
  is: '0'
  says: the address holds 0 ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-00550f7e, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Simple7702Account logic (verified, not a proxy, holds 0 ETH) accepts user operations and ERC-1271
    requests only when ECDSA recovers the account itself (line 45). As an EIP-7702 delegation it keeps working,
    so it is a migration notice: PQ-20 INFORMATIONAL (was LOW). A holder who takes it as real code can no longer
    sign, and EIP-3607 stops the account sending. Fix: keep the delegation, or move to logic with another key, before
    taking it as real code. The author''s draft is unchanged and the refuter agreed. Delegators are not read (the
    study''s table lists none from its window).'
- who: "reader-123"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simple7702Account.sol:45 compares ECDSA.recover to address(this); lines 37/41 route user ops and ERC-1271 through it; no stored key, no transient vouch; address holds 0 ETH."
  claims: "fa7ea762b794153f87b4e3b659118a0a936317b8c87f134a2ee49d80449aacfe"
related: []
---

## What happens

This is account logic for EIP-7702 delegation, which keeps working. It accepts user operations and ERC-1271 requests only when ECDSA recovers the account itself. As real code, an account could not sign, and EIP-3607 stops it sending.

## Evidence

- The [logic](https://etherscan.io/address/0x00550f7eb614fc689d0754eb007ab8a1cb105500#code) validates user operations and ERC-1271 requests only when ECDSA recovers the account itself.
- Its [execute](https://etherscan.io/address/0x00550f7eb614fc689d0754eb007ab8a1cb105500#code) runs only for the account itself or the EntryPoint.
- The [address](https://etherscan.io/address/0x00550f7eb614fc689d0754eb007ab8a1cb105500) is the verified logic itself, and holds 0 ETH.

## Reviewer notes

### Mechanism

This address is the verified Simple7702Account logic (6,493 bytes, not a proxy), which accounts use through an EIP-7702 delegation. _checkSignature (line 45) returns ECDSA.recover(hash, signature) == address(this). User operations (line 37) and isValidSignature (line 41) use it. execute and executeBatch call _requireForExecute, which accepts only the account itself or the EntryPoint (lines 49-51); validateUserOp accepts only the EntryPoint. The logic has no owner, stored key or module. As a delegation, ecrecover still returns the account under EIP-8151. If an account took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending. The logic never vouches (no transient storage in its source).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another key, owner or module: _checkSignature compares with address(this) only (line 45).
- Ruled out: an ERC-1271 route for a signer with real code: isValidSignature uses the same own-key check (line 41).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile, so no gas amount is fixed here.
- Ruled out: unused-implementation: this is the delegate itself, and its one card stands for every account that delegates to exactly this address. The study's table lists no account on it and no call to it; the scan cannot show that none delegates, since it sees EIP-7702 delegations only from about block 26.4M. Accounts that delegate to it were not listed.
- Ruled out: value: the address holds 0 ETH; the 60 priced tokens of tools/tokens.json read 0 in the scaffold. Other tokens, and what delegating accounts hold, were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
