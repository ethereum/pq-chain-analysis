---
id: pendleusualusd0ppsy-52453825-signed-shortcut-lost
format: 2
title: SY USD0++ permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  name: PendleUsualUSD0PPSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x52453825c287ddef62d647ce51c0979d27c461f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-entry
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 42
  has: bytes32 s ) public virtual override {
  says: 'permit is public and carries no modifier: no pause, phase or role gate'
  for:
  - what
- id: permit-deadline
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 43
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time limit is the deadline the signer chose
  for:
  - notes
- id: permit-nonce
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: each permit consumes the owner's nonce, a counter that only goes up
  for:
  - notes
- id: permit-recover
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the recovery is the ecrecover precompile; a zero result is an invalid signature
  for:
  - action
  - justification
  - what
- id: oz-version
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: // OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/ECDSA.sol)
  says: 'the ECDSA library is OpenZeppelin 4.9: plain recovery, no ERC-1271'
  for:
  - notes
- id: approve-direct
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-gate
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates token movements (transfer, mint, burn), not permit or approve
  for:
  - what
- id: pause-owner
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 162
  - 168
  has: function pause() external onlyOwner { _pause(); } function unpause() external onlyOwner { _unpause(); }
  says: only the owner pauses and unpauses
  for:
  - notes
- id: ctor-init
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 23
  - 25
  has: initializer { yieldToken = _yieldToken; __BoringOwnable_init();
  says: the constructor runs the initializer and the owner set-up at the deployed address itself
  for:
  - notes
- id: owner-set
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/libraries/BoringOwnableUpgradeable.sol
  lines:
  - 14
  - 15
  has: function __BoringOwnable_init() internal onlyInitializing { owner = msg.sender;
  says: the owner set-up stores the deployer as owner
  for:
  - notes
- id: wraps
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Usual/PendleUsualUSD0PPSY.sol
  lines:
  - 7
  - 10
  has: constructor() SYBase("SY USD0++", "SY-USD0++", USD0PP) {
  says: the token is SY USD0++ and its yield token is the constant USD0PP, 0x35D8...9bC0
  for:
  - what
- id: one-for-one
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Usual/PendleUsualUSD0PPSY.sol
  lines:
  - 14
  - 22
  has: return amountDeposited;
  says: a deposit mints as many shares as tokens deposited
  for:
  - what
- id: deposit-mint
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the depositor's tokens and mints shares to the receiver
  for:
  - notes
- id: redeem-out
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Usual/PendleUsualUSD0PPSY.sol
  lines:
  - 24
  - 30
  has: _transferOut(yieldToken, receiver, amountSharesToRedeem);
  says: redeem pays the burnt shares' USD0++ to the receiver, one for one
  for:
  - evidence-2
  - what
  - whose
- id: owner
  call: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner at the block, set at this address; it alone can pause and unpause
  for:
  - project
- id: initialized
  storage: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  slot: '0x9'
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: 'slot 9: pendingOwner is zero and the initializer flag packed behind it is 1, with no initialization in
    progress'
  for:
  - notes
- id: supply
  call: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  fn: totalSupply()(uint256)
  is: '125664317870510035749107'
  says: 125,664,317,870,510,035,749,107 share units are outstanding at the block
  for:
  - evidence-2
  - what
  - whose
- id: backing
  call: '0x35d8949372d46b7a3d5a56006ae77b215fc69bc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52453825c287ddef62d647ce51c0979d27c461f7'
  is: '125664317870510035749107'
  says: the token holds as many USD0++ units as it has shares outstanding
  for:
  - evidence-2
  - whose
- id: not-paused
  call: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  fn: paused()(bool)
  is: 'false'
  says: 'the token is not paused: transfers, deposits and redemptions are open'
  for:
  - what
- id: name
  call: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  fn: name()(string)
  is: SY USD0++
  says: the token's name at the block, stored by the constructor at this address
  for:
  - notes
- id: no-1271
  bytecode: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  has: 0b135d3f
  absent: true
  says: nor the form newer compilers give that selector (0x0b135d3f, shifted left one bit)
  for:
  - notes
- id: permit-sel
  selector: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit (0xd505accf) is in the deployed code
  for:
  - notes
- id: team
  source: '0x52453825c287ddef62d647ce51c0979d27c461f7'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: team-owner
  ref: https://github.com/pendle-finance/pendle-core-v2-public/blob/82e69f0b2279c85f250a87cb0fe16a2b432ebb72/deployments/1-core.json#L21
  says: Pendle's own deployment list names this token's owner, 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e, as its
    governanceProxy
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52453825, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleUsualUSD0PPSY at its own address (SY USD0++): a Pendle standardized-yield token set up
    by its constructor, not logic a proxy runs. permit recovers the holder''s signature with OpenZeppelin 4.9 ECDSA
    and requires the owner named in the call, with no ERC-1271 path; approve is the direct twin. PQ-19, INFORMATIONAL
    (was LOW): a holder whose account takes real code loses only permit. Live at the block: not paused, shares outstanding,
    backed one to one by the USD0++ it holds (not a priced token, so the header shows 0 USD). Team pendle from the
    source line and from Pendle''s own deployment list, which names this token''s owner as its governanceProxy;
    the refuter judged both and agreed. The reader set the team checks before the author''s reads; no other correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PendleERC20Permit.sol 49-50) beside approve for msg.sender (PendleERC20.sol 129-131); the pause is only in _beforeTokenTransfer, paused() false, supply backed."
  claims: "16a54deaf5fe6147ac7baab3f06b77b0c1c17f01db857d8181efe9e610e72bf6"
related: []
---

## What happens

This token wraps USD0++ one for one; a holder approves a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Permit is live: shares are outstanding, and the token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x52453825c287ddef62d647ce51c0979d27c461f7#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.
- The token holds the [USD0++](https://etherscan.io/token/0x35d8949372d46b7a3d5a56006ae77b215fc69bc0?a=0x52453825c287ddef62d647ce51c0979d27c461f7) that back its outstanding shares; redeem pays them out.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) has no modifier. It requires block.timestamp <= deadline, consumes the owner's nonce, recovers the signer with OpenZeppelin 4.9 ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts), requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the caller's own allowance with no signature. The pause (SYBase.sol lines 162-170, owner only) sits in _beforeTokenTransfer, which transfers, mints and burns call and which permit and approve do not; paused() is false at the block. The address is used on its own, not as logic behind a proxy: its constructor (SYBase.sol lines 19-26) runs the initializer and sets the owner here, the initializer flag, packed in storage slot 9 behind pendingOwner, is 1, owner() is 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, name() is SY USD0++, 125,664,317,870,510,035,749,107 share units are outstanding and the token holds as many USD0++ units. deposit mints shares one for one for USD0++ or USD0; redeem burns shares and pays USD0++.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: permit calls only ECDSA.recover of OpenZeppelin 4.9 (no SignatureChecker in the source), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover (ECDSA.sol line 139) forwards all gas.
- Ruled out: a guard that closes permit: permit has no modifier, its deadline is the signer's own argument and its nonce only counts up; the pause sits in _beforeTokenTransfer, which permit and approve do not call, and paused() is false at the block.
- Ruled out: a stored or fixed signer, or a signature that is the holder's one way to act: the recovered address is compared with the owner argument, and approve does the same act for the same holder by a direct call.
- Ruled out: a signature another party relies on and the contract checks later: the permit is checked in the call that uses it.
- Ruled out: logic that a proxy runs, never used alone: the tool reads no proxy here, the constructor's initializer ran at this address (the flag in slot 9 is 1), owner() and name() are set, shares are outstanding and it holds as many USD0++ units; the study's tables list no proxy that points here and no copy of this code.
- Ruled out: a replay: the study replayed no transaction of this code, so the card rests on the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
