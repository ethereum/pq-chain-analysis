---
id: pendleprincipaltoken-270d664d-signed-shortcut-lost
format: 2
title: PT-USD0++-31OCT2024 permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  name: PendlePrincipalToken
  project: pendle
  label: 'Pendle: PT-USD0++-31OCT2024 Token'
  code: verified
  code_url: https://etherscan.io/address/0x270d664d2fc7d962012a787aec8661ca83df24eb#code
  copies: 52
  family: 473c980c59281088906b63600af482a9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell PT holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-body
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 53
  has: ') public virtual override { require(block.timestamp <= deadline, "ERC20Permit: expired deadline"); bytes32
    structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32
    hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); require(signer == owner,
    "ERC20Permit: invalid signature"); _approve(owner, spender, value); }'
  says: 'the whole permit body: it recovers with ECDSA and asks no account of the owner'
  for:
  - evidence-1
  - what
- id: recover
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the recovery is the ecrecover precompile; an empty answer is an error
  for:
  - action
  - what
- id: throw
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 153
  has: _throwError(error);
  says: recover reverts on that error
  for:
  - what
- id: approve-direct
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-from
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 151
  - 160
  has: _spendAllowance(from, spender, amount); _transfer(from, to, amount);
  says: transferFrom lets a spender move the owner's tokens up to the allowance
  for:
  - notes
- id: no-hook
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 297
  has: function _beforeTokenTransfer(address from, address to, uint256 amount) internal virtual {}
  says: 'the transfer hook is empty: no pause or expiry gate stands on transfers or approvals'
  for:
  - notes
- id: mint-by-yt
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/YieldContracts/PendlePrincipalToken.sol
  line: 57
  has: _mint(user, amount);
  says: the yield token mints principal tokens to the user
  for:
  - whose
- id: team
  source: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: the code names Pendle as the team that wrote it
  for:
  - project
- id: permit-sel
  selector: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: approve-sel
  selector: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: totalSupply()(uint256)
  is: '6298426660569981797819'
  says: 6,298.43 PT are outstanding at the block
  for:
  - what
  - whose
- id: market-balance
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00b321d89a8c36b3929f20b7955080baed706d1b'
  is: '5933802943433781549339'
  says: the expired market holds 5,933.80 of them for its liquidity providers
  for:
  - what
  - whose
- id: expiry
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: expiry()(uint256)
  is: '1730332800'
  says: the token's expiry is 31 October 2024
  for:
  - what
- id: expired
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: isExpired()(bool)
  is: true
  says: the token is expired at the block
  for:
  - what
- id: symbol
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  fn: symbol()(string)
  is: PT-USD0++-31OCT2024
  says: the token's symbol at the block
  for:
  - notes
- id: market-expiry
  call: '0x00b321d89a8c36b3929f20b7955080baed706d1b'
  fn: expiry()(uint256)
  is: '1730332800'
  says: its market expired on the same day
  for:
  - what
- id: market-pt
  call: '0x00b321d89a8c36b3929f20b7955080baed706d1b'
  fn: readTokens()(address,address,address)
  is:
  - '0x47bCE1BB5D9A9072161EC25009bcD6e8d367b7D3'
  - '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  - '0x4f0B4e6512630480B868e62a8A1D3451B0e9192d'
  says: 'that market is this token''s market: its PT is this address'
  for:
  - evidence-3
  - what
- id: code
  code: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  is: contract
  bytes: 8322
  says: this address holds its own contract code, not a delegation
  for:
  - notes
- id: no-proxy
  storage: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - notes
- id: no-admin-slot
  storage: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: permit-works
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  data: '0xd505accf000000000000000000000000f10053cfce451c3edf43d87ab831ef677a80b680000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b6239d785da0a8666d1558909dba311f932f2fa002be570032d886d693f4a2333146b519863b9cbf82e2d107044ba6efef947948b1ce46f3827f5b62360bb031f'
  from: '0xF10053CfcE451c3edF43d87Ab831ef677A80b680'
  is: 0x
  says: a permit signed by an account with no code sets the allowance at the block
  for:
  - evidence-2
