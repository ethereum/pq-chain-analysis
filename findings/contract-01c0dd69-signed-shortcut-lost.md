---
id: contract-01c0dd69-signed-shortcut-lost
format: 2
title: Really Mad (RM) holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve stays a direct call, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03'
  name: "ERC20T"
  code: verified
  code_url: https://etherscan.io/address/0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03#code
  copies: 49
  family: f97034b79d01b90eb8ae90bd70eaf07a
  upgradeable: 'no'
  admin: '0xd8dd11f5feb511e72984c0c23450a677bda66045'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve by direct call still
  works.
evidence_level: source
checks:
- id: clone
  bytecode: '0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03'
  has: 363d3d373d3d3d363d732df7dcf4d19a7924e00ae96629cc1d1261670eee5af43d82803e903d91602b57fd5bf3
  says: a clone stub that delegates every call to the ERC20T implementation; the target is fixed in the code
  for:
  - upgradeable
  - what
- id: owner
  call: '0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03'
  fn: owner()(address)
  is: '0xd8dd11f5feb511e72984c0c23450a677bda66045'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0xd8dd11f5feb511e72984c0c23450a677bda66045'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: pm-balance
  call: '0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '900000000000000000000000000'
  says: 'the Uniswap v4 PoolManager holds 9e26 of the token: it has launched'
  for:
  - notes
- id: name
  call: '0x01c0dd693e6f68e4dcde159110e4fa200ab0ed03'
  fn: name()(string)
  is: Really Mad
  says: the token is initialized and named Really Mad
  for:
  - what
- id: permit-src
  source: '0x2df7dcf4d19a7924e00ae96629cc1d1261670eee'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x2df7dcf4d19a7924e00ae96629cc1d1261670eee'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call; an empty result fails this
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x2df7dcf4d19a7924e00ae96629cc1d1261670eee'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets an allowance by direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-01c0dd69, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Really Mad (RM), an initialized, launched clone of ERC20T (implementation 0x2df7dcf4...0eee,
    fixed target, no upgrade function): Solady permit calls ecrecover with all remaining gas, with no ERC-1271 or
    code-size branch, beside an unrestricted direct approve. Re-rated LOW to INFORMATIONAL, PQ-19: only a holder
    whose account takes real code loses permit. proxy_of left out (no call or storage read returns the implementation);
    ERC20T''s transfer hook already blocks wallet-to-wallet transfers for any account with code, so the card does
    not claim transfer stays open. 0 ETH; whose empty. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed clone of ERC20T; Solady permit (ERC20.sol 448, 454) has no 1271 branch; approve (line 186) direct; named Really Mad, launched"
  claims: "c83bab6ab721b892c3cc271ac17f335579ce2cd7f9c63bf28ee7b7512861efd7"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's precompile recovery bound to the owner argument and the signature-free approve are read in the verified source; the token is live at the block"
  claims: "9168376b08e2e11c65148033b3adafe1b278399fa926e26d1ffbde1d5875267e"
related: []
---

## What happens

The Really Mad (RM) token runs the ERC20T code as a fixed clone, and its permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code stops recovering, so permit reverts; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x2df7dcf4d19a7924e00ae96629cc1d1261670eee) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- [approve](https://repo.sourcify.dev/1/0x2df7dcf4d19a7924e00ae96629cc1d1261670eee) sets the same allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is a 145-byte clone: Solady's 45-byte delegate stub naming ERC20T 0x2df7dcf4d19a7924e00ae96629cc1d1261670eee, followed by five packed addresses (hook, quote token, PoolManager, position manager, Permit2). The target is fixed in its code, so nothing can upgrade it. ERC20T inherits Solady's ERC20. permit (ERC20.sol line 389) builds the EIP-712 digest, calls the precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner argument (line 454); there is no ERC-1271 branch. approve (line 186) sets the same allowance by a direct call, and ERC20T sets _givePermit2InfiniteAllowance to false, so approve has no Permit2 restriction. At the block the token is initialized (name Really Mad, 1e27 supply), its owner 0xd8dd11f5feb511e72984c0c23450a677bda66045 is an account without code holding 1e26, and the Uniswap v4 PoolManager holds 9e26, so the token has launched.

### Checks

- Header facts: this address alone, at block 26,438,999; 49 addresses run this code.
- Ruled out: A break with nobody migrating: permit forwards all gas to the precompile (ERC20.sol line 448), so no fixed gas amount.
- Ruled out: A stored signer: permit compares the recovered address with the owner named in the call (line 454), not a stored key.
- Ruled out: Wallet-to-wallet transfers by holders with any code (a 7702 delegation included) already revert today in ERC20T's transfer hook (ERC20T.sol line 468): this is not an EIP-8151 effect, so the card does not say transfer stays open; trades through the PoolManager take another branch (line 448).
- Ruled out: Other clones of the same implementation (the family counts 49 addresses, among them 0xcce0416949282a3c9d0865aabb10cf18ca7f6f18 with its own card) are not this card's subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
