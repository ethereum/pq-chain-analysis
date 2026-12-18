---
id: uslt-fc2cd86f-signed-shortcut-lost
format: 2
title: USLT permit stops for an account that takes real code; approve keeps working
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  name: USLT
  code: verified
  code_url: https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code
  copies: 4
  family: 522abd577a5394709cbd427a0f8c51af
  upgradeable: 'no'
  admin: '0x00fb9dca372c5b74dd8a19a947aade35273693c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell future holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-builtin
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all gas
  for:
  - what
- id: supply
  call: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  fn: symbol()(string)
  is: USLT
  says: the token's symbol is USLT
  for:
  - what
- id: mint-role
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: contracts/USLT.sol
  line: 26
  has: function mint(address to, uint256 amount) external onlyRole(CONTROLLER_ROLE) {
  says: minting needs the minting role
  for:
  - what
- id: grant-role
  source: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  file: contracts/SingleAdminAccessControl.sol
  line: 41
  has: function grantRole(bytes32 role, address account) public override onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin role can grant a role
  for:
  - what
- id: admin-role
  call: '0xfc2cd86ff00ebed8799eed86ddea97145d8d473f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00fb9dca372c5b74dd8a19a947aade35273693c7'
  is: true
  says: the admin account holds the admin role at the block
  for:
  - what
- id: admin-alive
  nonce: '0x00fb9dca372c5b74dd8a19a947aade35273693c7'
  min: 1
  says: the admin account has sent transactions by the block
  for:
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
- who: r-0xfc2cd86f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USLT: its OZ-v4.9 permit recovers the holder with ECDSA and never asks the holder''s account
    (no ERC-1271 selector in the 10,326-byte code, one ecrecover site), so a holder whose account takes real code
    loses permit while a direct approve keeps working; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice. Dormant, not closed: totalSupply reads 0 at the block,
    so no one holds USLT today, and the live plain-key admin (57 transactions, hasRole true) can grant the minting
    role, so the path can come back. The row''s copies lead of 4 could not be re-checked (the study''s tables handed
    to this review hold no record of this code family); the other copies are unnamed and need their own rows if
    in use. No project or label could be established, so the action is addressed to the team on behalf of future
    holders. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md re-ran every check ok at the block and the cited source lines match: permit recovers with ECDSA only, approve is the direct path, supply is 0 with a live admin able to re-mint; no duplicate."
  claims: "c3f8a2dbd029aef4ca940b268af3f42e5775c7b9a76c1da863359b4ed4cb68e7"
related: []
---

## What happens

The USLT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has no supply at the block, and its admin can still grant the minting role.

## Evidence

- [permit](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#readContract) has no supply at the block, so no one holds it.

## Reviewer notes

### Mechanism

USLT is a standalone ERC-20 (not a proxy) with OpenZeppelin v4.9 permit. permit (ERC20Permit.sol lines 49-68) requires block.timestamp <= deadline (line 58), hashes the EIP-712 struct with the holder's stored nonce (line 60) and recovers the signer with ECDSA.recover (line 64), which calls the ecrecover builtin directly (ECDSA.sol line 139) with all gas forwarded; the recovered address must equal the holder named in the call (line 65) before the allowance is set (line 67). It never asks the holder's account: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code. Under EIP-8151 a recovery against an account with real code returns no address, so permit reverts for such a holder; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 136-140) sets the caller's own allowance with no signature, so the same act stays open by a direct call. permit is the only function here that recovers a signature: mint (USLT.sol line 26) needs the minting role, rescueTokens (line 30) the admin role, and the inherited token functions take none. At block 26,438,999 totalSupply() is 0, so no one holds USLT and no holder can lose permit today. The token is not closed for good: the admin 0x00fb9dca372c5b74dd8a19a947aade35273693c7 (owner(), holding the admin role, 57 transactions sent by the block) can grantRole (SingleAdminAccessControl.sol line 41) the minting role, and mint starts the supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the ECDSA-recovered address with the holder (ERC20Permit.sol line 65), and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: permit calls the ecrecover builtin directly (ECDSA.sol line 139), which forwards all gas; nothing fails here without a holder migrating.
- Ruled out: a signature rechecked later on chain: permit checks and uses the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: a direct path missing: approve sets the caller's own allowance with no signature (ERC20.sol lines 136-140), so the act stays open to a holder with code.
- Ruled out: the address not being in use: this is the token contract itself, initialized with name, symbol and an admin; no supply at the block, but the live admin can grant the minting role, so the path is not closed for good.
- Ruled out: a sender-gas-limit failure beside this notice: permit fixes no gas amount and no replay is listed for this address.
- Ruled out: other copies: the row counts 3 more addresses running this code; this card reads this address alone, and copies are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
