---
id: syrupbar-c945b6ef-signed-shortcut-lost
format: 2
title: Stakers issued SYRUP lose signed delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for a holder whose account takes real code; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  name: SyrupBar
  code: verified
  code_url: https://etherscan.io/address/0xc945b6ef209d097ea823e3377b24bd9291367409#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a712867409f569038c919c6e32550c8f3a73939'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell stakers issued SYRUP to delegate by calling delegate from their account before it takes real code;
  signed delegations stop for them.
evidence_level: source
checks:
- id: recover
  source: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  file: contracts/SyrupBar.sol
  line: 109
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the delegator with ecrecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  file: contracts/SyrupBar.sol
  lines:
  - 110
  - 113
  has: return _delegate(signatory, delegatee);
  says: a non-zero recovered signer with the next nonce and an unexpired signature then delegates its own votes.
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  file: contracts/SyrupBar.sol
  lines:
  - 87
  - 89
  has: return _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate without a signature.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: totalSupply()(uint256)
  is: '0'
  says: no SYRUP is in circulation at the block.
  for:
  - evidence-2
  - what
- id: farm-mint
  source: '0x4a712867409f569038c919c6e32550c8f3a73939'
  file: contracts/MasterChef.sol
  line: 271
  has: syrup.mint(msg.sender, _amount);
  says: the farm mints SYRUP to the staker who enters staking.
  for:
  - action
  - evidence-2
  - what
- id: farm-syrup
  call: '0x4a712867409f569038c919c6e32550c8f3a73939'
  fn: syrup()(address)
  is: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  says: the farm's SYRUP token is this address.
  for:
  - evidence-2
  - what
- id: owner
  call: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: owner()(address)
  is: '0x4a712867409f569038c919c6e32550c8f3a73939'
  says: the farm is this token's owner.
  for:
  - evidence-2
  - what
- id: staking-live
  call: '0x4a712867409f569038c919c6e32550c8f3a73939'
  fn: enterStaking(uint256)()
  args:
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: the farm's staking entry point runs at the block, so the mint path is open.
  for:
  - notes
- id: no-1271
  selector: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector.
  for:
  - what
- id: no-permit
  selector: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no ERC-2612 permit selector.
  for:
  - notes
- id: hydx
  call: '0xa0be76135289aeb5781923ee0d47ca5527821f59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc945b6ef209d097ea823e3377b24bd9291367409'
  is: '4119629818615375000000000'
  says: the address holds about 4.1 million HYDX.
  for:
  - notes
- id: sig-selector
  selector: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries the delegateBySig selector.
  for:
  - evidence-1
  - what
- id: cake
  call: '0xc945b6ef209d097ea823e3377b24bd9291367409'
  fn: cake()(address)
  is: '0xA0bE76135289aEB5781923eE0d47Ca5527821F59'
  says: the token this staking contract pays out is 0xA0bE7613
  for:
  - evidence-3
- id: holding
  call: '0xa0be76135289aeb5781923ee0d47ca5527821f59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc945b6ef209d097ea823e3377b24bd9291367409'
  is: 4119629818615375000000000
  says: this contract holds 4,119,629.8 of that token at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c945b6ef, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1: ''SyrupBar is a staking token'' reads as if SYRUP were what users stake; the farm mints
    SYRUP 1:1 for the HYDX entered in enterStaking, and the card could say so.; evidence-2: the card never says
    the address holds 4.1M HYDX as its reserve; value.usd is right at $0 because HYDX is unpriced, but a reader
    could take $0 for nothing being there. (the card was edited after this answer)'
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: This is the SyrupBar copy in use (the family''s other copy, 0x574bdab6, is removed as not in use).
    SyrupBar is a staking token the farm mints to stakers; holders can delegate votes. delegateBySig rebuilds the
    EIP-712 digest from the stored name, chain id and address(this), recovers the signatory with ecrecover and sets
    that address''s own delegation, while delegate does the same for msg.sender with no signature; the code holds
    no ERC-1271 selector. The farm at 0x4a712867 owns this token, its syrup() is this address and its enterStaking
    calls syrup.mint, which runs at the block; totalSupply is 0, so no holder exists yet. The address holds 4,119,629.8
    HYDX, an unpriced token, so its $0 value is not nothing. A holder whose account takes real code loses only the
    signed path, and an EIP-7702 delegation keeps working: PQ-19 migration notice, INFORMATIONAL. Corrected after
    its refuter so the payout asset is stated with a check.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds after the correction. delegateBySig rebuilds the EIP-712 digest and recovers the signatory with ecrecover, setting that address's own delegate, while delegate sets msg.sender's with no signature; the code holds no ERC-1271 selector. The farm at 0x4a712867 owns this token, has syrup() = this address, and its enterStaking calls syrup.mint, which runs at the block, so SYRUP can be issued; totalSupply is 0, so no holder exists yet. The card now states what the address holds: 4,119,629.8 HYDX of an unpriced token, backed by cake() and balanceOf checks, so its $0 value is not read as nothing. A holder whose account takes real code loses only the signed path: PQ-19 migration notice, INFORMATIONAL."
  claims: "2434345f375cd3bb28eef7df2c30ee7bd951fc395d66c76a395d161a066e08bb"
