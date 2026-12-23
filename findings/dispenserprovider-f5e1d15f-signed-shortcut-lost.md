---
id: dispenserprovider-f5e1d15f-signed-shortcut-lost
format: 2
title: Receivers lose Poolz token claims if the pool owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A receiver cannot make the pool owner vouch, so its signed claim fails; the owner can still split
  the pool to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  name: DispenserProvider
  project: poolz
  code: verified
  code_url: https://etherscan.io/address/0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7#code
  copies: 1
  upgradeable: config-only
  admin: '0xf7f1f00b13f4c3d818f052498902067ab91a3a66'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell pool owners to have receivers claim, or to split or withdraw the pool, before the owner's account takes
  real code.
evidence_level: source
checks:
- id: match
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: contracts/DispenserInternal.sol
  lines:
  - 124
  - 132
  has: return signer == lockDealNFT.getData(poolId).owner;
  says: the signature is recovered with ECDSA and must match the pool's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate-sig
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: contracts/DispenserModifiers.sol
  lines:
  - 22
  - 42
  has: revert InvalidSignature(message.poolId, message.receiver);
  says: a claim whose signature does not match the pool's owner reverts
  for:
  - what
- id: empty
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: an empty recovery is an error, so the claim reverts; no other way of asking the signer follows
  for:
  - justification
  - what
- id: senders
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: contracts/DispenserModifiers.sol
  lines:
  - 48
  - 58
  has: _isReceiver(receiver) ||
  says: the receiver, the pool's owner, an operator the receiver approved, or an approved contract can send the
    claim
  for:
  - action
  - what
- id: pays
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: contracts/DispenserProvider.sol
  lines:
  - 27
  - 45
  has: uint256 amountTaken = _handleSimpleNFTs(message);
  says: after the signature check, dispenseLock hands the signed amount to the receiver
  for:
  - what
- id: no-1271
  bytecode: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so an owner with real code is not asked another way
  for:
  - what
- id: return
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 85
  - 94
  has: 'data.length > 0 ? _split(poolId, from, data) : _withdraw(from, poolId)'
  says: sending the pool's NFT to the LockDealNFT contract withdraws the pool, or splits it when data is given;
    no signature is read
  for:
  - evidence-2
  - what
- id: auth
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 100
  - 103
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: a plain transfer of the pool's NFT asks only that the caller is its owner or approved
  for:
  - notes
