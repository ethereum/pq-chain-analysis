---
id: truthtoken-dae0fafd-signed-shortcut-lost
format: 2
title: TRUU holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  name: TruthToken
  code: verified
  code_url: https://etherscan.io/address/0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7#code
  proxy_of: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  copies: 1
  upgradeable: 'no'
value:
  usd: 1669
  basis: held
activity: {}
impact: liveness
action: Tell TRUU holders whose accounts will take real code to call approve instead of signing permits; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: symbol()(string)
  is: TRUU
  says: the token at this address is TRUU
  for:
  - what
- id: decimals
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: decimals()(uint8)
  is: '10'
  says: TRUU has 10 decimals
  for:
  - what
- id: supply
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: 100,000,000,000 TRUU are in supply
  for:
  - what
- id: bridge
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  is: '224821583493049894434'
  says: the Truth bridge holds 22,482,158,349.3 TRUU
  for:
  - notes
- id: recent
  logs: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  min: 5
  says: TRUU moved in at least five transfers in the last 2,000 blocks
  for:
  - notes
- id: impl
  storage: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  says: the proxy runs TruthToken 0xbc4ddcb0
  for:
  - what
- id: permit
  source: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: owner0
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner
  for:
  - evidence-3
  - upgradeable
- id: pending0
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no new owner is pending
  for:
  - evidence-3
  - upgradeable
- id: auth-src
  source: '0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7'
  file: contracts/TruthToken.sol
  line: 33
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade
  for:
  - evidence-3
  - upgradeable
- id: upg-dead
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  data: '0x4f1ef286000000000000000000000000bc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: an upgrade from any account other than the (zero) owner is refused
  for:
  - evidence-3
  - upgradeable
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dae0fafd, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (TRUU proxy of the removed TruthToken 0xbc4d...84c7): OZ permit ECDSA only
    (no ERC-1271) beside approve; 100B TRUU, 22.48B in the Truth bridge; owner and pending owner zero, so not upgradeable;
    the $1,669 is tokens stuck at the token address (whose unset). INFORMATIONAL PQ-19, liveness. Refuter agreed
    with no objection.'
related: []
---

## What happens

TRUU (100 billion in supply) lets a holder approve a spender by calling approve or by signing a permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xbc4ddcb0f6f0ee0f18a1588ffa4c8493d2fc84c7#code) sets the caller's own allowance with no signature.
- Nobody can upgrade the token: its [owner](https://etherscan.io/address/0xdae0fafd65385e7775cf75b1398735155ef6acd2#readProxyContract) is the zero address and no new owner is pending.

## Reviewer notes

### Mechanism

The ERC-1967 proxy delegates to TruthToken 0xbc4ddcb0 (OpenZeppelin 5 ERC20PermitUpgradeable, Ownable2Step, UUPS; 10 decimals, symbol TRUU). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, calls ECDSA.recover (plain ecrecover with no fixed gas amount, ECDSA.sol line 148) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then sets the allowance. approve (ERC20Upgradeable.sol lines 149-153) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation's code. Upgrades go through UUPS upgradeToAndCall, which calls _authorizeUpgrade (onlyOwner, TruthToken.sol line 33); owner() and pendingOwner() are both zero at the block, so nobody can upgrade or take ownership, and a call from another account reverts with OwnableUnauthorizedAccount. At the block the supply is 100,000,000,000 TRUU, of which the Truth bridge 0x50c02710 holds 22,482,158,349.3 TRUU and releases it to users in transfers within the last 2,000 blocks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: a locked balance: a holder with real code keeps transfer and approve, neither of which takes a signature.
- Ruled out: the implementation 0xbc4ddcb0 as its own row: it disables initializers in its constructor and is used behind this proxy (removed in review).
- Ruled out: whose: the tool's 1,669 USD is what the token's own address holds, money stuck at the token, not holders' deposits; left unset.
- Ruled out: upgradeable yes from the tool: the admin slot is empty and the UUPS upgrade needs the owner, which is the zero address with no pending owner, so it is no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
