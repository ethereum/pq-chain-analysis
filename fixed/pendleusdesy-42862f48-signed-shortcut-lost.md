---
id: pendleusdesy-42862f48-signed-shortcut-lost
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
  address: '0x42862f48eade25661558afe0a630b132038553d0'
  name: PendleUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x42862f48eade25661558afe0a630b132038553d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 379621
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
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
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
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
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0x42862f48eade25661558afe0a630b132038553d0'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token's yield token is USDe
  for:
  - what
- id: name
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: name()(string)
  is: SY Ethena USDe
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: symbol()(string)
  is: SY-USDe
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: totalSupply()(uint256)
  is: '379774365945682608466175'
  says: 379,774.37 shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42862f48eade25661558afe0a630b132038553d0'
  is: '379774365945682608466175'
  says: 'the USDe held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x42862f48eade25661558afe0a630b132038553d0'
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
  call: '0xca4fe88658073cadafd40045ba1c170a684d6e78'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the family copy 0xca4f...6e78 has 1 share outstanding
  for:
  - notes
- id: no-1271
  bytecode: '0x42862f48eade25661558afe0a630b132038553d0'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x42862f48eade25661558afe0a630b132038553d0'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
- id: approve-sel
  selector: '0x42862f48eade25661558afe0a630b132038553d0'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42862f48, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Not a part of the card, wording only: the author''s check copy-supply calls 0xca4f...6e78 ''the
    other SY-USDe copy'', but at least four other SY Ethena USDe tokens exist at the block (0xf3db...3ffe 1,442,855.80
    shares, 0xd29a...bf89 2,323.44, 0xca4f...6e78 1, 0x40e6...5020 0); if any note repeats ''the other copy'', it
    should say ''the family copy 0xca4f...6e78'' instead. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Pendle SY-USDe (''SY Ethena USDe''; owner 0x2ad6...f31e; not paused; cap
    400M). permit requires OZ ECDSA.recover == owner, no ERC-1271; approve does the same act; the pause gates neither.
    INFORMATIONAL PQ-19 notice, impact liveness. Holds 379,774.37 USDe = share supply: users'' funds. Consistent
    with the filed SY-USDe cards. Refuter agreed; its one wording point (a check called 0xca4f ''the other copy'',
    though at least four SY-USDe tokens exist) was fixed by the reader and resubmitted ACCEPTED.'
related: []
---

## What happens

This Pendle token wraps USDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x42862f48eade25661558afe0a630b132038553d0#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Ethena USDe (symbol SY-USDe; PendleUSDESY over PendleERC20SY): deposit (SYBase.sol lines 38-54) takes the depositor's USDe and mints shares one for one to the receiver, up to a supply cap the owner sets. At the block it has 379,774.37 shares outstanding, backed by as many USDe held: the holders' funds. Its owner is 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: a conflict with the filed Pendle SY-USDe cards: none. The copy 0xca4fe88658073cadafd40045ba1c170a684d6e78 (another code hash of this family, 1 SY outstanding) has its own dormant INFORMATIONAL card, and 0xf3dbde762e5b67fad09d88da3dfd38a83f753ffe has the same notice; permit, approve and the pause sit at the same lines here. The older format-1 card for 0xd29a7d69cf5f06ccd777e53d6e437032804abf89 rates this path LOW; the rules make a notice whose holder must migrate INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
