---
id: ufragments-917a5b94-signed-shortcut-lost
format: 2
title: xOPS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x917a5b94d074d6028f5be568bb7c175b1199c46a'
  name: UFragments
  code: verified
  code_url: https://etherscan.io/address/0x64206d49abb0e3dfac3b68654e49edcd40a3d47f#code
  proxy_of: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70bb46bf46f36e72e3e2bcb113d8a16955b78b0d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  file: contracts/UFragments.sol
  line: 364
  has: function permit(
  says: permit is defined here in the implementation
  for:
  - evidence-1
  - what
- id: recover
  source: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  file: contracts/UFragments.sol
  line: 383
  has: require(owner == ecrecover(digest, v, r, s));
  says: permit requires the ECDSA-recovered address to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  file: contracts/UFragments.sol
  line: 315
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: approve is a direct call open to any holder
  for:
  - evidence-2
  - what
- id: approve-set
  source: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  file: contracts/UFragments.sol
  line: 316
  has: _allowedFragments[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64206d49abb0e3dfac3b68654e49edcd40a3d47f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x917a5b94d074d6028f5be568bb7c175b1199c46a'
  fn: totalSupply()(uint256)
  is: '50000000000000000'
  says: the token has a supply through this proxy
  for:
  - what
- id: symbol
  call: '0x917a5b94d074d6028f5be568bb7c175b1199c46a'
  fn: symbol()(string)
  is: xOPS
  says: the token's symbol through this proxy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-917a5b94, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UFragments (xOPS) proxy: permit is ECDSA only, beside approve for the caller; supply at the block.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed after one read;
    no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (recover); approve direct (approve-set); supply and symbol read at the block"
  claims: "300ba6cdd3b4a28897b6fc1f6bd8a112316ebba0741f9a10c782f0fc5f61ea88"
related: []
---

## What happens

The xOPS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x64206d49abb0e3dfac3b68654e49edcd40a3d47f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x64206d49abb0e3dfac3b68654e49edcd40a3d47f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation is UFragments. permit (UFragments.sol, lines 364-389) checks the deadline, builds the EIP-712 digest from the holder's nonce and requires the holder to equal the ECDSA-recovered address (line 383) before it sets the allowance. approve (lines 315-320) sets the caller's own allowance directly. Nothing in permit calls the holder's account, and neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. No other function recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 364-389).
- Ruled out: another signed function: ecrecover appears only on line 383 of the implementation's source.
- Ruled out: an unused address: totalSupply() through the proxy is above zero at the block, so the proxy was initialized.
- Ruled out: the implementation address itself: it is a separate row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
