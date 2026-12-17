---
id: vaultmanagerliquidationboost-73aaf869-vault-permit-65-byte
format: 2
title: Angle wstETH-EUR vault permit caps smart-account signatures at 65 bytes
status: confirmed
severity: LOW
justification: Accounts with post-quantum keys lose only the signed vault approval; setApprovalForAll does the same directly.
category: quantum-exposure
pattern: PQ-3
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x73aaf8694ba137a7537e7ef544fcf5e2475f227b"
  name: "VaultManagerLiquidationBoost"
  project: angle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73aaf8694ba137a7537e7ef544fcf5e2475f227b#code
  proxy_of: "0x7e54d1c83fad152b3681b81b7c0be691c6373f77"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b"
value:
  usd: 63
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade permit to take a bytes signature and pass it unchanged to ERC-1271 for owners with code.
evidence_level: source
checks:
- id: name
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  fn: name()(string)
  is: 'Angle Protocol wstETH-EUR Vault'
  says: the vault manager names its collateral in its ERC-721 name
  for:
  - what
- id: author
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  line: 9
  has: '@author Angle Labs, Inc.'
  says: the verified permit code names Angle Labs as its author
  for:
  - project
- id: params
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  lines: [44, 46]
  has: uint8 v, bytes32 r, bytes32 s
  says: permit takes the signature as v, r and s, with no bytes argument
  for:
  - what
  - evidence-2
  - action
