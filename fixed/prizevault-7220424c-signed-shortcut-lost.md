---
id: prizevault-7220424c-signed-shortcut-lost
format: 2
title: PoolTogether WETH prize vault share permit stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a share holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  name: PrizeVault
  project: pooltogether
  code: verified
  code_url: https://etherscan.io/address/0x7220424cc08d21cdb9ed031feab91fa2960dccec#code
  copies: 14
  family: 39eefa51799d8e0b13a38f74a3f20649
  upgradeable: 'no'
  admin: '0xbefdef017365158a8597fbfa5cde9fc5f41b0b44'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders directly once their accounts take real code; permit signatures stop
  counting then.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  file: lib/pt-v5-prize-pool/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
    _approve(owner, spender, value);'
  says: permit recovers the signer with ECDSA, requires it to be the owner and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  file: lib/pt-v5-prize-pool/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 isValidSignature
  for:
  - what
- id: deposit
  source: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  file: lib/pt-v5-vault/src/PrizeVault.sol
  lines:
  - 478
  - 481
  has: _depositAndMint(msg.sender, _receiver, _assets, _shares);
  says: deposit takes the caller's assets and mints shares to the receiver
  for:
  - what
  - whose
- id: asset
  call: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault's asset is WETH
  for:
  - what
- id: supply
  call: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: team
  source: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  file: lib/pt-v5-vault/src/PrizeVault.sol
  line: 20
  has: PoolTogether V5 Prize Vault
  says: the verified source names PoolTogether
  for:
  - project
  - what
- id: weth-no-permit
  selector: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: WETH has no permit function
  for:
  - notes
- id: no-proxy
  storage: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner
  call: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  fn: owner()(address)
  is: '0xBeFDeF017365158A8597fbfa5Cde9FC5F41b0B44'
  says: the vault's owner
  for:
  - notes
- id: owner-nocode
  code: '0xbefdef017365158a8597fbfa5cde9fc5f41b0b44'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xbefdef017365158a8597fbfa5cde9fc5f41b0b44'
  is: 65
  says: the owner has a nonce of 65
  for:
  - notes
- id: open
  call: '0x7220424cc08d21cdb9ed031feab91fa2960dccec'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '99343379514608246617513'
  says: deposits are open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7220424c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoolTogether PrizeVault (WETH): share permit uses OpenZeppelin 4.9.4 ERC20Permit, ECDSA only,
    no ERC-1271; approve stays direct; deposits open, share supply 0 at the block. LOW to INFORMATIONAL signed-shortcut
    notice (PQ-19). Refuter agrees; verify_card accepted. The old row''s value counted 14 copies; this address holds
    dust.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner, approve needs no signature (permit-ecdsa, approve, no-1271); supply 0 at the block (supply)"
  claims: "0c6c5f7986a6bfc6c79ef35a4e08f8adb0ec10b6ce3e9422ce0cc5c9707fa43c"
related: []
---

## What happens

This PoolTogether vault takes WETH deposits and mints prize shares that holders can approve by an ECDSA permit signature. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No shares exist at this date.

## Evidence

- [permit](https://etherscan.io/address/0x7220424cc08d21cdb9ed031feab91fa2960dccec#code) recovers the signer with ECDSA and requires it to equal the owner; approve beside it needs no signature.
- The [vault](https://etherscan.io/address/0x7220424cc08d21cdb9ed031feab91fa2960dccec#readContract) has a share supply of 0 at this date.

## Reviewer notes

### Mechanism

PrizeVault inherits TwabERC20, which is ERC20 plus OpenZeppelin 4.9.4 ERC20Permit. permit (ERC20Permit.sol lines 49-68) builds the EIP-712 hash, calls ECDSA.recover (OpenZeppelin 4.9.0 ECDSA, ECDSA only, no ERC-1271) and requires the result to equal owner, then sets the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it. approve (ERC20.sol lines 136-140) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. depositWithPermit (PrizeVault.sol lines 527-550) requires msg.sender == _owner and calls the asset's permit, so its signature is checked by the asset, not here. The permit path has no guard besides deadline and nonce, so it is live; at the block totalSupply is 0, so no holder exists yet, while deposits stay open (maxDeposit nonzero).

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds no 0x1626ba7e selector, and permit calls only ECDSA.recover (OpenZeppelin 4.9, ECDSA only).
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin 4.9 ECDSA.recover uses the ecrecover builtin with all gas; the scanner found no gas constant.
- Ruled out: a signature checked later on chain: permit uses the signature in the same call, so it is not a rated issue.
- Ruled out: depositWithPermit: the caller must be the owner and the signature goes to the asset's permit; the asset is WETH, whose code has no permit selector, so no recovery happens there for this vault.
- Ruled out: proxy or upgrade: the EIP-1967 implementation slot is empty; the owner is an account with no code and a nonce of 65, and only sets claimer, liquidation pair and fees.
- Ruled out: copies: 13 other addresses run this code; each is its own row with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
