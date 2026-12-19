---
id: gimbutistokengold-4ee29956-signed-shortcut-lost
format: 2
title: GXAU holders whose accounts take real code lose permit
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
  address: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  name: GimbutisTokenGold
  code: verified
  code_url: https://etherscan.io/address/0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4#code
  proxy_of: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  copies: 7
  family: dedec272efff80b0f5104e6f6c35ad1b
  upgradeable: 'yes'
  admin: '0xb69dd5f22ea98923e429e7995f10a098a48e4cbf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: ecrecover(hash, v, r, s)
  says: the library recovers with the ecrecover precompile
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  has: 1626ba7e
  absent: true
  says: the deployed implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  has: 20c13b0b
  absent: true
  says: the deployed implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  fn: approve(address,uint256)
  says: the deployed implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 141
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: symbol()(string)
  is: GXAU
  says: the token's symbol is GXAU
  for:
  - what
- id: supply
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: totalSupply()(uint256)
  is: '32000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: self-held
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  is: '32000000000000000000'
  says: the contract holds its whole supply itself
  for:
  - what
- id: toggle-off
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: toggleStatus()(bool)
  is: false
  says: the switch that opens transfers, buy and sell is off
  for:
  - what
- id: transfer-gated
  source: '0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4'
  file: contracts/GimbutisTokenGold.sol
  line: 418
  has: ) public override onlyActive returns (bool) {
  says: transfer needs the switch to be on
  for:
  - what
- id: supply-22m
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: totalSupply()(uint256)
  at: 22000000
  is: '32000000000000000000'
  says: the supply was the same at block 22,000,000
  for:
  - what
- id: self-held-22m
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  at: 22000000
  is: '32000000000000000000'
  says: the contract held the whole supply at block 22,000,000, so no holder existed then
  for:
  - what
- id: toggle-off-22m
  call: '0x4ee299566bc657d5fde2fdce9cc503fc7c3a72eb'
  fn: toggleStatus()(bool)
  at: 22000000
  is: false
  says: transfers were off at block 22,000,000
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
- who: r-4ee29956, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: it says only that transfers are off and the contract holds the supply; it must also say
    the token is dormant (self-held supply and switch off unchanged since block 22,000,000, checks self-held-22m,
    toggle-off-22m, supply-22m) and that the live owner EOA can reopen and mint (owner-is, owner-eoa, owner-live,
    toggle-open, mint-open), so holders may appear; what-3: the card names no holder, so a reader may think holders
    exist; with the supply self-held, nobody loses anything until the owner  (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GXAU holders whose accounts take real code lose permit. The GXAU token lets a holder approve a spender
    with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; a
    7702 delegation keeps working. Transfers are off and the contract holds the whole supply, so no holder exists;
    both unchanged since block 22M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None.
    Refuter: disagree. Dormancy sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA signer and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); direct approve stays; no 1271 selectors; admin can re-enable transfers."
  claims: "e56bb0cb39f30a679eb7f0c79298bf48897d04addc2bc4a7deda81a29357fe7b"
related: []
---

## What happens

The GXAU token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; a 7702 delegation keeps working. Transfers are off and the contract holds the whole supply, so no holder exists; both unchanged since block 22M.

## Evidence

- [permit](https://etherscan.io/address/0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc4f3cb5a4adb27bfe47f68213a2b7959e5a93ad4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, OpenZeppelin 4.9.4, lines 56-74) hashes the typed data, recovers the signer with ECDSAUpgradeable.recover (ecrecover, line 139) and requires it to equal the owner before _approve. approve (ERC20Upgradeable.sol, line 141) sets the caller's own allowance. Neither isValidSignature selector is in the deployed implementation, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. Transfers, buy and sell carry onlyActive and toggleStatus is false at the block; setToggleStatus is onlyAdmin, so the admin can switch them on again. buyWithPermit only calls another token's permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: another signed function: the token's own source recovers a signature only in permit (no other ecrecover or recover call in GimbutisTokenGold.sol).
- Ruled out: an ERC-1271 or code-size branch in permit: lines 56-74 have none, and neither selector is in the deployed implementation.
- Ruled out: an unused or retired address: the proxy answers name() 'Gimbutis Gold' and has a total supply; it is the address in use. The implementation behind it is not this card's address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
