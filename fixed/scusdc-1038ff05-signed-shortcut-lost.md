---
id: scusdc-1038ff05-signed-shortcut-lost
format: 2
title: Sandclock USDC vault share holders with real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its own account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  name: scUSDC
  project: sandclock
  code: verified
  code_url: https://etherscan.io/address/0x1038ff057b7092f17807358c6f68b42661d15cab#code
  copies: 2
  family: ca2216fc757bcad098b44abd63b4fa6b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve vault shares with a direct approve call instead of a permit signature once an account holds real
  code.
evidence_level: source
checks:
- id: permit-rec
  source: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-req
  source: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered signer must be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  file: lib/solmate/src/mixins/ERC4626.sol
  lines:
  - 46
  - 55
  has: _mint(receiver, shares);
  says: shares are minted to depositors for the USDC they pay in
  for:
  - whose
- id: team
  source: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  file: src/steth/scUSDC.sol
  line: 30
  has: '@title Sandclock USDC Vault'
  says: the verified source names Sandclock
  for:
  - project
  - what
- id: supply
  call: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: assets
  call: '0x1038ff057b7092f17807358c6f68b42661d15cab'
  fn: totalAssets()(uint256)
  args: []
  is: 0
  says: the vault holds no assets at the block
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
- who: r46-1038ff05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sandclock scUSDC: solmate permit is ECDSA-only, approve direct; supply 0. PQ-19, INFORMATIONAL
    from LOW; project sandclock. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit compares ecrecover with owner, no 1271; approve direct; totalSupply and totalAssets 0; line 30 names Sandclock"
  claims: "656d0a9c525cd7b060638a9744dac0e69808448b0679e6dee67d689265a2732b"
related: []
---

## What happens

Sandclock's USDC vault shares can be approved by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At the block no shares exist and the vault holds no assets.

## Evidence

- [permit](https://etherscan.io/address/0x1038ff057b7092f17807358c6f68b42661d15cab#code) requires the recovered ECDSA signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

scUSDC inherits solmate ERC20 through ERC4626 and sc4626. permit (ERC20.sol 116-160) recovers the EIP-712 Permit digest with ecrecover (line 130) and requires the result to be non-zero and equal to owner (line 154) before writing allowance[owner][spender]. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; an EIP-7702 delegated account still recovers. approve (lines 68-74) writes allowance[msg.sender][spender] with no signature, so the holder can grant the same allowance by a direct call. The allowance is spent by transferFrom (lines 95-97) and by ERC4626 withdraw and redeem for a non-owner caller (ERC4626.sol 81-83, 101-103). deposit (ERC4626.sol 46-58) mints shares to the receiver for USDC paid in. At the block totalSupply and totalAssets are 0. No pause flag exists in sc4626, scUSDC or ERC4626.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares the ecrecover result with owner only (ERC20.sol line 154).
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards the available gas.
- Ruled out: a proxy or implementation used elsewhere: the address has no DELEGATECALL and no upgrade selector; it is its own vault with its own name and asset (USDC).
- Ruled out: a lost act: the same allowance is granted by approve from the holder's own account (ERC20.sol 68-74).
- Ruled out: copies: the row names one more address running this code, not listed in the dossier; it is not checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