- id: transfer
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFTInternal.sol
  lines:
  - 23
  - 30
  has: require(approvedPoolUserTransfers[from]
  says: a pool can pass to another account once its owner has allowed transfers and trading has started
  for:
  - notes
- id: allow
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 79
  - 82
  has: approvedPoolUserTransfers[msg.sender] = status;
  says: an owner allows transfers of its own pools by a direct call
  for:
  - notes
- id: split
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFTInternal.sol
  lines:
  - 112
  - 133
  has: locals.newPoolId = _mint(newOwner, locals.provider);
  says: a split gives a share of the pool, as a new pool, to the receiver the owner names
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFTInternal.sol
  lines:
  - 65
  - 74
  has: vaultManager.withdrawByVaultId(poolIdToVaultId[poolId], from, withdrawnAmount);
  says: a withdrawal pays the pool's tokens to the owner that sent the NFT
  for:
  - evidence-2
  - whose
- id: nft
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  fn: lockDealNFT()(address)
  args: []
  is: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  says: this contract reads pool owners from the LockDealNFT contract
  for:
  - evidence-1
- id: approved
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: approvedContracts(address)(bool)
  args:
  - '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  is: true
  says: LockDealNFT still accepts this contract at the block
  for:
  - what
- id: provider
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: poolIdToProvider(uint256)(address)
  args:
  - 1120
  is: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  says: pool 1120 belongs to this contract
  for:
  - what
- id: owner
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: ownerOf(uint256)(address)
  args:
  - 1120
  is: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  says: the owner of pool 1120 at the block
  for:
  - notes
- id: owner-code
  code: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  is: empty
  says: the owner of pool 1120 has no code, so it can sign today
  for:
  - notes
- id: left
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  fn: getWithdrawableAmount(uint256)(uint256)
  args:
  - 1120
  is: 4881260257961101000000
  says: pool 1120 still has about 4,881 tokens to give out
  for:
  - what
- id: open
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0xaddfd400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f5e1d15fdcbb8efc617632dcbacbc74b96a3cca70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xf645eedf'
  says: a claim on pool 1120 sent by its receiver passes every earlier guard and stops only at the junk signature
    (ECDSAInvalidSignature)
  for:
  - what
- id: owner-sends
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0xaddfd400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f5e1d15fdcbb8efc617632dcbacbc74b96a3cca70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  reverts_with: '0xf645eedf'
  says: the pool's owner passes the caller check too, and stops only at the junk signature
  for:
  - notes
- id: split-runs
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  data: '0xb88d4fde0000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb0000000000000000000000005e0bb1ff9003ac3586f039d482d2974a6d7ed7810000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  is: 0x
  says: the owner's direct split of pool 1120 to another receiver succeeds at the block with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-runs
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  data: '0x42842e0e0000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb0000000000000000000000005e0bb1ff9003ac3586f039d482d2974a6d7ed7810000000000000000000000000000000000000000000000000000000000000460'
  from: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  is: 0x
  says: the owner's direct withdrawal of pool 1120 succeeds at the block with no signature
  for:
  - action
  - evidence-2
  - whose
- id: claim
  tx: '0x59f61efd18aada639774426d9426a82cfe6fd994b8f5d07c2d2b9ce9956fc5e2'
  to: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  ok: true
  says: a claim sent to this contract that succeeded
  for:
  - evidence-3
  - what
- id: claim-log
  logs: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  topic: '0xf7a761394901c82f8bf72714602e89a8f2e84aa9a906eb93b4979879e392be2d'
  from: 24069927
  to: 24069927
  count: 1
  says: the claim's TokensDispensed event, for pool 1120 (22 December 2025)
  for:
  - evidence-3
- id: taken
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  fn: isTaken(uint256,address)(bool)
  args:
  - 1120
  - '0x994d202ce5643151b4829434fb75635ba2586019'
  is: true
  says: the receiver that sent that claim is recorded as paid from pool 1120
  for:
  - evidence-3
- id: fw-admin
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: '@ironblocks/firewall-consumer/contracts/FirewallConsumerBase.sol'
  lines:
  - 238
  - 241
  has: function setFirewall(address _firewall) external onlyFirewallAdmin
  says: the firewall admin can set a firewall contract that is called around each function
  for:
  - admin
  - upgradeable
- id: fw-admin-is
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  fn: firewallAdmin()(address)
  args: []
  is: '0xf7f1f00b13f4c3d818f052498902067ab91a3a66'
  says: the firewall admin at the block
  for:
  - admin
- id: self-delegate
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: '@ironblocks/firewall-consumer/contracts/FirewallConsumerBase.sol'
  lines:
  - 191
  - 206
  has: Address.functionDelegateCall(address(this), data);
  says: the one delegate call in the code runs this contract's own code, so nobody can replace the code
  for:
  - upgradeable
- id: fw-unset
  storage: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  slot: '0x5dd2e3b890564a8f99f7f203f226a27a8aa59aee19a4ece5cf5eaa77ab91f661'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no firewall is set at the block
  for:
  - notes
- id: team
  source: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  file: contracts/DispenserState.sol
  lines:
  - 4
  - 5
  has: '@poolzfinance/lockdeal-nft'
  says: the contract is built on Poolz Finance's own lockdeal-nft package
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - justification
  - what
- id: receiver-no-direct
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  data: '0xb88d4fde0000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb0000000000000000000000005e0bb1ff9003ac3586f039d482d2974a6d7ed7810000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x994d202ce5643151b4829434fb75635ba2586019'
  reverts: true
  says: 'a receiver cannot do the direct split itself: the same call from a receiver is refused'
  for:
  - justification
  - what
- id: no-rotation-now
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: transferFrom(address,address,uint256)
  args:
  - '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  - '0x000000000000000000000000000000000000beef'
  - 1120
  from: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  reverts_with: Pool transfer not approved by user
  says: moving pool 1120 to another account is refused at the block until its owner allows transfers
  for:
  - notes
- id: owner-never-sent
  nonce: '0x7352116fc2c7e7ff172d9e7da2f31250e537accb'
  is: 0
  says: 'the owner of pool 1120 had sent no transaction at the block: it had signed, and others sent'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5e1d15f, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: `unfixed: third-party` is missing; a receiver submits the owner''s signed claim, gets
    nothing when it is refused, and can neither vouch, warm the signer into recovering, nor make the owner''s direct
    split (rules 2 and 10); What happens should say so with these checks; title: the receivers lose the signed claims,
    not the pool owners, who keep the tokens and their direct calls; say for example ''Token receivers lose signed
    claims if a Poolz pool owner''s account takes real code'' (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Poolz DispenserProvider: a pool''s owner signs what receivers send; a receiver cannot vouch for it
    and has no direct call: third-party, as the refuter asked.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Poolz DispenserProvider: a pool's owner signs what receivers send; a receiver cannot vouch for it and has no direct call: third-party, as the refuter a"
  claims: "24ad6d4c985dd5fee499d4a00c567d367432dca6155e691fe8532a50ab893f84"
related: []
---

## What happens

A pool's owner signs claims that receivers send here to get tokens. If the owner's account takes real code, they revert; a receiver can neither take the tokens directly nor make the owner vouch. The owner can still split the pool to a receiver, without lock terms. One pool still holds tokens.

## Evidence

- [_checkData](https://etherscan.io/address/0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7#code) recovers the claim's signer and requires the pool's current owner.
- [LockDealNFT](https://etherscan.io/address/0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781#code) splits or withdraws a pool when its owner sends the pool's NFT back, with no signature.
- [A receiver's claim](https://etherscan.io/tx/0x59f61efd18aada639774426d9426a82cfe6fd994b8f5d07c2d2b9ce9956fc5e2) with the pool owner's signature succeeded in December 2025.

## Reviewer notes

### Mechanism

dispenseLock (DispenserProvider.sol, lines 27-45) checks the pool's provider, the caller, the deadline and that the receiver has not claimed, then recovers the signer with ECDSA and compares it with the owner of the pool's NFT (DispenserInternal.sol, lines 124-132). An owner with real code recovers to zero, which reverts. The receiver, the owner, an operator the receiver approved or an approved contract can send the call (DispenserModifiers.sol, lines 48-58). The owner may send a claim too and vouch in that transaction, but claims are for receivers to send: the owner of pool 1120 had never sent a transaction at the block. A receiver cannot make the owner vouch, so it is the one that loses. Until a claim the tokens stay the owner's, which can withdraw them at any time. The owner's direct calls go through LockDealNFT: sending the NFT back withdraws, or splits a share to a named receiver. A split gives a pool the receiver can withdraw at once, so it does not carry the lock terms a signed claim can set. The owner can also allow transfers and pass the pool to another account, whose signature then counts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the ERC-1271 selector is absent and an empty recovery reverts.
- Ruled out: a signature another party relies on that its signer cannot take back: the owner can withdraw the pool today by a direct call, which succeeds at the block.
- Ruled out: a trusted key that is replaced by a direct call: only the pool's own owner can pass the pool on, and for pool 1120 that is refused at the block until it allows transfers.
- Ruled out: a closed path: a claim on pool 1120 passes every guard up to the signature at the block, and no firewall is set.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a second signature here: createNewPool passes its signature on to the vault manager, a separate contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
