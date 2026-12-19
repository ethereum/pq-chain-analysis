---
id: dummymintabletoken-a6ebaffb-signed-shortcut-lost
format: 2
title: PRIMARY token's permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  name: DummyMintableToken
  code: verified
  code_url: https://etherscan.io/address/0xa6ebaffbc0bbbecaffab10499400ddde45da1f15#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their accounts take real code, and that approve keeps working.
evidence_level: source
checks:
- id: deadline
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit first checks that its deadline has not passed
  for:
  - what
- id: use-nonce
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: _useNonce(owner)
  says: each permit consumes and raises the holder's nonce
  for:
  - evidence-2
- id: recover
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: when ecrecover returns zero, ECDSA reports an invalid signature
  for:
  - what
- id: revert
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'ECDSA.recover then reverts with ECDSA: invalid signature'
  for:
  - notes
- id: approve
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-pause
  selector: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: paused()
  absent: true
  says: the code has no paused flag getter
  for:
  - what
- id: no-1271
  selector: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: owner
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: owner()(address)
  is: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  says: the owner is 0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452
  for:
  - evidence-2
- id: owner-eoa
  code: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: decimals
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - evidence-2
- id: supply
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: totalSupply()(uint256)
  is: '69420000000000000000'
  says: the supply is 69420000000000000000 base units
  for:
  - evidence-2
- id: bal-owner
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  is: '61420000000000000000'
  says: the owner holds 61420000000000000000 base units
  for:
  - evidence-2
- id: bal-x
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5b1bfc065eeff0fabdf8e9628d62e7fbd9752f9b'
  is: '8000000000000000000'
  says: 0x5b1bfc065eeff0fabdf8e9628d62e7fbd9752f9b holds 8000000000000000000 base units, the rest of the supply
  for:
  - evidence-2
- id: x-code
  code: '0x5b1bfc065eeff0fabdf8e9628d62e7fbd9752f9b'
  is: contract
  says: that second holder is a contract
  for:
  - evidence-2
- id: nonce-owner
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: nonces(address)(uint256)
  args:
  - '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  is: '0'
  says: the owner's permit nonce is 0
  for:
  - evidence-2
- id: nonce-x
  call: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  fn: nonces(address)(uint256)
  args:
  - '0x5b1bfc065eeff0fabdf8e9628d62e7fbd9752f9b'
  is: '0'
  says: the contract holder's permit nonce is 0
  for:
  - evidence-2
- id: oz-version
  source: '0xa6ebaffbc0bbbecaffab10499400ddde45da1f15'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0)
  says: the permit code is OpenZeppelin v4.9.0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a6ebaffb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PRIMARY token (DummyMintableToken): permit (OpenZeppelin 4.9.0) accepts only an ECDSA signer
    equal to the holder; approve stays open. Live: only a deadline guard, no pause. The owner (no code) holds 61.42
    of 69.42 and contract 0x5b1b holds 8; both permit nonces are 0. LOW -> INFORMATIONAL PQ-19, liveness. The refuter
    agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned-block checks confirm the live path, holder balances and zero nonces, with no duplicate finding."
  claims: "7474dfc996e4cfedb272b17cafb4ffc1c84a46c881ee866f225be378015be758"
related: []
---

## What happens

PRIMARY, an ERC-20 token, lets a holder set an allowance by calling approve or by signing a permit with ECDSA; permit is live and checks only its deadline besides the signature. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa6ebaffbc0bbbecaffab10499400ddde45da1f15#code) recovers the signer with ECDSA and requires it to be the holder before setting the allowance; approve sets it for the caller with no signature.
- The [owner](https://etherscan.io/address/0xa6ebaffbc0bbbecaffab10499400ddde45da1f15#code), an account without code, holds 61.42 of the 69.42 PRIMARY and a contract holds the other 8; neither has used permit.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 49-68, OpenZeppelin v4.9.0) checks only that the deadline has not passed, hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before _approve sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so ECDSA.recover reverts with "ECDSA: invalid signature" before any comparison with owner; an EIP-7702 delegation still recovers. approve (ERC20, lines 136-140) sets the caller's allowance with no signature, so the same act stays open by a direct call. permit has no ERC-1271 path, and the code has no pause function. At the block totalSupply is 69420000000000000000 (18 decimals); the owner 0xfb0c...9452, an account without code, holds 61420000000000000000 and the contract 0x5b1b...2f9b holds 8000000000000000000, which together make the supply. nonces is 0 for both, and a permit that succeeds raises it, so neither has used permit. The permit path is live: no guard but the deadline stands on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 49-68) and the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a pause that closes permit: the code has neither pause() nor paused().
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin's ECDSA calls the ecrecover builtin, which passes all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a proxy or clone: the address is a standalone contract (EIP-1967 slots empty, no upgrade selector) and nothing runs its code elsewhere in the dossier.
- Ruled out: the contract holder 0x5b1b...2f9b: it has code, so it cannot sign a permit today either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