related: []
---

## What happens

SyrupBar is a staking token the farm mints to stakers; holders can delegate votes. A holder delegates by ECDSA signature or by calling delegate. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. No SYRUP is in circulation at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc945b6ef209d097ea823e3377b24bd9291367409#code) recovers the signer with ecrecover and sets its delegate; delegate sets the caller's without a signature.
- The [farm](https://etherscan.io/address/0x4a712867409f569038c919c6e32550c8f3a73939#code) owns this token and mints SYRUP to a staker who enters staking; no SYRUP is in circulation at the block.
- The address holds 4,119,629.8 HYDX, an unpriced token, so its $0 value is not nothing ([the token](https://etherscan.io/address/0xA0bE76135289aEB5781923eE0d47Ca5527821F59)).

## Reviewer notes

### Mechanism

delegateBySig (SyrupBar.sol, lines 100-114) builds an EIP-712 digest, recovers the signatory with ecrecover (line 109), rejects the zero address, checks and bumps the signatory's nonce and the expiry, then calls _delegate(signatory, delegatee). delegate (lines 87-89) calls _delegate(msg.sender, delegatee): the same act without a signature. Under EIP-8151 ecrecover returns nothing for a signer with real code, so delegateBySig reverts on the zero-address check for that holder while delegate stays open; an EIP-7702 delegation still recovers. The code has no ERC-1271 and no permit. The token is not a proxy and has no upgrade path. Its owner is the farm 0x4a712867409f569038c919c6e32550c8f3a73939, whose syrup() returns this address and whose enterStaking mints SYRUP to the staker (MasterChef.sol line 271); that entry point runs at the block. totalSupply is 0, so no votes are at stake yet. The address holds about 4.1 million HYDX that the farm mints here as rewards (MasterChef.sol line 208) and the owner pays out to stakers through safeCakeTransfer (lines 28-35); no signature reaches it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime code has no isValidSignature selector and the verified source has none.
- Ruled out: a permit: the runtime code has no ERC-2612 permit selector, and the verified source's BEP20 holds no signature function.
- Ruled out: a gas amount fixed on the recovery: ecrecover is called from Solidity with all remaining gas (line 109), and the dossier lists no replay and no fixed amount.
- Ruled out: money moved by the signature: delegateBySig only writes the delegate record and vote checkpoints, and the HYDX held moves only through the owner's safeCakeTransfer (lines 28-35).
- Ruled out: the path closed for good: delegateBySig has no pause, flag or owner guard, and the farm's staking entry point runs at the block, so SYRUP can still be issued to a staker.
- Ruled out: another party holding the signature: delegateBySig checks and uses the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: copies: the dossier counts no other address running this runtime code; 0x574bdab60cd6540ccfbc3e5e3b1a4be579dd9cde runs the same code without its metadata under another owner, and 0x07b8edf68941e39e78325b7830f9b53d9c8e018a is a differently named SyrupBar (ToonSwapBar Token); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
