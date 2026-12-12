---
id: lifechangingpill-55ca5baa-signed-shortcut-lost
format: 2
title: PILL permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works, and no PILL exists
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  name: LifeChangingPill
  code: verified
  code_url: https://etherscan.io/address/0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Once minting starts, tell holders to approve spenders directly, not by permit, after their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: name()(string)
  is: life changing pill
  says: the token's name is life changing pill
  for:
  - what
- id: symbol
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: symbol()(string)
  is: PILL
  says: the token's symbol is PILL
  for:
  - what
- id: permit-recover
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder named in the call, then sets the allowance
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is turned into InvalidSignature, which recover raises as ECDSAInvalidSignature()
  for:
  - action
  - justification
  - what
- id: zero-call
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - what
- id: permit-ok
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b3ae5cf0582499d9c88ee122e502ccb7f014d880cc7d082652e517b27c7c118097cddd72ef95db59f43984cd26c0b8e583c6f5861184cec69131a7fd2a834dfc7'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: permit-wrong
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b3ae5cf0582499d9c88ee122e502ccb7f014d880cc7d082652e517b27c7c118097cddd72ef95db59f43984cd26c0b8e583c6f5861184cec69131a7fd2a834dfc7'
  reverts_with: '0x4b800e460000000000000000000000005db58eb9a14e6e2a3e726c1804401af7cd2e3940000000000000000000000000000000000000000000000000000000000000beef'
  says: the same signature with another holder named is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no1271
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b3ae5cf0582499d9c88ee122e502ccb7f014d880cc7d082652e517b27c7c118097cddd72ef95db59f43984cd26c0b8e583c6f5861184cec69131a7fd2a834dfc7'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000005db58eb9a14e6e2a3e726c1804401af7cd2e3940000000000000000000000000000000000000000000000000000000000000beef'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - what
- id: no1271-sel
  bytecode: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve-src
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: a holder can approve a spender by a direct call at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: totalSupply()(uint256)
  is: '0'
  says: no PILL exists at the block
  for:
  - justification
  - what
- id: bridge
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: bridge()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no bridge is set
  for:
  - what
- id: paused
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: bridgePaused()(bool)
  is: true
  says: bridge minting is paused
  for:
  - what
- id: mint-guard
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: contracts/LifeChangingPill.sol
  lines:
  - 85
  - 92
  has: require(msg.sender == bridge, "Only bridge can mint");
  says: crossChainMint mints only when the bridge calls it and minting is not paused
  for:
  - what
- id: setbridge-src
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: contracts/LifeChangingPill.sol
  lines:
  - 62
  - 66
  has: function setBridge(address _bridge) external onlyOwner {
  says: only the owner sets the bridge
  for:
  - action
  - what
- id: unpause-src
  source: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  file: contracts/LifeChangingPill.sol
  lines:
  - 73
  - 76
  has: function setBridgePaused(bool _paused) external onlyOwner {
  says: only the owner pauses or unpauses minting
  for:
  - what
- id: owner
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  fn: owner()(address)
  is: '0x34Bcf206E338cc82b7F50A1d6Ac618783a920035'
  says: the owner is 0x34bcf206e338cc82b7f50a1d6ac618783a920035
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: setbridge-owner
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0x8dd14802000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  is: 0x
  says: the owner can set a bridge at the block
  for:
  - evidence-2
- id: unpause-owner
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0x74ac0ec10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  is: 0x
  says: the owner can unpause minting at the block
  for:
  - evidence-2
- id: setbridge-other
  call: '0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840'
  data: '0x8dd14802000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: owner-n0
  nonce: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  at: 22892589
  is: 1
  says: the owner had sent 1 transaction by block 22,892,589
  for:
  - evidence-2
- id: owner-n1
  nonce: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  at: 22892590
  is: 2
  says: its second transaction is in block 22,892,590
  for:
  - evidence-2
- id: owner-n2
  nonce: '0x34bcf206e338cc82b7f50a1d6ac618783a920035'
  is: 2
  says: it has sent 2 transactions at the block, so none since block 22,892,590
  for:
  - evidence-2
- id: owner-tx2
  tx: '0xdd8d54cc777bf80fa8140c8de9bf30f83b035f7fdb5acc8e2a6f7f5ed482df8d'
  to: '0x9789fcb55fc8e947dea2d476b5d1eb036c814b78'
  ok: true
  says: the owner's second transaction, at block 22,892,590, sends ETH to 0x9789fcb55fc8e947dea2d476b5d1eb036c814b78
  for:
  - notes
- id: owner-create1
  code: '0x86e9c886c4555b31eb0339722d7572309a522649'
  is: empty
  says: the address the owner's second nonce would create holds no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-55ca5baa, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LifeChangingPill (PILL): permit is ECDSA only, and a zero recovery reverts ECDSAInvalidSignature();
    approve stays open; no ERC-1271. Dormant: supply 0, no bridge, minting paused; the owner (EOA, nonce 2: deployment
    and one ETH send at block 22,892,590) can still set a bridge and unpause. LOW -> INFORMATIONAL PQ-19, liveness.
    The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only permit, surviving direct approve, an open permit path and zero supply with owner-restartable minting; no duplicate is listed."
  claims: "5d9b9539d562ece3884e4ca288d73f6f2602374ae968ef8d0a103cdb9c1d1ea5"
related: []
---

## What happens

The PILL token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No PILL exists: the owner has not yet set a bridge or unpaused minting.

## Evidence

- [permit](https://etherscan.io/address/0x55ca5baa5fd51b42cfe794a0e3aaf71c1a697840#code) accepts an ECDSA signature only from the holder named in the call; approve needs none.
- [The owner](https://etherscan.io/address/0x34bcf206e338cc82b7f50a1d6ac618783a920035) can set the bridge and unpause minting, and has sent no transaction since block 22,892,590.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest, recovers it with ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals the holder named in the call; then it sets the allowance. ECDSA.tryRecover (lines 148-151) turns a zero recovery into InvalidSignature, so under EIP-8151 a holder whose account has real code makes permit revert with ECDSAInvalidSignature() before the comparison; an EIP-7702 delegation still recovers. There is no ERC-1271 branch: the runtime code holds no isValidSignature selector, and a holder whose code answers the magic value is still refused. approve (ERC20, lines 126-130) sets the same allowance for the caller with no signature. A permit signed by a fresh key is accepted at the block, so the signed path is open, but totalSupply is 0: crossChainMint (lines 85-92) mints only for the bridge address and only while bridgePaused is false, and at the block bridge is the zero address and bridgePaused is true. setBridge and setBridgePaused are onlyOwner; the owner is an account without code that can call both at the block and has sent no transaction since block 22,892,590 (its nonce is 1 at block 22,892,589 and 2 from block 22,892,590 to the pinned block). The token is dormant: no holder exists, and the owner can start minting at this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 44-67), the runtime code holds no isValidSignature selector, and a holder whose code returns the magic value is refused.
- Ruled out: a closed signed path: permit accepts a freshly signed approval at the block, and the live owner can set a bridge and unpause minting, so holders can appear at this address.
- Ruled out: a rated issue: the recovery forwards all gas through ECDSA.recover and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is fixed.
- Ruled out: a later deployment by the owner: its only other transaction is a plain ETH transfer at block 22,892,590, and the address its second nonce would create holds no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
