---
id: autocompoundingpodlp-0d36eb30-signed-shortcut-lost
format: 2
title: Share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  name: AutoCompoundingPodLp
  code: verified
  code_url: https://etherscan.io/address/0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a#code
  copies: 45
  family: 5a33ddacfa90afeb06002a95ef054e96
  upgradeable: 'no'
  admin: '0x88eafe23769a4fc2bbf52e77767c3693e6acfbd5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders by a direct call, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: code
  code: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  is: contract
  bytes: 17320
  says: the address runs its own code at the block, not a delegation
  for:
  - notes
- id: permit-selector
  selector: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit entry point is in the deployed dispatch table
  for:
  - what
- id: permit-recover
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); }
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-open
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 52
  has: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) public virtual {
  says: 'permit is declared public with no modifier: no owner or pause gate stands on it'
  for:
  - what
- id: permit-deadline
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 53
  - 55
  has: if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); }
  says: a permit past its deadline is refused before any recovery
  for:
  - notes
- id: permit-nonce
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 57
  has: bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: the digest binds the owner's current nonce, so a used signature cannot be replayed
  for:
  - notes
- id: permit-approve
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: 'the signature is used in the same call: permit then sets the owner''s allowance'
  for:
  - notes
- id: ecrecover-zero
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: a recovery that returns nothing is read as an invalid signature, so permit reverts
  for:
  - notes
- id: approve-direct
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inherits
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: contracts/AutoCompoundingPodLp.sol
  line: 20
  has: contract AutoCompoundingPodLp is IERC4626, ERC20, ERC20Permit, Ownable {
  says: the contract inherits permit and nothing that pauses or gates it
  for:
  - notes
- id: no-pause
  selector: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: paused()
  absent: true
  says: no pause function exists in the code, so no flag stops permit
  for:
  - what
- id: no-erc1271
  selector: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check exists, so a holder's contract account is never asked instead
  for:
  - notes
- id: impl-slot
  storage: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the EIP-1967 implementation slot is empty: the contract is not a proxy and cannot be upgraded'
  for:
  - what
- id: recovery-gas
  bytecode: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  has: 602081039080840390855afa
  says: the recovery is called with all gas (GAS then STATICCALL), so no fixed gas amount can fail
  for:
  - notes
- id: signer-codeless
  code: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  is: empty
  says: the account that signs the test permit has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  is: '0'
  says: it has never sent a transaction, so the permit binds nonce 0
  for:
  - evidence-2
- id: permit-live
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  data: '0xd505accf0000000000000000000000006c85034ab0a969ec1801b74093e097151821f60f000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c92d4434f777df2a88e8d92694b82e694c7f32f581a372decd46ee176b1c15e9a57d6e73f65a447e7c59cbe6c587629add1261c8097e8741bba9f8642e7c8fb7e'
  from: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  is: 0x
  says: a permit signed for that account executes at the block, so the path is open
  for:
  - evidence-2
  - what
- id: permit-expired
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  data: '0xd505accf0000000000000000000000006c85034ab0a969ec1801b74093e097151821f60f000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c92d4434f777df2a88e8d92694b82e694c7f32f581a372decd46ee176b1c15e9a57d6e73f65a447e7c59cbe6c587629add1261c8097e8741bba9f8642e7c8fb7e'
  from: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  reverts_with: '0x62791302'
  says: the same call with an expired deadline reverts with the expiry error
  for:
  - evidence-2
- id: permit-owner
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000c0ff000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c92d4434f777df2a88e8d92694b82e694c7f32f581a372decd46ee176b1c15e9a57d6e73f65a447e7c59cbe6c587629add1261c8097e8741bba9f8642e7c8fb7e'
  from: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  reverts_with: '0x4b800e46'
  says: a signature that recovers another address is refused, so the owner argument is checked
  for:
  - notes
- id: approve-live
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x6c85034ab0a969ec1801b74093e097151821f60f'
  is: true
  says: the same account can set the same allowance by a direct call at the block
  for:
  - notes
- id: supply
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: totalSupply()(uint256)
  is: '417023729290'
  says: shares are outstanding, so the vault has share holders
  for:
  - evidence-3
- id: assets
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: totalAssets()(uint256)
  is: '425999457497'
  says: the vault holds the asset that backs those shares
  for:
  - evidence-3
- id: asset
  call: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  fn: asset()(address)
  is: '0x77bafca09f2048e05d04d3665b1c49e58a9d4892'
  says: the backing asset is the pod's staking pool token
  for:
  - notes
- id: asset-balance
  call: '0x77bafca09f2048e05d04d3665b1c49e58a9d4892'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  is: '425999457497'
  says: the vault's balance of that asset equals the assets it reports
  for:
  - evidence-3
- id: whose-shares
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: contracts/AutoCompoundingPodLp.sol
  lines:
  - 134
  - 136
  has: _totalAssets += _assets; IERC20(_asset()).safeTransferFrom(_msgSender(), address(this), _assets); _mint(_receiver,
    _shares);
  says: a depositor's asset is taken and shares are minted to the receiver
  for:
  - evidence-3
  - whose
- id: whose-exit
  source: '0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a'
  file: contracts/AutoCompoundingPodLp.sol
  lines:
  - 197
  - 199
  has: _totalAssets -= _assets; _burn(_owner, _shares); IERC20(_asset()).safeTransfer(_receiver, _assets);
  says: shares are burned and the asset paid out, so the holdings belong to share holders
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing for a recovered account with real code and still returns one under an EIP-7702
    delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d36eb30, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AutoCompoundingPodLp''s vault share has an EIP-2612 permit that recovers with ecrecover and compares
    with the owner named in the call, with no ERC-1271 path, beside a direct approve that stays open: a holder loses
    only the gasless approval, and only by moving its own account to real code. Re-rated LOW to INFORMATIONAL (migration
    notice, PQ-19). Live at the block (a permit for a codeless nonce-0 signer is accepted, an expired one and a
    wrong owner revert). The vault is dust-sized and holds nothing priced. Refuter agreed; no corrections. Checked
    with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) recovers with ECDSA and compares with the named owner (OZ ERC20Permit 61-64), no 1271 selector; permit accepted at the block and approve works unsigned; dust-sized vault, $0"
  claims: "b1fc5e3af107f28d6aba5c37d6d7156119df6c3659cd7cba8012ae077c826958"
