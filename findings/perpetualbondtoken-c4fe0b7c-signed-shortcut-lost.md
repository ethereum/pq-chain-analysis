---
id: perpetualbondtoken-c4fe0b7c-signed-shortcut-lost
format: 2
title: PerpetualBondToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving their own account to real code, and approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  name: PerpetualBondToken
  project: bonding-finance
  code: verified
  code_url: https://etherscan.io/address/0xc4fe0b7c33c18145f29a6b09831065e3202afafc#code
  copies: 2
  family: 82eeeae8f6a30f35247863e2a4dbccb1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell stETH-D holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondTokenImpl.sol
  line: 119
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover builtin, which forwards all remaining gas
  for:
  - justification
  - what
- id: permit-owner-match
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondTokenImpl.sol
  line: 143
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts unless the recovery is non-zero and equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets-allowance
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondTokenImpl.sol
  line: 145
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the named holder's allowance
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondTokenImpl.sol
  lines:
  - 61
  - 62
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-guard
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondToken.sol
  lines:
  - 25
  - 29
  has: _onlyVault();
  says: mint runs the vault-only guard
  for:
  - what
- id: vault-only-require
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondToken.sol
  lines:
  - 37
  - 39
  has: require(msg.sender == vault, "!vault");
  says: the guard allows only the vault recorded in the token
  for:
  - what
- id: vault-addr
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: vault()(address)
  is: '0x7369de83322f43643ebe4cdedbf75d3b9f85e8fb'
  says: the token's vault, set at construction, is 0x7369DE83322F43643EBE4cdEdbF75d3B9F85e8fB
  for:
  - what
- id: no-1271
  bytecode: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - what
- id: vault-embedded
  bytecode: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  has: 7369de83322f43643ebe4cdedbf75d3b9f85e8fb
  says: the vault's address is embedded in the runtime code as the token's immutable
  for:
  - notes
- id: supply-3
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: totalSupply()(uint256)
  is: 3
  says: the whole supply at the block is 3 base units
  for:
  - evidence-2
  - what
- id: decimals-18
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals, so 3 base units are 0.000000000000000003 tokens
  for:
  - evidence-2
  - what
- id: symbol-check
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: symbol()(string)
  is: stETH-D
  says: the token's symbol at the block is stETH-D
  for:
  - action
  - what
- id: vault-balance-0
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7369de83322f43643ebe4cdedbf75d3b9f85e8fb'
  is: 0
  says: the vault holds none of the supply
  for:
  - evidence-2
  - what
- id: vault-code
  code: '0x7369de83322f43643ebe4cdedbf75d3b9f85e8fb'
  is: contract
  says: the vault's account holds code
  for:
  - notes
- id: vault-impl-slot
  storage: '0x7369de83322f43643ebe4cdedbf75d3b9f85e8fb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the vault has no EIP-1967 implementation: it is not a proxy'
  for:
  - notes
- id: permit-live
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '999999999999999999999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: INVALID_SIGNER
  says: a permit whose recovery is empty reverts INVALID_SIGNER at the block
  for:
  - notes
- id: approve-live
  call: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: approve from a plain address returns true at the block
  for:
  - action
  - what
