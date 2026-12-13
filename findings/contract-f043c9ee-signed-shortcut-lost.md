---
id: contract-f043c9ee-signed-shortcut-lost
format: 2
title: MILADY token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf043c9ee276336482a14c553296f5f52e64f8607'
  code: verified
  code_url: https://etherscan.io/address/0x050a82b16ea46563bc1a01b9662b4cc4c892c31b#code
  proxy_of: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  copies: 1
  upgradeable: 'no'
  admin: '0xfb88afd1243a55256c119d8c2b27e1f83b97ba0e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, not by permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 70
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender over the holder's own tokens
  for:
  - evidence-1
  - whose
- id: approve
  source: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  file: src/contracts/CollectionToken.sol
  lines:
  - 147
  - 154
  has: return super.approve(spender, amount);
  says: a holder can approve directly without a signature
  for:
  - action
  - justification
  - what
- id: mint
  source: '0xfb88afd1243a55256c119d8c2b27e1f83b97ba0e'
  file: src/contracts/Locker.sol
  line: 172
  has: token.mint(_recipient, tokenIdsLength * 1 ether);
  says: the Locker mints collection tokens to depositors of NFTs
  for:
  - what
  - whose
- id: owner
  call: '0xf043c9ee276336482a14c553296f5f52e64f8607'
  fn: owner()(address)
  is: '0xfb88afd1243a55256c119d8c2b27e1f83b97ba0e'
  says: the token is owned by the Locker
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xf043c9ee276336482a14c553296f5f52e64f8607'
  fn: symbol()(string)
  is: MILADY
  says: the token's symbol is MILADY
  for:
  - what
- id: supply
  call: '0xf043c9ee276336482a14c553296f5f52e64f8607'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: impl
  call: '0xfb88afd1243a55256c119d8c2b27e1f83b97ba0e'
  fn: tokenImplementation()(address)
  is: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  says: the Locker clones CollectionToken 0x050a82b1 for each collection
  for:
  - evidence-2
  - proxy_of
- id: clone
  bytecode: '0xf043c9ee276336482a14c553296f5f52e64f8607'
  has: 73050a82b16ea46563bc1a01b9662b4cc4c892c31b5af4
  says: the address delegate-calls the hard-coded implementation 0x050a82b1
  for:
  - evidence-2
  - proxy_of
  - upgradeable
- id: no-upgrade
  selector: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no UUPS upgrade function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x050a82b16ea46563bc1a01b9662b4cc4c892c31b'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f043c9ee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MILADY CollectionToken clone of 0x050a82b1, deployed and owned by its Locker: permit uses OpenZeppelin
    ECDSA.recover, no ERC-1271; direct approve still works. Supply 0 at the block, but deposits can still mint.
    LOW to INFORMATIONAL, PQ-19 migration notice. proxy_of and upgradeable no backed by checks; no project slug.
    Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers ECDSA-only and reverts unless signer==owner (ERC20PermitUpgradeable.sol:65-68) while direct approve remains (CollectionToken.sol:147-154); all checks ok, no duplicate"
  claims: "8cdb6c7216288dff1e43727739dfd1a8ff4c918c2d7c039d23718b1924932549"
related: []
---

## What happens

This MILADY token, minted by its Locker for deposited NFTs, lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; a direct approve still works, and an EIP-7702 delegation keeps permit working. Its supply is zero at the block.

## Evidence

- [permit](https://eth.blockscout.com/address/0x050a82b16ea46563bc1a01b9662b4cc4c892c31b?tab=contract) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- This [address](https://etherscan.io/address/0xf043c9ee276336482a14c553296f5f52e64f8607) is a fixed clone of that code, deployed and owned by its Locker; its supply is zero.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy that delegate-calls the hard-coded CollectionToken implementation 0x050a82b1. CollectionToken inherits OpenZeppelin ERC20PermitUpgradeable: permit (lines 53-71) builds the EIP-712 hash, calls ECDSA.recover and reverts unless the recovered address equals owner, then approves. There is no ERC-1271 branch, so an owner whose account has real code gets nothing back from the precompile under EIP-8151 and its permit reverts; an EIP-7702 delegation still recovers. approve (CollectionToken lines 147-154) stays open to the holder by a direct call. The Locker (owner) mints 1 token per deposited NFT (Locker.sol line 172) and burns via burnFrom on redeem, which needs an allowance the holder can give by approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 65-68).
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover with all gas, not a constant below 6,100.
- Ruled out: a signature held by another party and checked later: a permit is used once by the spender and the holder can approve directly, so this is a notice, not a rated finding.
- Ruled out: unused implementation: this address is an initialized clone (name Milady, owner the Locker, isCollectionToken true), not the implementation; its supply is zero at the block.
- Ruled out: Permit2: the token reports an infinite allowance to Permit2, whose own signatures are checked by Permit2, not by this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
