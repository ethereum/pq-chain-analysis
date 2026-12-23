---
id: stakedlbtc-8236a870-signed-shortcut-lost
format: 2
title: Lombard LBTC permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8236a87084f8b84306f72007f36f2618a5634494'
  name: StakedLBTC
  project: lombard-finance
  code: verified
  code_url: https://etherscan.io/address/0xe15382bc6968a50c5ff5af193d03de6be4d0270f#code
  proxy_of: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  copies: 2
  family: e836eb6b79e108b5f72a8b1409a12f9e
  upgradeable: 'yes'
  admin: '0xbae061c73876952aa2c5e483b74dfa785425f879'
value:
  usd: 1305
  whose: users
  basis: held
activity:
  txs_90d: 16047
impact: liveness
action: Tell LBTC holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x8236a87084f8b84306f72007f36f2618a5634494'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e15382bc6968a50c5ff5af193d03de6be4d0270f'
  says: the proxy runs the StakedLBTC code at 0xe15382bc
  for:
  - what
- id: name
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: name()(string)
  is: Lombard Staked Bitcoin
  says: the token is Lombard Staked Bitcoin
  for:
  - what
- id: symbol
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: symbol()(string)
  is: LBTC
  says: its symbol is LBTC
  for:
  - notes
- id: permit-recover
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: totalSupply()(uint256)
  is: '603454640072'
  says: 6,034.5 LBTC (8 decimals) are outstanding at the block
  for:
  - whose
- id: morpho-bal
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
  is: '6119834289'
  says: Morpho Blue holds 61.2 LBTC deposited by its users
  for:
  - whose
- id: permit-tx
  tx: '0x2362cbe458556979f78525e60bc45347a4e7cee23aa323b57ab9cb564ec22caa'
  to: '0x38b0c12ab81976e9417d4ebfe2a34db6df22e6ad'
  ok: true
  says: a holder's transaction used an LBTC permit to supply 0.38 LBTC to Morpho Blue
  for:
  - evidence-2
  - whose
- id: permit-holder-eoa
  code: '0xdedb0ab71921049e48cb75d0390d40e5b0e5fff5'
  is: empty
  says: the holder that signed that permit has no code at the block
  for:
  - evidence-2
- id: team
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: contracts/LBTC/StakedLBTC.sol
  line: 11
  has: '@author Lombard.Finance'
  says: 'the verified source names the team: @author Lombard.Finance'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8236a870, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lombard LBTC proxy (StakedLBTC; 2 addresses): OZ permit ECDSA only (no ERC-1271) beside approve
    (not blocked by pause); signed mints are checked in the asset router, not here; 6,034.5 LBTC held by users;
    a real permit supplied LBTC to Morpho. LOW -> INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team lombard-finance rests on `team`: contracts/LBTC/StakedLBTC.sol lines 11-11: * @author Lombard.Finance"
  claims: "6c14bbc9342c61962bbe7c11c37fa5013beeeb1eaa7fcc007c0caaf128e4ea9a"
related: []
---

## What happens

Lombard's LBTC token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xe15382bc6968a50c5ff5af193d03de6be4d0270f#code) requires ECDSA.recover to return the named owner; approve sets the caller's allowance with no signature.
- [A holder's permit](https://etherscan.io/tx/0x2362cbe458556979f78525e60bc45347a4e7cee23aa323b57ab9cb564ec22caa) let a contract move 0.38 LBTC into Morpho in one transaction.

## Reviewer notes

### Mechanism

The proxy runs StakedLBTC at 0xe15382bc (EIP-1967 slot). permit is OpenZeppelin's ERC20PermitUpgradeable (lines 49-72): it checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, requires ECDSA.recover(hash, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable lines 155-159, not overridden) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Neither permit nor approve checks the transfer pause, and the token is not paused at the block. The supply of 6,034.5 LBTC is held by users; Morpho Blue alone holds 61.2 LBTC, and a real permit in the window (tx 0x2362cbe4) approved Morpho's bundler for a holder's EOA.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a permit owner with code: permit calls only ECDSA.recover (ERC20PermitUpgradeable line 66).
- Ruled out: the user fee approvals of mintWithFee: StakedLBTC forwards them to the asset router (lines 465-481) and checks no signature itself; the Lombard checkSignature library asks a signer with real code through ERC-1271 (EIP1271SignatureUtils lines 29-35).
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA.recover uses Solidity's ecrecover, which forwards no fixed gas amount.
- Ruled out: a pause closing the path: paused() is false at the block, and permit and approve do not check it.
- Ruled out: the implementation 0xe15382bc: used only behind this proxy, not on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