related: []
---

## What happens

This vault issues shares; a holder approves a spender by permit or by calling approve. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. The signed path is live at the block: a signed permit is accepted, and no pause or owner gate stops it.

## Evidence

- [permit](https://etherscan.io/address/0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; approve sets the caller's allowance with no signature.
- [Code](https://etherscan.io/address/0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a#code): a permit signed by an account with empty code and no transactions is accepted at the block, and the same call past its deadline reverts.
- [Shares](https://etherscan.io/address/0x0d36eb30373ed56d3694d5b3a1b44adb7e224a8a#code) are outstanding and the vault holds the asset behind them, so this vault is in use.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 44-67) is this contract's only signed entry, inherited unchanged: the contract declares no signature check of its own. The guards on the path, in order: the deadline (lines 53-55), the owner's nonce inside the digest (line 57), the ECDSA recovery (line 61) and the comparison with the owner argument (lines 62-64); then the state change, _approve(owner, spender, value) (line 66), which writes the allowance. ECDSA.tryRecover reads ecrecover (ECDSA.sol line 148) and treats a zero answer as an invalid signature, so under EIP-8151 a recovery that returns nothing makes permit revert. approve (ERC20.sol lines 127-131) sets the same allowance for _msgSender() with no signature. Nothing else gates the path at the block: no pause function, no access control on permit, no ERC-1271 branch, and the EIP-1967 implementation slot is empty, so no upgrade can replace it. Read at the block with calls: a permit signed by an account with no code and nonce 0 executes; the same call with an expired deadline reverts 0x62791302; with another owner in the call it reverts 0x4b800e46.

### Checks

- Header facts: this address alone, at block 26,438,999; 45 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: the code calls the precompile with GAS then STATICCALL (bytes 602081039080840390855afa at 0x2050), so all gas is forwarded and no gas constant can fail here.
- Ruled out: An ERC-1271 path for holders with real code: no isValidSignature selector is in the code, and permit's body compares the recovered address with the owner argument only.
- Ruled out: A second signed entry: the contract's source declares no other signature check; the only recovery is the inherited permit, and the study's scan found one recovery site.
- Ruled out: A rated issue: nothing breaks with nobody migrating (no fixed gas), and no party holds a signature this contract checks later, since permit is checked in the same call that sets the allowance.
- Ruled out: A closed path: a fresh permit executes at the block, and no pause function, owner setter or proxy can switch it off.
- Ruled out: The 44 other addresses that run this code: their state is not read here, and this card is this address's own.
- Ruled out: A replay of a real transaction: the dossier lists none for this code, so the card rests on the source and the calls above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
