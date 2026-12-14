---
id: zstable-b2ea986a-signed-shortcut-lost
format: 2
title: USDZEUS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed shortcut, and only by moving its own account to real code; direct
  approve stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  name: ZStable
  project: dollarize-fun
  code: verified
  code_url: https://etherscan.io/address/0xb2ea986a6f46299611964e105a24d0892fff0b4d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: slot-empty
  storage: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no implementation behind this address'
  for:
  - evidence-2
- id: code-token
  code: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  is: contract
  bytes: 3190
  says: contract code of 3,190 bytes runs here, the token's own verified code (not a delegation)
  for:
  - evidence-2
- id: permit-fn
  selector: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-ecrecover
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the approver with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner, "INVALID_SIGNER"
  says: the recovered address must equal the holder argument before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
- id: erc1271-final
  bytecode: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: erc1271-legacy
  bytecode: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: vault-immutable
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: src/ZStable.sol
  line: 20
  has: address public immutable vault;
  says: the vault address is immutable, set once in the constructor
  for:
  - what
- id: vault-only
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: src/ZStable.sol
  lines:
  - 22
  - 25
  has: revert OnlyVault()
  says: the onlyVault guard passes only for the fixed vault
  for:
  - what
- id: mint-burn
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: src/ZStable.sol
  lines:
  - 34
  - 41
  has: function burn(address from, uint256 amount) external onlyVault
  says: the vault-only mint and burn are the functions ZStable adds over the ERC20
  for:
  - what
- id: vault-set
  call: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  fn: vault()(address)
  is: '0x773f254aade425c1c74632de1c439b0454cf31e3'
  says: 'the vault is set at the block: 0x773f254aade425c1c74632de1c439b0454cf31e3'
  for:
  - what
- id: supply
  call: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  fn: totalSupply()(uint256)
  is: 1315269164
  says: the token has a supply of 1,315,269,164 base units at the block
  for:
  - evidence-2
  - what
- id: held-vault
  call: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x773f254aade425c1c74632de1c439b0454cf31e3'
  is: 0
  says: the vault holds none of the token
  for:
  - evidence-2
  - what
- id: team
  source: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  file: src/ZStable.sol
  line: 7
  has: dollarize.fun
  says: the token's own verified source names the dollarize.fun project
  for:
  - project
- id: vault-stable
  call: '0x773f254aade425c1c74632de1c439b0454cf31e3'
  fn: stable()(address)
  is: '0xb2ea986a6f46299611964e105a24d0892fff0b4d'
  says: the vault's stable() names this token
  for:
  - notes
- id: vault-usdc
  call: '0x773f254aade425c1c74632de1c439b0454cf31e3'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's usdc() names mainnet USDC
  for:
  - notes
- id: vault-usdc-empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x773f254aade425c1c74632de1c439b0454cf31e3'
  is: 0
  says: the vault held no USDC at the block
  for:
  - notes
- id: vault-permit-absent
  bytecode: '0x773f254aade425c1c74632de1c439b0454cf31e3'
  has: d505accf
  absent: true
  says: 'the vault''s code holds no permit selector: it consumes no permit signatures'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2ea986a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDZEUS (ZStable solmate ERC20, verified source, not a proxy, no owner or pause) sets allowances
    by EIP-2612 permit that recovers with ECDSA and reverts INVALID_SIGNER otherwise, no ERC-1271 selector in the
    code, so under EIP-8151 a holder whose account takes real code loses permit while direct approve survives; nothing
    locks, PQ-19 migration notice at INFORMATIONAL. The address holds 0: the 1.3 billion supply sits with holders,
    and the linked vault held no USDC, so the draft''s earlier vault-holds-value framing was corrected. Fix: tell
    holders that permit stops when their account takes real code, approve does not. Refuter agreed (permit live,
    dummy call reverted INVALID_SIGNER).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the EIP-1967 slot is empty and the verified ZStable code runs at the address itself (the row's proxy claim corrected), permit recovers with ecrecover and requires the non-zero recovery to equal the owner argument with no ERC-1271 branch, approve writes allowance[msg.sender][spender] directly, mint/burn sit behind onlyVault on the immutable vault, and the vault's stable() names this token with no USDC held. PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "65b7fc2464c7cc972a820dcdbdaf7d87a253b73813fb08df4dd63649e41c61fd"
related: []
---

## What happens

USDZEUS is a stablecoin its fixed vault alone mints and burns; its supply sits outside the vault. A holder approves by EIP-2612 permit, which recovers the approver by ECDSA, or by a direct approve. A holder whose account takes real code loses permit, keeps approve; a 7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xb2ea986a6f46299611964e105a24d0892fff0b4d#code) in the verified source recovers the approver with ECDSA and requires it to equal the holder.
- [The token](https://etherscan.io/address/0xb2ea986a6f46299611964e105a24d0892fff0b4d#code) runs at this address itself: its EIP-1967 slot is empty, and its supply sits outside its vault.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, lines 116-160) builds the EIP-2612 digest from this token's DOMAIN_SEPARATOR, the holder, the spender, the value, the holder's nonce and the deadline, then recovers the signer with ecrecover (line 130). The recovered address must be non-zero and equal the owner argument (line 154) before the allowance is set; there is no ERC-1271 branch. approve (lines 68-74) sets allowance[msg.sender][spender] directly and takes no signature. ZStable itself adds only mint and burn, both behind onlyVault against an immutable vault set in the constructor (src/ZStable.sol, lines 20-41); it has no owner and no pause. The address is not a proxy: its EIP-1967 slot is empty and the verified ZStable code runs here itself, contrary to the row's proxy claim. The vault's stable() names this token and its usdc() names mainnet USDC; the vault held no USDC at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so that holder's permit reverts with INVALID_SIGNER; an EIP-7702 delegation still recovers, and a direct approve never needs a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's proxy claim: the EIP-1967 implementation slot is empty, the code is a 3,190-byte contract (not a delegation), and the address answers as the token itself from verified source
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch
- Ruled out: a second signed function: the only signature recovery in the verified source is permit's; mint and burn check the caller against the fixed vault, not a signature
- Ruled out: the vault consuming permit signatures itself: its code holds no permit selector
- Ruled out: an unused or empty token: totalSupply() is 1,315,269,164 base units at the block, and the vault holds none of it

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