- id: author-team
  source: '0xc4fe0b7c33c18145f29a6b09831065e3202afafc'
  file: contracts/PerpetualBond/PerpetualBondToken.sol
  line: 9
  has: '@author Bonding Finance'
  says: the verified source names the team Bonding Finance
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c4fe0b7c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PerpetualBondToken (the stETH-D deposit token; nearly dormant: whole supply is 3 base units at 18
    decimals, 0 transactions in 90 days, its only minter the vault 0x7369DE83e8fB holds none but can still mint):
    permit requires ECDSA to recover the holder named in the call with no ERC-1271 branch (3,799-byte code), and
    a fresh key''s valid EIP-712 permit still succeeds at the block; approve works and sets the same allowance.
    Kept as a PQ-19 migration notice, INFORMATIONAL: a holder whose account takes real code loses only permit; the
    address holds nothing. Fix: tell holders permit stops once their account takes real code. No corrections: author
    and refuter agreed; 23 checks re-ran clean. The row''s copies:2 claim is unbacked by the dossier; a copy-hunt
    lead for the lane task. The refuter''s outside observation, recorded: the token''s domain separator was computed
    with the empty name (base constructor ran before name was set), which contradicts nothing the card says.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19 checks re-ran ok; source shows ECDSA-only permit with no ERC-1271 in the 3,799-byte code, approve direct; supply 3 base units, vault-only mint guard, vault holds none \u2014 the refuter's live fresh-key permit succeeded, so only holders taking code lose the path"
  claims: "bb586526dee0aaefc19843dfd224f7a17204ff6b026c839a2684e6b0a6f7060a"
related: []
---

## What happens

This stETH-D deposit token sets an allowance by an ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. Its whole supply is 3 of its smallest units; the vault alone may mint, and it holds none.

## Evidence

- [permit](https://etherscan.io/address/0xc4fe0b7c33c18145f29a6b09831065e3202afafc#code) sets the allowance only when ECDSA recovers the holder named in the call; [approve](https://etherscan.io/address/0xc4fe0b7c33c18145f29a6b09831065e3202afafc#code) sets the caller's own allowance with no signature.
- The [token](https://etherscan.io/address/0xc4fe0b7c33c18145f29a6b09831065e3202afafc#readContract) has 3 of its smallest units in supply at the block; its vault holds none.

## Reviewer notes

### Mechanism

PerpetualBondToken at 0xc4fe0b7c33c18145f29a6b09831065e3202afafc is a Solmate-style ERC20 with EIP-2612 permit, deployed by the vault that uses it: vault is immutable and set to msg.sender in the constructor (PerpetualBondToken.sol lines 14-19), and mint runs a guard that allows only that vault (lines 25-29, with the guard at 37-39). permit (PerpetualBondTokenImpl.sol lines 105-149) checks the deadline, builds the EIP-712 digest with the owner's next nonce (line 132), recovers the signer with the ecrecover builtin, all remaining gas (line 119), requires the recovery to be non-zero and equal to the owner argument (line 143) and sets allowance[owner][spender] = value (line 145). approve (lines 61-67) sets allowance[msg.sender][spender] with no signature. There is no ERC-1271 branch: neither isValidSignature selector is in the runtime code. Under EIP-8151 an owner whose account holds real code recovers nothing, which cannot equal the non-zero owner, so permit reverts INVALID_SIGNER; an EIP-7702 delegation still recovers, and approve is untouched. At block 26,438,999 the supply is 3 base units (18 decimals) and the vault 0x7369DE83322F43643EBE4cdEdbF75d3B9F85e8fB holds code, is not a proxy and holds none of it; the runtime code embeds the vault's address as the token's immutable, a permit whose recovery is empty reverts INVALID_SIGNER and approve from a plain address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only ecrecover with the owner (line 143), and neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: a fixed gas amount on the recovery: permit calls the ecrecover builtin directly (line 119), which forwards all gas, so nothing fails here with nobody migrating.
- Ruled out: a signature rechecked later on chain: permit checks and uses the signature in the same call, so this is a migration notice, not a rated finding.
- Ruled out: another signed path: permit is the only function that recovers a signature; mint and burn are vault-only (mint-guard, vault-only-require) and approve, transfer and transferFrom take no signature.
- Ruled out: an address not in use with the code used only by copies: the row's 90-day count is 0 transactions and the whole supply is 3 base units (supply-3, vault-balance-0), but the vault still holds code (vault-code) and the signed path is live code (permit-live, approve-live), so the path is not closed for good; the second copy of this code is a separate row.
- Ruled out: the vault as a proxy or a replaceable key holder: it has no EIP-1967 implementation (vault-impl-slot), the token is not upgradeable and vault is immutable (line 12), so nobody can reconfigure the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