- id: code-first
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  line: 70
  has: if (owner.isContract()) {
  says: permit branches on whether the owner has code before any ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: erc1271
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  line: 71
  has: IERC1271(owner).isValidSignature(digest, abi.encodePacked(r, s, v))
  says: an owner with code is asked through ERC-1271 with r, s and v packed into 65 bytes
  for:
  - what
  - evidence-1
  - justification
  - action
- id: ecrecover
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  lines: [74, 75]
  has: address signer = ecrecover(digest, v, r, s); if (signer != owner || signer == address(0)) revert InvalidSignature();
  says: an owner without code is checked with ecrecover against the owner
  for:
  - notes
- id: approve-all
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerPermit.sol
  line: 78
  has: _setApprovalForAll(owner, spender, approved);
  says: a valid permit sets the spender's approval for all of the owner's vaults
  for:
  - what
  - notes
- id: operator-approval
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerERC721.sol
  lines: [253, 261]
  has: _operatorApprovals[approver][operator] = approval;
  says: the approval is stored per owner and operator, covering every vault of that owner
  for:
  - what
  - notes
- id: direct
  source: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  file: VaultManagerERC721.sol
  lines: [86, 88]
  has: function setApprovalForAll(address operator, bool approved) external { _setApprovalForAll(msg.sender, operator, approved);
  says: setApprovalForAll sets the same approval for the caller with no signature
  for:
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  fn: paused()(bool)
  is: 'false'
  says: the vault manager is not paused at the block, and permit has no pause guard anyway
  for:
  - notes
- id: live
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  data: '0xf51cc7dd00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000b0b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  is: '0x'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: with an owner whose ERC-1271 accepts the signature, permit succeeds at the block, so the path is live
  for:
  - what
  - notes
- id: short
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  data: '0xf51cc7dd00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000b0b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x8baa579f'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x604435604114601957631626ba7e60e01b60005260206000f35b600060005260206000f3'
  says: an owner whose ERC-1271 refuses 65-byte signatures makes permit revert with InvalidSignature
  for:
  - what
  - justification
  - evidence-2
  - action
- id: direct-call
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  data: '0xa22cb4650000000000000000000000000000000000000000000000000000000000000b0b0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x604435604114601957631626ba7e60e01b60005260206000f35b600060005260206000f3'
  says: the same owner with code approves the operator directly at the block
  for:
  - justification
  - evidence-3
  - what
- id: impl
  storage: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7e54d1c83fad152b3681b81b7c0be691c6373f77'
  says: the proxy runs the verified implementation at the block
  for:
  - notes
  - action
- id: admin
  storage: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
  says: the proxy admin contract can upgrade this proxy
  for:
  - action
  - notes
- id: admin-owner
  call: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
  fn: owner()(address)
  is: '0xdc4e6dfe07efca50a197df15d9200883ef4eb1c8'
  says: the proxy admin is owned by a multisig
  for:
  - action
  - notes
- id: threshold
  call: '0xdc4e6dfe07efca50a197df15d9200883ef4eb1c8'
  fn: getThreshold()(uint256)
  is: '4'
  says: the multisig that owns the proxy admin needs this many signatures
  for:
  - notes
- id: collateral
  call: '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  fn: collateral()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: the token this address holds is the collateral that vault owners deposit and withdraw
  for:
  - whose
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73aaf8694ba137a7537e7ef544fcf5e2475f227b'
  is: '35834127563491331'
  says: the vault manager holds this collateral at the block, the vault owners' deposits
  for:
  - whose
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VaultManagerPermit.sol:70-71) checks code first and passes only abi.encodePacked(r, s, v) to ERC-1271; live/short/direct-call checks confirm the 65-byte limit and setApprovalForAll"
  claims: "a234035871b119be7346ff32c4295d9b3943918085369fba4d449f467185abc7"
related: []
---

## What happens

This Angle wstETH-EUR vault manager's permit lets a vault owner approve an operator for all its vaults by signature. An owner with code is asked through ERC-1271 with r, s and v packed into 65 bytes, so an account needing a longer signature cannot sign it. setApprovalForAll still works.

## Evidence

- [permit](https://etherscan.io/address/0x7e54d1c83fad152b3681b81b7c0be691c6373f77#code) asks an owner with code through ERC-1271 with r, s and v packed into 65 bytes.
- [permit](https://etherscan.io/address/0x7e54d1c83fad152b3681b81b7c0be691c6373f77#code) takes the signature as uint8 v, bytes32 r and bytes32 s, so no longer signature can reach the account.
- [setApprovalForAll](https://etherscan.io/address/0x7e54d1c83fad152b3681b81b7c0be691c6373f77#code) approves an operator for the caller's vaults with no signature.

## Reviewer notes

### Mechanism

permit (VaultManagerPermit.sol, lines 39 to 79) checks the deadline (48), rejects a high s and a v other than 27 or 28 (50 to 51) and builds the EIP-712 digest with the owner's next nonce (53 to 69). If the owner has code (70), it requires isValidSignature(digest, abi.encodePacked(r, s, v)) to return 0x1626ba7e (71); the arguments are uint8, bytes32, bytes32 (44 to 46), so the account never sees more than 65 bytes. Otherwise ecrecover must return the owner (74 to 75): for an owner without code this is a plain ECDSA check, which a quantum computer could forge, but an owner with code never reaches it. A valid permit calls _setApprovalForAll (78), which sets the spender's approval over every vault of the owner (VaultManagerERC721.sol, 253 to 261). setApprovalForAll (86 to 88) sets the same approval for the caller with no signature, so an owner with post-quantum keys keeps a direct path.

### Checks

- eth_getCode at block 26,640,000: 2,673 bytes
- EIP-1967 implementation slot at block 26,640,000: 0x7e54d1c83fad152b3681b81b7c0be691c6373f77
- EIP-1967 admin slot at block 26,640,000: 0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b
- Sourcify/Blockscout/Routescan for 0x73aaf8694ba137a7537e7ef544fcf5e2475f227b: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x7e54d1c83fad152b3681b81b7c0be691c6373f77: verified, name VaultManagerLiquidationBoost
- value at block 26,640,000: 0.00 ETH + 1 priced token = $63
- The signed path is live: permit carries no pause guard, paused() is false, and with an owner whose ERC-1271 accepts the signature permit succeeds at the block. An owner whose wallet refuses a 65-byte signature makes it revert with InvalidSignature, and that owner's direct setApprovalForAll succeeds.
- Upgrade: the EIP-1967 admin is a proxy admin owned by a Safe-like multisig with threshold 4, so the team can replace the implementation. The value held is the collateral token returned by collateral(), deposited by vault owners.
- Ruled out: forgery against owners with code, since the code check comes before ecrecover.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: reworded for #3240: What happens names the 65-byte limit, and the justification states why it is LOW.
- 2026-12-17: the lead ruled PQ-3 with a surviving direct path is LOW (#3240).
