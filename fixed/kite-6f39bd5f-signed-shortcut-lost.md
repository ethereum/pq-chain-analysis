---
id: kite-6f39bd5f-signed-shortcut-lost
format: 2
title: Kite holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  name: Kite
  code: verified
  code_url: https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: approve
  source: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply0
  call: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no KITE exists at the block
  for:
  - evidence-2
  - what
- id: init
  source: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  file: contracts/Kite.sol
  lines:
  - 20
  - 24
  has: _mint(msg.sender, TOTAL_SUPPLY);
  says: initialize, callable once by the owner, mints the whole supply to the owner
  for:
  - evidence-2
  - what
- id: init-flag
  storage: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  slot: '0x8'
  is: '0x0000000000000000000000725e318e181d7e1bb26c0d77ddc58ff6ba463fd800'
  says: 'slot 8 holds the owner with the paused and _isInitialized bytes both zero: initialize has not run'
  for:
  - evidence-2
  - what
- id: owner
  call: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  fn: owner()(address)
  args: []
  is: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  says: the owner that can call initialize
  for:
  - what
- id: owner-live
  call: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  fn: getThreshold()(uint256)
  args: []
  is: 4
  says: the owner is a live multisig contract with a threshold of 4
  for:
  - notes
- id: not-paused
  call: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused
  for:
  - notes
- id: no-pause
  selector: '0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8'
  fn: pause()
  absent: true
  says: the code has no pause function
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
- who: r-6f39bd5f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Kite permit ECDSA-only, approve open; not initialized, supply 0, live multisig
    owner can initialize and mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kite-6f39bd5f-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "744b1e068d20a05ac1199dad45cdecf4980910a91cf358f25457f96a2f68a749"
related: []
---

## What happens

Kite's permit sets an allowance when an ECDSA signature recovers to the holder; approve does the same by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No KITE exists at the block: the owner has not yet minted the supply.

## Evidence

- [permit](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#readContract) is zero: initialize, which mints the supply to the owner, has not run.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 42-65) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148) and requires it to equal owner, then calls _approve. There is no ERC-1271 branch. approve (ERC20.sol lines 120-124) sets the same allowance for msg.sender with no signature. Kite (Kite.sol) adds only initialize, an onlyOwner function that mints TOTAL_SUPPLY to the owner once, and ERC20Pausable's _update hook; it exposes no pause or unpause function, and paused() is false. At block 26,438,999 totalSupply is 0 and the _isInitialized byte in slot 8 is zero, so no KITE exists yet; the owner, a contract at 0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8 with getThreshold() 4, can still call initialize.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (ERC20Permit.sol line 59).
- Ruled out: a rated issue: nothing breaks with nobody migrating; permit forwards all gas to the recovery and approve needs no signature.
- Ruled out: a pause that blocks approve or permit: Kite exposes no pause or unpause selector, paused() is false, and _approve does not pass through the paused _update hook.
- Ruled out: not-affected as an unused address: the owner is a live contract that can still call initialize, so the token can come into use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
