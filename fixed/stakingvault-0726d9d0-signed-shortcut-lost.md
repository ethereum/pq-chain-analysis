---
id: stakingvault-0726d9d0-signed-shortcut-lost
format: 2
title: vlRSR holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed shortcuts, and only by moving its account to real code; the direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  name: StakingVault
  code: verified
  code_url: https://etherscan.io/address/0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07#code
  proxy_of: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; direct approve and
  delegate calls keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  says: the proxy's EIP-1967 implementation slot names StakingVault
  for:
  - notes
- id: symbol
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: symbol()(string)
  is: vlRSR
  says: the vault's symbol is vlRSR
  for:
  - what
- id: name
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: name()(string)
  is: Vote-Locked Reserve Rights
  says: the vault's name is Vote-Locked Reserve Rights
  for:
  - notes
- id: supply
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: one vlRSR share is outstanding at the block
  for:
  - evidence-3
- id: total-assets
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: totalAssets()(uint256)
  is: 1000000000000000000
  says: the vault's total assets are 1 RSR at the block
  for:
  - evidence-3
- id: asset
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: asset()(address)
  is: '0x320623b8e4ff03373931769a31fc52a4e78b5d70'
  says: the vault's underlying asset is the RSR token
  for:
  - evidence-3
- id: asset-balance
  call: '0x320623b8e4ff03373931769a31fc52a4e78b5d70'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  is: 1000000000000000000
  says: the vault holds 1 RSR at the block
  for:
  - evidence-3
- id: admin-count
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds the vault's default admin role
  for:
  - notes
- id: admin-member
  call: '0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa5f81340235da5f8df3b28f8baeb1e0553a21d88'
  says: the default admin role is held by 0xa5f8...1d88
  for:
  - notes
- id: permit-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes permit
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: permit requires the recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance to the spender
  for:
  - what
- id: approve-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: approve(address,uint256)
  says: the implementation exposes approve
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegatebysig-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes delegateBySig
  for:
  - evidence-1
  - what
- id: delegatebysig-recover
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig-delegate
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: VotesUpgradeable.sol
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - what
- id: delegate-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: delegate(address)
  says: the implementation exposes delegate
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: function delegate(address delegatee) public virtual { address account = _msgSender(); _delegate(account,
    delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: optbysig-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: delegateOptimisticBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes delegateOptimisticBySig
  for:
  - evidence-1
  - what
- id: optbysig-recover
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: StakingVault.sol
  line: 209
  has: address signer = ECDSA.recover(
  says: delegateOptimisticBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: optbysig-delegate
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: StakingVault.sol
  line: 213
  has: _delegateOptimistic(signer, delegatee);
  says: delegateOptimisticBySig sets the recovered signer's optimistic delegate
  for:
  - what
- id: opt-direct-fn
  selector: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  fn: delegateOptimistic(address)
  says: the implementation exposes delegateOptimistic
  for:
  - evidence-2
  - what
- id: opt-direct
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: StakingVault.sol
  lines:
  - 198
  - 199
  has: function delegateOptimistic(address delegatee) external { _delegateOptimistic(msg.sender, delegatee);
  says: delegateOptimistic sets the caller's own optimistic delegate without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: no-1271
  bytecode: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy ERC-1271 selector
  for:
  - evidence-1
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
- who: r-0726d9d0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: vlRSR StakingVault proxy (implementation 0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07): permit,
    delegateBySig and delegateOptimisticBySig recover the signer with OpenZeppelin ECDSA and have no ERC-1271 path,
    while direct approve, delegate and delegateOptimistic set the same allowance and delegation from the holder''s
    own address. A holder whose account takes real code loses the signed shortcuts; nothing is locked. Re-rated
    INFORMATIONAL (PQ-19, migration-notice) from the study''s LOW. At block 26,438,999 the proxy is initialized
    (Vote-Locked Reserve Rights, vlRSR) with one share outstanding and 1 RSR of asset, and one address holds DEFAULT_ADMIN_ROLE.
    Fix: tell holders that permit and signed delegation stop once their account takes real code; direct calls keep
    working. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the vlRSR proxy uses ECDSA-only permit/delegateBySig/delegateOptimisticBySig with no ERC-1271 selector, direct calls stay open, and the vault is in use; no duplicate."
  claims: "177fb34ba70415ac2d032cbc2bac94af22c1dc1026dcfa578990156462458038"
related: []
---

## What happens

The vlRSR vault lets a holder approve a spender, delegate votes and set an optimistic delegate by ECDSA signature (permit, delegateBySig, delegateOptimisticBySig) or by direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- The [vault code](https://etherscan.io/address/0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07#code) recovers the signer with ECDSA in permit, delegateBySig and delegateOptimisticBySig and has no ERC-1271 path.
- The same [code](https://etherscan.io/address/0x02578bdd4cc437d12ba6c9d4fc0eec2c28b2af07#code) sets the caller's own allowance and delegates by direct call, without a signature.
- The [vault](https://etherscan.io/address/0x0726d9d0e86da9be70985c8d8b2ab1ff42ece521) is in use: one vlRSR share is outstanding and it holds 1 RSR of its asset at the block.

## Reviewer notes

### Mechanism

EIP-1967 proxy 0x0726d9d0...e521 delegates to the verified StakingVault 0x02578bdd...af07 (UUPS; upgrade authorized by DEFAULT_ADMIN_ROLE, held by one address 0xa5f81340...1d88). Three entry points recover a signer with OpenZeppelin ECDSA: ERC20PermitUpgradeable.permit (line 64) requires the recovered address to equal owner (line 65) and sets owner's allowance (line 69); VotesUpgradeable.delegateBySig (line 177) recovers signer, checks the nonce and calls _delegate(signer, delegatee) (line 184); StakingVault.delegateOptimisticBySig (line 209) recovers signer, checks the nonce and calls _delegateOptimistic(signer, delegatee) (line 213). Each act has a direct call from the holder's own address: approve (ERC20Upgradeable.sol lines 143-145), delegate (VotesUpgradeable.sol lines 158-160) and delegateOptimistic (StakingVault.sol lines 198-199). No function asks the holder's account: neither ERC-1271 selector is in the implementation bytecode. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a 7702 delegation still recovers. Nothing is locked; the direct calls keep the same acts open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation bytecode, and no function in the source calls it.
- Ruled out: Another signed function left out of this card: the verified source set recovers a signature only in permit, delegateBySig and delegateOptimisticBySig, through the ECDSA library.
- Ruled out: Not in use: the proxy is initialized (name Vote-Locked Reserve Rights, symbol vlRSR), totalSupply and totalAssets are 1e18 each, and it holds 1e18 of its asset RSR at the block.
- Ruled out: A different root issue: each signed act keeps the same act open by a direct call from the holder's own address, so the holder loses only the signed shortcut and nothing is locked (PQ-19, migration notice).
- Ruled out: This address alone: the dossier lists no copies; the code that runs is the verified implementation named by the proxy's EIP-1967 slot.
- Ruled out: An upgrade fix: DEFAULT_ADMIN_ROLE is held by one address (0xa5f81340...1d88), so the implementation can be upgraded; that does not change the notice, since the signed shortcuts stay ECDSA-only and the direct calls already do the same acts.
- Ruled out: Breaks by itself: the recovery goes through OpenZeppelin ECDSA.recover, which calls the ecrecover precompile directly (ECDSA.sol line 148); no replay of this contract is in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
