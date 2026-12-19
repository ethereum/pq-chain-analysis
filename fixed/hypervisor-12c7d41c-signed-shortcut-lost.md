---
id: hypervisor-12c7d41c-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xade38bd2e8d5a52e60047affe6e595bb5e61923a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to set allowances with approve, not permit, once their accounts run real code.
evidence_level: source
checks:
- id: permit
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  lines:
  - 57
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: contracts/Hypervisor.sol
  line: 160
  has: _mint(to, shares);
  says: deposit mints vault shares to the depositor's chosen address
  for:
  - what
- id: gate
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: contracts/Hypervisor.sol
  line: 120
  has: require(msg.sender == whitelistedAddress, "WHE");
  says: only the whitelisted address may deposit and mint shares
  for:
  - what
- id: setwl
  source: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  file: contracts/Hypervisor.sol
  lines:
  - 604
  - 605
  has: whitelistedAddress = _address;
  says: the owner sets the whitelisted depositor
  for:
  - notes
- id: supply
  call: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares are outstanding at the block
  for:
  - what
- id: whitelisted
  call: '0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a'
  fn: whitelistedAddress()(address)
  is: '0xade38bd2e8d5a52e60047affe6e595bb5e61923a'
  says: a whitelisted depositor is set at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-12c7d41c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hypervisor: share permit ECDSA-only, approve the direct twin; no shares at the block, a whitelisted
    depositor set. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA against the owner, approve direct; supply 0 and whitelisted depositor read, so dormant with a minter set"
  claims: "a1d2a1ed701e29af6d7b4355541c23eebfa4ac8198523c1ac3292d23abb8b28d"
related: []
---

## What happens

This liquidity vault's share tokens can be approved by a signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. No shares exist at this date; a whitelisted depositor is set and can mint new ones.

## Evidence

- [permit](https://etherscan.io/address/0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x12c7d41cdba9957728261f7b6fdcf895a6bb3f5a#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol lines 40-62) checks the deadline, hashes owner, spender, value, nonce and deadline, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 67) and requires signer == owner before _approve. Its only guards are the deadline argument, the holder's nonce and nonzero owner and spender: no pause, flag or window. ERC20.approve (lines 134-135) sets the same allowance for msg.sender without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve still works. deposit mints shares to depositors (Hypervisor.sol line 160) and only the whitelisted address may call it (line 120); the owner sets that address (setWhitelist, lines 604-606). At block 26,438,999 totalSupply is 0 and whitelistedAddress is 0xade38bd2e8d5a52e60047affe6e595bb5e61923a, the address the header reads as owner, so permit is open but no holder has shares today. withdraw burns only the caller's own shares and takes no signature (line 258).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 40-62) and no isValidSignature appears in the source.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards all gas (ECDSA.sol line 67).
- Ruled out: a rechecked signature: a permit is consumed when submitted (nonce incremented, ERC20Permit.sol line 60).
- Ruled out: implementation code only: the contract is set up by its constructor (Hypervisor.sol lines 81-101), not an initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
