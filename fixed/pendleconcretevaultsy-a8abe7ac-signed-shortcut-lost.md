---
id: pendleconcretevaultsy-a8abe7ac-signed-shortcut-lost
format: 2
title: SY-ctWBTC holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3'
  name: PendleConcreteVaultSY
  code: verified
  code_url: https://etherscan.io/address/0xc21660b32493c1a36c1092ccf98067f27f53d64c#code
  proxy_of: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  copies: 4
  family: a1dc51c08af10c0c78c686e3b7e904c9
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell SY-ctWBTC holders whose accounts will take real code to set allowances with approve; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the ECDSA signer is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-open
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 45
  has: ) public virtual override {
  says: permit is declared with no pause or access modifier
  for:
  - evidence-3
- id: pause-gate
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: whenNotPaused
  says: the pause gate covers only token transfers, not approve or permit
  for:
  - evidence-3
- id: impl-locked
  source: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 28
  has: _disableInitializers();
  says: the implementation cannot be initialized on its own, so this proxy is the address in use
  for:
  - notes
- id: impl
  storage: '0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c21660b32493c1a36c1092ccf98067f27f53d64c'
  says: the proxy runs PendleConcreteVaultSY at 0xc21660b3
  for:
  - evidence-1
- id: sel-permit
  selector: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted compiled form
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc21660b32493c1a36c1092ccf98067f27f53d64c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3'
  fn: symbol()(string)
  is: SY-ctWBTC
  says: the token at this address is initialized as SY-ctWBTC
  for:
  - evidence-3
  - what
- id: supply
  call: '0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3'
  fn: totalSupply()(uint256)
  says: 33,658,515,670,631 base units of SY-ctWBTC are in supply at the block
  is: '33658515670631'
  for:
  - evidence-3
- id: paused
  call: '0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8abe7ac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SY-ctWBTC holders whose accounts take real
    code lose permit, keep approve. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PendleERC20PermitUpg.sol:51-52, no 1271 selectors) while approve sets msg.sender's allowance (PendleERC20Upg.sol:144-148); permit unguarded, not paused"
  claims: "19aa7cbe4b8344db33a9ad06e36301425603571b75f7bce7dcd1688809d75ff0"
related: []
---

## What happens

SY-ctWBTC lets a holder set an allowance by calling approve or by signing a permit. A permit counts only when ECDSA recovers the holder named in the call, with no ERC-1271 path. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc21660b32493c1a36c1092ccf98067f27f53d64c#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xc21660b32493c1a36c1092ccf98067f27f53d64c#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0xa8abe7ac0c4bb1ade8b22de6a33691fcedcbd8d3#readContract) is not paused, permit has no pause gate, and SY-ctWBTC tokens are in supply at the block.

## Reviewer notes

### Mechanism

The proxy at 0xa8abe7ac holds 0xc21660b3 in its EIP-1967 implementation slot and delegates to PendleConcreteVaultSY, whose SYBaseUpg inherits PendleERC20PermitUpg. permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the holder's next nonce, recovers the signer with ECDSA.recover (plain ecrecover with all remaining gas, ECDSA.sol line 139) and reverts unless it equals the holder named in the call, then sets that holder's allowance. approve (PendleERC20Upg.sol lines 144-148) sets the same allowance for msg.sender with no signature. permit has no modifier; the owner-only pause gates only _beforeTokenTransfer (SYBaseUpg.sol line 178), so the signed path is live at the block. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e, 0b135d3f nor 20c13b0b is in the implementation's code, and permit has no branch that asks the holder.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas, so no fixed gas amount fails.
- Ruled out: another signed function: permit is the only recovery in the implementation's sources; deposit, redeem, transfer and approve take none.
- Ruled out: a paused or dormant path: permit has no modifier, the pause gate covers only transfers, and paused() is false at the block.
- Ruled out: implementation code used alone: its constructor calls _disableInitializers, so 0xc21660b3 cannot be initialized by itself and this proxy is the address in use.
- Ruled out: the supply's backing and decimals were not read; the card states no amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
