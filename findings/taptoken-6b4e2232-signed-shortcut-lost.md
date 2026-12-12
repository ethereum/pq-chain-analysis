---
id: taptoken-6b4e2232-signed-shortcut-lost
format: 2
title: TAP permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  name: TapToken
  project: tapioca
  code: verified
  code_url: https://etherscan.io/address/0x6b4e223286c10712b9666a1e9a6d8317f9f89615#code
  copies: 1
  admin: '0xbac59400ed43d56ea9b74c79d633d8fbc3fa43a4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TAP holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: project
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: contracts/tokens/TapToken.sol
  line: 41
  has: /// @title Tapioca OFTv2 token
  says: the verified source names the token Tapioca's OFTv2 token
  for:
  - project
  - what
- id: inherits
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: contracts/tokens/TapToken.sol
  line: 44
  has: contract TapToken is BaseTapToken, ModuleManager, ERC20Permit, Pausable {
  says: TapToken inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: zero-revert
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on that error'
  for:
  - what
- id: approve
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: totalSupply()(uint256)
  is: '0'
  says: no TAP exists at this address
  for:
  - what
- id: mint-gov
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: contracts/tokens/TapToken.sol
  line: 162
  has: if (_getChainId() == _data.governanceEid) {
  says: the constructor mints the supply only on the governance chain
  for:
  - notes
- id: gov-eid
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: governanceEid()(uint256)
  is: '30110'
  says: the governance chain is LayerZero eid 30110, Arbitrum
  for:
  - what
- id: endpoint
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: endpoint()(address)
  is: '0x1a44076050125825900e736c501f859c50fE728c'
  says: the token's LayerZero endpoint is 0x1a44...728c
  for:
  - notes
- id: endpoint-eid
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: eid()(uint32)
  is: '30101'
  says: that endpoint's eid is 30101, not the governance eid
  for:
  - notes
- id: peer
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: peers(uint32)(bytes32)
  args:
  - '30110'
  is: '0x000000000000000000000000616ec37deed1c90a29ac95b4628833ad0120f892'
  says: the peer for eid 30110 is 0x616ec37d...f892
  for:
  - what
- id: only-peer
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppReceiver.sol'
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: lzReceive accepts messages only from the set peer
  for:
  - what
- id: credit
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol'
  line: 84
  has: _mint(_to, _amountLD);
  says: tokens received are minted to the recipient, so balances belong to holders
  for:
  - what
  - whose
- id: setpeer
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: '@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol'
  line: 43
  has: function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {
  says: only the owner sets peers
  for:
  - notes
- id: owner
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: owner()(address)
  is: '0xBaC59400ED43d56ea9b74C79D633d8FBC3FA43A4'
  says: the token's owner is 0xbac5...43a4
  for:
  - notes
- id: owner-code
  code: '0xbac59400ed43d56ea9b74c79d633d8fbc3fa43a4'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-owner
  call: '0xbac59400ed43d56ea9b74c79d633d8fbc3fa43a4'
  fn: owner()(address)
  is: '0xEAF9f533871B07B151883908B4Fb6eeF4b51A95F'
  says: that contract's owner is 0xeaf9...a95f
  for:
  - notes
- id: eoa-code
  code: '0xeaf9f533871b07b151883908b4fb6eef4b51a95f'
  is: empty
  says: 0xeaf9...a95f has no code
  for:
  - notes
- id: eoa-nonce-before
  nonce: '0xeaf9f533871b07b151883908b4fb6eef4b51a95f'
  at: 21014903
  is: 109
  says: it had sent 109 transactions at block 21,014,903
  for:
  - notes
- id: eoa-nonce-at
  nonce: '0xeaf9f533871b07b151883908b4fb6eef4b51a95f'
  at: 21014904
  is: 110
  says: it had sent 110 at block 21,014,904
  for:
  - notes
- id: eoa-nonce-now
  nonce: '0xeaf9f533871b07b151883908b4fb6eef4b51a95f'
  is: 110
  says: it still has 110 at block 26,438,999, so it sent none after block 21,014,904
  for:
  - notes
- id: remote-permit
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: tapioca-periph/tapiocaOmnichainEngine/extension/TapiocaOmnichainExtExec.sol
  line: 56
  has: try IERC20Permit(approvals[i].token).permit(
  says: cross-chain approval messages call the token's permit
  for:
  - notes
- id: no-1271
  selector: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token exposes no ERC-1271 function
  for:
  - notes
- id: minter
  call: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no minter is set
  for:
  - notes
- id: setminter
  source: '0x6b4e223286c10712b9666a1e9a6d8317f9f89615'
  file: contracts/tokens/TapToken.sol
  line: 507
  has: function setMinter(address _minter) external onlyOwner {
  says: only the owner sets the minter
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
- who: r-6b4e2232, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TapToken (TAP, mainnet OFT): permit recovers with OZ ECDSA, and a zero recovery reverts ''ECDSA:
    invalid signature''; approve stays open. Supply 0 on mainnet (the constructor mints only on Arbitrum); TAP arrives
    only as a bridge mint to the recipient (the refuter simulated one), so whose = users with value bash. The Arbitrum
    peer is set and not paused. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; the brief's pinned reads support supply, peer and ownership claims, permit is live, and no duplicate is listed."
  claims: "70443e1e5de56d52e526d2816a18164b3193c15c1d8868142c3a534c38f72f85"
related: []
---

## What happens

Tapioca's TAP token on Ethereum lets holders approve spenders by ECDSA-signed permit or by approve. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps working. No TAP exists here at the block; TAP sent from its Arbitrum peer is minted to its recipient.

## Evidence

- [permit](https://etherscan.io/address/0x6b4e223286c10712b9666a1e9a6d8317f9f89615#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

TapToken inherits OpenZeppelin's ERC20Permit. permit recovers the EIP-712 digest with ECDSA.recover and requires the result to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover then reports InvalidSignature and recover reverts with "ECDSA: invalid signature". approve sets the same allowance for the caller with no signature, so the act stays open by a direct call. permit has no pause guard, and paused() is false at the block, so the signed path is live. The constructor mints the supply only when the endpoint's eid equals governanceEid (30110, Arbitrum); this endpoint's eid is 30101, and totalSupply is 0 at the block. A LayerZero message from the peer set for eid 30110 (0x616ec37d...f892) mints TAP to its recipient through lzReceive. The minter is unset (zero), and setPeer and setMinter are owner-only. owner() is the contract 0xbac5...43a4, whose own owner() is 0xeaf9...a95f, an account with no code that has sent no transaction since block 21,014,904.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit, lines 49-68).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no guard, and tokens sent from the Arbitrum peer are minted to holders who can then use it.
- Ruled out: a second signed path that changes the verdict: cross-chain approval messages (MSG_APPROVALS) call permit through the external executor, so they lose the same way and approve still covers them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
