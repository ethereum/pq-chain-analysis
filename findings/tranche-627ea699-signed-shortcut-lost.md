---
id: tranche-627ea699-signed-shortcut-lost
format: 2
title: Strata Senior mHYPER holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  name: Tranche
  code: verified
  code_url: https://etherscan.io/address/0x461d16d844599fc68d33ccde736a3807945d0b83#code
  proxy_of: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  copies: 1
  upgradeable: 'yes'
  admin: '0x39f28730868f8bddbe5a8c1621c758dd12f7ae70'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their accounts take real code, and that a direct approve call
  still works.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000461d16d844599fc68d33ccde736a3807945d0b83'
  says: the proxy runs Tranche at 0x461d16d844599fc68d33ccde736a3807945d0b83
  for:
  - evidence-3
- id: proxy-code
  code: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  is: contract
  bytes: 813
  says: the address has 813 bytes of proxy code
  for:
  - notes
- id: name
  call: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  fn: name()(string)
  is: Strata Senior mHYPER
  says: the token's name at the block is Strata Senior mHYPER
  for:
  - what
- id: supply
  call: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  fn: totalSupply()(uint256)
  is: '579143332517871648144481'
  says: the share token has a supply at this address, so it is in use here
  for:
  - evidence-3
  - whose
- id: mint
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: contracts/tranches/Tranche.sol
  lines:
  - 226
  - 227
  has: _mint(receiver, shares);
  says: shares are minted to the receiver for the assets paid in
  for:
  - whose
- id: inherit
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: contracts/tranches/Tranche.sol
  line: 17
  has: contract Tranche is ITranche, CDOComponent, ERC4626Upgradeable, ERC20PermitUpgradeable {
  says: Tranche takes permit from OpenZeppelin's ERC20PermitUpgradeable
  for:
  - notes
- id: permit-sel
  selector: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries the permit function
  for:
  - notes
- id: permit-body
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 57
  has: function permit(
  says: permit takes the holder, spender, value, deadline and signature
  for:
  - notes
- id: permit-guards
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 58
  - 62
  has: _useNonce(owner), deadline
  says: permit's checks before recovery are the signed deadline and the owner's nonce
  for:
  - notes
- id: permit-recover
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a recovered signer other than the owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call, with no gas amount fixed
  for:
  - evidence-1
- id: permit-live
  call: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit with a future deadline reaches the signer comparison at the block
  for:
  - evidence-2
  - what
- id: approve
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  fn: approve(address,uint256)
  says: the implementation's code carries approve
  for:
  - action
- id: owner-exit
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: contracts/tranches/Tranche.sol
  lines:
  - 302
  - 304
  has: _spendAllowance(owner, caller, sharesGross);
  says: the allowance is spent only when someone other than the owner withdraws
  for:
  - notes
- id: no-1271
  bytecode: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: cdo
  call: '0x627ea69929212916ec57b1b26d2e1a19f6129b53'
  fn: cdo()(address)
  is: '0x39c7e67b25fb14eaec8717b20664c2e35327e6cf'
  says: the tranche's CDO is 0x39c7e67b25fb14eaec8717b20664c2e35327e6cf
  for:
  - notes
- id: assets
  source: '0x461d16d844599fc68d33ccde736a3807945d0b83'
  file: contracts/tranches/Tranche.sol
  line: 53
  has: return cdo.totalAssets(address(this));
  says: the tranche's total assets are read from the CDO
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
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
- who: r-627ea699, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tranche, an 813-byte proxy at 0x627ea699 running implementation 0x461d16d8: permit recovers the signer
    with ECDSA and requires the holder named in the call, neither ERC-1271 selector is in the implementation, and
    a direct approve sets the same allowance, so a holder whose account takes real code loses only the permit. A
    valid permit signed for this proxy''s own domain completes at block 26,438,999 and a bogus one stops at ERC2612InvalidSigner.
    The sibling card tranche-e28a0b12 is a different proxy (0xe28a) on a different implementation (0xc8ef), so not
    a duplicate here. The proxy holds /bin/bash ETH and USDC and the CDO, admin and proxy hold none of the 579,143
    shares, so whose: users rests on the shares, not on anything held at the address; activity is not established.
    The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder, a valid permit for this proxy's domain completes at the block, no ERC-1271 selector exists, and approve sets the same allowance."
  claims: "c136c8d527fd46eaa75ef6e2588df55d0cb4a542c678ffa3d315766adfb8b236"
related: []
---

## What happens

The Strata Senior mHYPER tranche token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly; permit is open at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x461d16d844599fc68d33ccde736a3807945d0b83#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- A test permit sent to the [token](https://etherscan.io/address/0x627ea69929212916ec57b1b26d2e1a19f6129b53#code) reaches the signer comparison at the block: no pause or switch closes permit.
- The [proxy](https://etherscan.io/address/0x627ea69929212916ec57b1b26d2e1a19f6129b53#code) runs the Tranche implementation and has shares outstanding, so the token is in use here.

## Reviewer notes

### Mechanism

The address is a transparent proxy (EIP-1967) to Tranche 0x461d16d844599fc68d33ccde736a3807945d0b83. Tranche inherits ERC20PermitUpgradeable and overrides neither permit, approve nor _approve. permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline the signer chose, hashes the struct with the owner's nonce (incremented on each use), recovers with ECDSA.recover (ecrecover only) and requires signer == owner, then sets the allowance. A permit call with a future deadline sent through the proxy reaches that comparison and reverts as ERC2612InvalidSigner, so permit is live at the block; its only guards are the signed deadline and the nonce. approve (ERC20Upgradeable.sol lines 149-153) sets the caller's own allowance with no signature. The tranche's assets are accounted in the CDO 0x39c7e67b25fb14eaec8717b20664c2e35327e6cf, which totalAssets() reads (Tranche.sol line 53), and shares are minted to depositors (line 227).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the implementation, and permit has no such branch (lines 49-72).
- Ruled out: another signed function left out of this card: the implementation recovers a signature only in permit, through ECDSA.recover; deposit, mint, withdraw and redeem take no signature.
- Ruled out: a closed permit: a permit call with a future deadline reaches the signer comparison at the block, and its guards are the signed deadline and the owner's nonce, with no pause, cap or window.
- Ruled out: an unused address: the proxy has shares outstanding at the block (totalSupply read), so the token is in use here.
- Ruled out: a 7702 delegation: EIP-8151 still recovers a delegated account, so permit keeps working for it; only real code at the holder's address stops it.
- Ruled out: a fixed gas amount: ECDSA.recover makes a plain ecrecover call, so permit does not fail for a lack of gas; this row is not a gas finding.
- Ruled out: a locked holding: permit only sets an allowance on the holder's own shares, and the holder's own withdraw and redeem need no allowance (Tranche.sol lines 302-304), so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
