---
id: zstable-4678f24c-signed-shortcut-lost
format: 2
title: ZStable (t7USD) holders whose accounts take real code lose permit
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
  address: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  name: ZStable
  project: dollarize-fun
  code: verified
  code_url: https://etherscan.io/address/0x4678f24cf99d34380716b7854e43f8078f76a7c1#code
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
- id: impl-slot
  storage: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the EIP-1967 implementation slot at this address is empty: no proxy points elsewhere'
  for:
  - notes
- id: token-code
  code: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  is: contract
  bytes: 3190
  says: the token's 3,190-byte contract code runs at this address itself
  for:
  - notes
- id: permit-fn
  selector: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named by the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
- id: vault-only
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: src/ZStable.sol
  lines:
  - 34
  - 39
  has: external onlyVault
  says: mint and burn are reserved to the Vault
  for:
  - what
- id: vault-immutable
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: src/ZStable.sol
  lines:
  - 20
  - 30
  has: address public immutable vault;
  says: the Vault is an immutable set once in the constructor
  for:
  - what
- id: vault
  call: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: vault()(address)
  is: '0xaa05b1810b7d8b819d185510df1040bcefe606d0'
  says: the Vault that can mint and burn, fixed in the token
  for:
  - what
- id: stable
  call: '0xaa05b1810b7d8b819d185510df1040bcefe606d0'
  fn: stable()(address)
  is: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  says: 'the Vault reads this token as its stable: the two run together'
  for:
  - notes
- id: supply
  call: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: totalSupply()(uint256)
  is: 2240012
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: symbol
  call: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: symbol()(string)
  is: t7USD
  says: the token's symbol is t7USD
  for:
  - what
- id: token-name
  call: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  fn: name()(string)
  is: Testbench v7 USD
  says: the token's name on chain is Testbench v7 USD
  for:
  - notes
- id: no-pause
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: src/ZStable.sol
  line: 9
  has: Sin owner, sin proxy, sin pausas
  says: the source declares no owner, no proxy and no pauses
  for:
  - notes
- id: team
  source: '0x4678f24cf99d34380716b7854e43f8078f76a7c1'
  file: src/ZStable.sol
  line: 7
  has: dollarize.fun
  says: the verified source names the dollarize.fun project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4678f24c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: t7USD (ZStable, verified solmate ERC20 with EIP-2612 permit) is not a proxy and is a testbench: supply
    2.24 tokens, address holds 0. The card''s shape holds: permit recovers with ecrecover and requires equality
    with the named owner, no ERC-1271 selector (1626ba7e or 20c13b0b) in the 3,190-byte runtime, so a holder whose
    account takes real code loses permit while signature-free approve survives; PQ-19 migration notice at INFORMATIONAL.
    Fix: dollarize.fun warns holders that permit stops when their account takes real code and direct approve does
    not; token immutable, no owner. Project dollarize-fun from the source comment only; refuter agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the EIP-1967 slot is empty and the 3,190-byte verified ZStable code runs at the address itself (the row's original proxy claim corrected), permit recovers with ecrecover and requires the non-zero recovery to equal the owner argument with neither ERC-1271 selector present, approve writes the caller's allowance signature-free, and mint/burn are reserved to the immutable Vault that reads this token as its stable. PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "d359d849d976817b4af859807cf081e5d3e9828ce99fa23423b43d9a7179b1f0"
related: []
---

## What happens

The ZStable token (t7USD) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Only the Vault fixed in the token can mint or burn it. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4678f24cf99d34380716b7854e43f8078f76a7c1#code) recovers the signer with ECDSA and requires it to equal the holder named by the call; the code holds no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4678f24cf99d34380716b7854e43f8078f76a7c1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) builds the EIP-2612 digest and recovers the signer on line 130; the recovered address must be non-zero and equal the owner argument (line 154) before the allowance is set (line 156). approve (line 68) sets the caller's own allowance (line 69). ZStable adds only mint and burn, both reserved to the immutable vault set once in the constructor (src/ZStable.sol, lines 20 and 30); that Vault reads the token as its stable. Nothing on the permit path calls the holder's account, and neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account that takes real code, so the equality check fails and the permit reverts; an account with an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code (checks no-1271, no-1271-legacy) and permit has no branch that calls the holder's account (lines 116-157).
- Ruled out: another signed function left out of this card: the only ecrecover in the verified source is the one inside permit (line 130); ZStable itself adds only mint and burn.
- Ruled out: an unused copy: totalSupply() at this address is 2,240,012 base units (2.24 at 6 decimals) and its Vault reads the token as its stable (checks supply, stable, token-name): a small test bench, in use.
- Ruled out: a proxy whose slot would name an implementation settled elsewhere: the EIP-1967 implementation slot at this address is empty (check impl-slot) and the verified token code runs at this address itself (check token-code), as the source declares (check no-pause). The proxy lead that added this row does not hold.
- Ruled out: a failure under the change with nobody migrating: permit passes the precompile all remaining gas (the plain ecrecover call of line 130, no fixed amount), so only accounts that take real code lose it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