- id: permit-rejects
  call: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  data: '0xd505accf000000000000000000000000f10053cfce451c3edf43d87ab831ef677a80b680000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b6239d785da0a8666d1558909dba311f932f2fa002be570032d886d693f4a2333146b519863b9cbf82e2d107044ba6efef947948b1ce46f3827f5b62360bb031f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that recovers another address is refused
  for:
  - evidence-2
- id: transfer-26412455
  logs: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000000b321d89a8c36b3929f20b7955080baed706d1b'
  - '0x0000000000000000000000004f0b4e6512630480b868e62a8a1d3451b0e9192d'
  from: 26412455
  to: 26412455
  count: 1
  has: 6d8bcd9e8e5a8d26f
  says: at block 26,412,455 the market sent 126.3 PT to the yield token
  for:
  - evidence-3
- id: burn-26412455
  logs: '0x270d664d2fc7d962012a787aec8661ca83df24eb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000004f0b4e6512630480b868e62a8a1d3451b0e9192d'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26412455
  to: 26412455
  count: 1
  says: the yield token then burned those PT
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-270d664d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle PT token, verified. permit (PendleERC20Permit.sol 34-53) recovers with ECDSA only and requires
    the recovered address to be the owner; neither ERC-1271 selector is in the source or the 8,322-byte runtime,
    and approve (PendleERC20.sol 129-133) sets the caller''s allowance with no signature and returns true even for
    a contract caller. A holder whose account takes real code loses the gasless approval while the direct call stays
    open: PQ-19, INFORMATIONAL. The token expired 2024-10-31 but the permit path is live at the block (a valid permit
    returns 0x, another spender reverts invalid signature, a past deadline reverts expired deadline); 6,298.43 PT
    outstanding, 5,933.80 held by its expired market. Refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Pendle PT token: permit recovers with ECDSA only and requires the owner, neither ERC-1271 selector is present, and approve stays open for a caller with code; the permit path is live at the block even though the token expired in 2024. PQ-19 INFORMATIONAL, nothing locked."
  claims: "8756b3bad7bcc1040caa4c2f7f0051b2cb184fc3a55b9c92b3fd9c7340f75738"
related: []
---

## What happens

This Pendle token lets a holder approve a spender with an ECDSA-signed permit or by calling approve. It expired on 31 October 2024; 6,298.43 PT are still outstanding, 5,933.80 in its market. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x270d664d2fc7d962012a787aec8661ca83df24eb#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.
- [This token](https://etherscan.io/address/0x270d664d2fc7d962012a787aec8661ca83df24eb) accepts a permit signed by an account with no code at the block; a signature that recovers another address reverts.
- [This transaction](https://etherscan.io/tx/0xf5c1d48e00d4cc59d1c98637150a03e9e8fb0e64a0d6a5aece106d5caa53c61e) moved 126.3 PT from its market to the yield token, which burned it.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile at ECDSA.sol line 139; an empty answer becomes an error and recover reverts at line 153) and requires the recovered address to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the caller's own allowance with no signature, and transferFrom (lines 151-160) spends it, so the same act stays open by a direct call. The token is a Pendle principal token: the yield token mints PT to the user (mintByYT, line 57), and the transfer hook is empty (line 297), so no pause or expiry gate stands on approvals or transfers. expiry is immutable at 1,730,332,800 (31 October 2024) and isExpired() is true; 6,298.43 PT are still outstanding, 5,933.80 of them in the token's expired market. The address is not a proxy and has no admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 52 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas, so only the code-at-signer rule bites.
- Ruled out: a proxy or an upgrade: both EIP-1967 slots are zero at the block and this address holds its own 8,322 bytes of code.
- Ruled out: a pause or expiry gate on approve or transfer: the transfer hook is empty, and permit checks only the deadline in its own arguments.
- Ruled out: a second signed path in the code: permit is the only function in the verified source that recovers a signature.
- Ruled out: a rated issue: nothing here is a signature another party already holds and checks later, and no funds are released only on the owner's own signature.
- Ruled out: a dead token: a permit signed by an account with no code still sets an allowance at the block, and at block 26,412,455 the market moved 126.3 PT into the yield token, which burned it.
- Ruled out: the other 51 addresses that run this code: their state is their own and each is a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
