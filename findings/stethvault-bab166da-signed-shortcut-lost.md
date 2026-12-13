---
id: stethvault-bab166da-signed-shortcut-lost
format: 2
title: Pods stETH vault share holders with real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; approve still works, and no shares exist
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbab166da690bfbd51c96f7698068d66049236e51'
  name: STETHVault
  project: pods-finance
  code: verified
  code_url: https://etherscan.io/address/0xbab166da690bfbd51c96f7698068d66049236e51#code
  copies: 2
  family: c79d612aa5d8d15df7a086b1cd3a587c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: team
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: contracts/vaults/STETHVault.sol
  line: 9
  has: '@author Pods Finance'
  says: the verified source names Pods Finance as its author
  for:
  - project
  - what
- id: recover
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: contracts/vaults/BaseVault.sol
  line: 328
  has: _mint(depositEntry.owner, shares);
  says: shares are minted to the depositors
  for:
  - whose
- id: supply
  call: '0xbab166da690bfbd51c96f7698068d66049236e51'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: ctrl
  call: '0xbab166da690bfbd51c96f7698068d66049236e51'
  fn: controller()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no controller is set at the block
  for:
  - evidence-2
  - what
- id: ctrl-src
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: contracts/vaults/BaseVault.sol
  line: 275
  has: return configuration.getParameter(address(this), "VAULT_CONTROLLER").toAddress();
  says: the controller is read from the configuration contract
  for:
  - what
- id: endround
  source: '0xbab166da690bfbd51c96f7698068d66049236e51'
  file: contracts/vaults/BaseVault.sol
  lines:
  - 294
  - 297
  has: function endRound() public virtual onlyController {
  says: only the controller can end a round and open deposit processing, where shares are minted
  for:
  - what
- id: cfg-owner
  call: '0xbab1eb701a50aa9eb476743c48a183bc721e7571'
  fn: owner()(address)
  args: []
  is: '0xe24e8beeba6219cd2f6fa25d5b04a0e78f19aa0a'
  says: the configuration contract's owner is a Safe
  for:
  - what
- id: set-owner
  call: '0xbab1eb701a50aa9eb476743c48a183bc721e7571'
  from: '0xe24e8beeba6219cd2f6fa25d5b04a0e78f19aa0a'
  data: '0x01b8c204000000000000000000000000bab166da690bfbd51c96f7698068d66049236e515641554c545f434f4e54524f4c4c4552000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can set this vault's VAULT_CONTROLLER parameter
  for:
  - what
- id: set-other
  call: '0xbab1eb701a50aa9eb476743c48a183bc721e7571'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x01b8c204000000000000000000000000bab166da690bfbd51c96f7698068d66049236e515641554c545f434f4e54524f4c4c4552000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot set the parameter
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
- who: r-bab166da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pods Finance stETH vault: share permit uses ECDSA only; approve works directly. INFORMATIONAL
    PQ-19 notice, not LOW. Dormant at the block (no shares, no controller) but the 2-of-6 config Safe can restart
    it. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (draft-ERC20Permit.sol:64-65) beside approve (ERC20.sol:136-138); totalSupply 0, controller 0, and the config owner's setParameter succeeds"
  claims: "e78ab4aba1dff9a710829435630f5549b1d13b2052cfff146391e6fcf16a4f45"
related: []
---

## What happens

Pods Finance's stETH vault lets share holders approve a spender by an ECDSA permit signature or by calling approve. Holders whose accounts take real code lose the permit; an EIP-7702 delegation keeps it. It has no shares and no controller now; its configuration owner can name one.

## Evidence

- [permit](https://etherscan.io/address/0xbab166da690bfbd51c96f7698068d66049236e51#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- The [vault](https://etherscan.io/address/0xbab166da690bfbd51c96f7698068d66049236e51#readContract) has a total supply of zero and its controller is the zero address.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 49-68) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (builtin ecrecover, all gas forwarded, ECDSA.sol line 171) and requires signer == owner before _approve. ERC20.approve (lines 136-138) sets the same allowance for the caller without a signature; redeem and withdraw (BaseVault lines 95-150) let the owner act directly and spend an allowance otherwise. Shares are minted only in _processDeposit (line 328), reached through processQueuedDeposits, which needs isProcessingDeposits, set only by endRound under onlyController. controller() reads VAULT_CONTROLLER from the configuration contract 0xbab1eb70…7571, which is zero at the block; setParameter there succeeds from its owner, a Safe 0xe24e8bee…aa0a, and reverts for others.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 49-68), and no isValidSignature appears in the source.
- Ruled out: a fixed gas amount: ECDSA.recover uses the builtin ecrecover (line 171), which forwards all gas.
- Ruled out: a path closed for good: the configuration owner can set VAULT_CONTROLLER (a call from it succeeds; from another address it reverts with Ownable), which lets rounds run and shares be minted.
- Ruled out: a proxy or unused implementation: the address is a standalone vault (no proxy slots, upgradeable no) with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
