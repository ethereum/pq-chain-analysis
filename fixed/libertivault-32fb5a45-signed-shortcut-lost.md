---
id: libertivault-32fb5a45-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  name: LibertiVault
  code: verified
  code_url: https://etherscan.io/address/0x13fc74f731cce1be5052d68c26e4e566ba0878f3#code
  proxy_of: '0x13fc74f731cce1be5052d68c26e4e566ba0878f3'
  copies: 1
  upgradeable: 'no'
  admin: '0x484f6cec15080ba2efb2c9ccbe84372aed577138'
value:
  usd: 186
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to approve spenders with approve, not permit.
evidence_level: source
checks:
- id: clone
  bytecode: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  has: 363d3d373d3d3d363d7313fc74f731cce1be5052d68c26e4e566ba0878f35af4
  says: the address is an EIP-1167 clone that delegates every call to LibertiVault 0x13fc…78f3
  for:
  - evidence-2
  - what
- id: permit-src
  source: '0x13fc74f731cce1be5052d68c26e4e566ba0878f3'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x13fc74f731cce1be5052d68c26e4e566ba0878f3'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with all remaining gas
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0x13fc74f731cce1be5052d68c26e4e566ba0878f3'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x92300cf1831b4a572679bd06ba3ba6dc5450ad57'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 4102444800
  - 27
  - '0x990cc6a5157f7de9ad15928fba51fa0eaea1a88619c98e27d9fdccbaf6c44112'
  - '0x5637bf80fb6ba4275705758363f612eabb7ef6d7917c097a57c819b28c8a88ab'
  is: []
  says: the clone accepts a permit signed with ECDSA by a fresh key at the block
  for:
  - what
- id: probe-nocode
  code: '0x92300cf1831b4a572679bd06ba3ba6dc5450ad57'
  is: empty
  says: the account of that fresh key has no code
  for:
  - what
- id: permit-delegated
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 4102444800
  - 28
  - '0x22e4349ae10b6525cdd068691827d5a4128def24dbe13af4a185d35804490a69'
  - '0x48e27e496eb93e2dfac820605fceeac26d7c0d574945644e17b76ed702ae670b'
  is: []
  says: the clone accepts a permit signed by an account that holds an EIP-7702 delegation
  for:
  - what
- id: deleg-code
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: that signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: owner()(address)
  is: '0x484f6cec15080ba2efb2c9ccbe84372aed577138'
  says: the vault's owner at the block
  for:
  - whose
- id: owner-shares
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x484f6cec15080ba2efb2c9ccbe84372aed577138'
  is: 0
  says: the owner holds none of the shares, so the vault's assets back other holders' shares
  for:
  - whose
- id: supply-now
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: totalSupply()(uint256)
  is: 1924328183242159842
  says: 1.924 shares exist at the block
  for:
  - evidence-2
  - what
  - whose
- id: supply-then
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: totalSupply()(uint256)
  at: 20006019
  is: 1924328183242159842
  says: the share supply was the same at block 20,006,019
  for:
  - evidence-2
  - what
- id: supply-before
  call: '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  fn: totalSupply()(uint256)
  at: 20006018
  is: 12071643256273415533
  says: the supply was different one block earlier, so block 20,006,019 is when it last changed
  for:
  - evidence-2
  - what
- id: weth-now
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  is: 79199270533304629
  says: the vault holds 0.0792 WETH at the block
  for:
  - what
- id: weth-then
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  at: 20006019
  is: 79199270533304629
  says: it held the same WETH at block 20,006,019
  for:
  - what
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  is: 42643920
  says: the vault holds 42.64 USDT at the block
  for:
  - what
- id: usdt-then
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32fb5a45701c016fad97730ddfa46d1227ca03ee'
  at: 20006019
  is: 42643920
  says: it held the same USDT at block 20,006,019
  for:
  - what
- id: exit-src
  source: '0x13fc74f731cce1be5052d68c26e4e566ba0878f3'
  file: contracts/LibertiVault.sol
  lines:
  - 173
  - 174
  has: function exit() external nonReentrant returns (uint256 amountToken0, uint256 amountToken1) { uint256 shares
    = balanceOf(_msgSender());
  says: a holder can exit with its own shares by a direct call, with no signature
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-32fb5a45, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''idle'' is not backed; unchanged supply and WETH/USDT balances since block 20,006,019
    rule out deposits, redemptions and exits only, not share transfers, approvals or permits; say ''no deposit,
    redemption or exit since block 20,006,019 (June 2024)'' instead (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LibertiVault clone (0.103 WETH, 1.92 shares): permit is ECDSA-only, approve, redeem and exit
    still work. Refuter objected that ''idle'' overstated what equal supply and holdings show; the reader reworded
    it to ''no deposit, redemption or exit since block 20,006,019''. The family''s card; the other 7 clones are
    listed on #997. INFORMATIONAL PQ-19 notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only permit (draft-ERC20PermitUpgradeable:71-72) beside signature-free approve (ERC20Upgradeable:141-143) at a live clone, per checks clone, permit-live, supply-now; no other card filed"
  claims: "9f2193459cf0dde2db653ef8d94531216f14cc7e056493606ef2dae1d4965ccc"
related: []
---

## What happens

This Liberti vault lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. No deposit, redemption or exit since block 20,006,019 (June 2024).

## Evidence

- [permit](https://etherscan.io/address/0x13fc74f731cce1be5052d68c26e4e566ba0878f3#code) requires the ECDSA-recovered signer to equal the holder; approve needs no signature.
- The [vault](https://etherscan.io/address/0x32fb5a45701c016fad97730ddfa46d1227ca03ee) runs that code; its share supply is the same as at block 20,006,019.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of LibertiVault 0x13fc74f7…78f3, initialized with its own state (owner 0x484f…7138, an EOA with an EIP-7702 delegation; asset WETH, other USDT; 1.924 shares). permit (draft-ERC20PermitUpgradeable lines 56-75) checks the deadline, hashes the EIP-712 Permit with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (Solidity ecrecover, all gas forwarded) and requires it to equal the owner argument, then sets the allowance. The allowance lets a spender call transferFrom, redeem or redeemEth for the holder (_redeem spends it when the caller is not the owner_). approve (ERC20Upgradeable lines 141-145) sets the same allowance for msg.sender with no signature, and holders can redeem or exit themselves. Under EIP-8151 a holder whose account has real code no longer recovers, so its permit fails; an EIP-7702 delegated account still recovers. An eth_call of permit at the block succeeds for a fresh codeless key and for a delegated key, and reverts for a mismatched owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused implementation: this clone is initialized and holds its own shares (totalSupply 1.924e18, owner set), so the card is this address's own.
- Ruled out: ERC-1271: permit has no contract-signature path; the recovered address must equal the owner (lines 71-72).
- Ruled out: breaks by itself: recovery uses Solidity ecrecover with all remaining gas (ECDSAUpgradeable line 152), no fixed gas amount; no replay of this address is in the dossier.
- Ruled out: signature rechecked later: permit is checked in the same call that sets the allowance, so no party holds a signature that a later check can void.
- Ruled out: copies: the other 7 clones of the implementation are separate rows on #997; their state is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
