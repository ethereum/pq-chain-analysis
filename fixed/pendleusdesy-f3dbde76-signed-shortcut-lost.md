---
id: pendleusdesy-f3dbde76-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  name: PendleUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 1442272
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 47
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token's yield token is USDe
  for:
  - what
- id: name
  call: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: name()(string)
  is: SY Ethena USDe
  says: the token's name at the block
  for:
  - notes
- id: supply
  call: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: totalSupply()(uint256)
  is: '1442855804113986673304440'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  is: '1442855804113986673304440'
  says: 'the USDe held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: copy-supply
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: totalSupply()(uint256)
  is: 0
  says: the other SY Ethena USDe copy has no shares outstanding
  for:
  - notes
- id: no-1271
  bytecode: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3dbde76, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the copy in use of the SY Ethena USDe family (row 0x40e6...5020 removed
    as unused). Pendle SY-USDe (verified, not upgradeable; owner 0x2ad6...f31e, a proxy contract that can only pause,
    set the cap or hand over ownership). permit (PendleERC20Permit 49-52) requires ECDSA.recover == owner with no
    ERC-1271 selector; approve does the same act; the pause blocks neither (not paused). INFORMATIONAL PQ-19 notice,
    impact liveness. Holds 1,442,855.8 USDe = share supply: holders'' funds. Consistent with the filed Pendle SY
    cards. Refuter agreed with no objection.'
related: []
---

## What happens

This Pendle token wraps USDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Ethena USDe (PendleUSDESY over PendleERC20SY): deposit (SYBase.sol lines 38-54) takes the depositor's USDe and mints shares one for one to the receiver, under a supply cap the owner sets. At the block it holds 1,442,855.8 USDe, equal to its share supply, so the money is the holders'. The owner (0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, a contract) can pause, which stops transfers, mints and burns through _beforeTokenTransfer but not approve or permit; paused() is false. Same code and verdict as the filed Pendle SY permit cards (SY-sUSDe 0xbf984804, SY-wstETH 0xcbc72d92, SY-weETH 0xac004788).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: the other copy 0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020 (also named SY Ethena USDe): its supply is 0 at the block and its row was removed as unused; this address is the copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
