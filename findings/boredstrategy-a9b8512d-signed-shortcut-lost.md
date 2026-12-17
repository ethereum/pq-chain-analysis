---
id: boredstrategy-a9b8512d-signed-shortcut-lost
format: 2
title: BoredStrategy holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell BoredStrategy holders whose accounts will take real code to set allowances with approve; permit stops
  working for them.
evidence_level: source
checks:
- id: name
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: name()(string)
  is: BoredStrategy
  says: the contract answers the token name BoredStrategy at the block
  for:
  - what
- id: permit-fn
  selector: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: permit-recover
  source: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  file: BoredStrategy.sol
  line: 3048
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  file: BoredStrategy.sol
  lines:
  - 3054
  - 3056
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  file: BoredStrategy.sol
  lines:
  - 2808
  - 2811
  has: mstore(0x00, caller())
  says: approve stores an allowance for the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-call
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xe8d9d7c69a4f446bbfc2d738bd7ad466fb79d3c8251355ccdc7947fc48981713'
  - '0x58016f121114b42a3f4caf0b90ef0d6f888435b1e0c2959830f4235f707830ac'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a valid permit signed by the named holder is accepted at the block
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: total-supply
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has 1,000,000,000 tokens in supply at the block
  for:
  - evidence-3
- id: balance-self
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  is: '1000000000000000000000000000'
  says: all of the supply is held at this address at the block
  for:
  - evidence-3
- id: owner
  call: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  fn: owner()(address)
  is: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
  says: owner() returns 0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f at the block
  for:
  - notes
- id: mint-ctor
  source: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  file: BoredStrategy.sol
  line: 3662
  has: _mint(address(this), MAX_SUPPLY);
  says: the constructor mints the whole supply to this address
  for:
  - notes
- id: isvalid-policy
  source: '0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f'
  file: BoredStrategy.sol
  lines:
  - 4176
  - 4208
  has: function isValidSignature(bytes32 hash, bytes memory /*signature*/)
  says: the contract's own EIP-1271 answer reads a stored Seaport order policy and ignores the signature
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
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
- who: r-a9b8512d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BoredStrategy (ERC-20 token, owner 0xcf097b9f...) inherits Solady ERC20 permit: permit recovers the
    holder with ecrecover and reverts unless it equals the owner named in the call, while approve sets the caller''s
    own allowance directly; under EIP-8151 permit stops for holders whose accounts take real code (an EIP-7702 delegation
    keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing is locked, the contract holds $0. At the block
    all 1,000,000,000 supply is held at the contract itself, so no external holder exists yet; the token is initialized
    with a live owner and not a proxy. permit forwards all gas, neither ERC-1271 selector is used by permit (the
    contract''s own isValidSignature answers Seaport order policies), and valid permit and approve calls succeed.
    Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BoredStrategy inherits Solady permit: ecrecover must equal the named owner, approve is a direct twin, no ERC-1271 permit branch; the token is initialized and live."
  claims: "c50e83d2c6fd1262cdd26a5c069e6cf76959852e39bfb101f691ba4808643e42"
related: []
---

## What happens

The BoredStrategy token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f#code) recovers the holder with ecrecover and reverts unless the recovered address equals the holder named in the call.
- [approve](https://etherscan.io/address/0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xa9b8512daeff82552fd3f8b302cd1abc25f2f01f#readContract) has 1,000,000,000 tokens in supply at the block, all held at this address.

## Reviewer notes

### Mechanism

BoredStrategy inherits Solady's ERC20, which defines permit and approve; BoredStrategy overrides neither. permit (BoredStrategy.sol, lines 2989-3069) hashes the EIP-712 permit from owner, spender, value, nonce and deadline, calls the ecrecover precompile at address 1 with staticcall(gas(), ...) (line 3048), and reverts InvalidPermit unless the result equals the owner named in the call (lines 3054-3056); it then stores the allowance (lines 3060-3063). It has no ERC-1271 branch. approve (lines 2794-2816) writes the allowance of caller() (line 2810) with no signature; both enforce the fixed infinity allowance for Permit2 (lines 2998-3007, 2795-2804). Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The contract's own isValidSignature (lines 4176-4208) answers only stored Seaport order policies and does not verify holder signatures. At block 26,438,999 the token has 1,000,000,000 supply, all at this address, and owner() is 0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit (lines 2989-3069) calls only the ecrecover precompile (line 3048) and compares the result with owner (lines 3054-3056); the contract's isValidSignature (lines 4176-4208) only answers owner-approved Seaport order policies and permit does not call it.
- Ruled out: a fixed gas amount on the recovery: permit calls the precompile with staticcall(gas(), ...) (line 3048), forwarding all remaining gas; no 3,000-gas call.
- Ruled out: a different root issue: the recovered address is the holder named in the call, not a stored signer or the caller; permit checks it against owner, and a direct approve sets the same allowance, so this is the signed-shortcut notice.
- Ruled out: an unused implementation: not a proxy (no DELEGATECALL, EIP-1967 slots empty), the constructor set the owner and minted the supply at this address (lines 3661-3662); totalSupply() and balanceOf(this) are 1,000,000,000, and a valid permit call is accepted at the block.
- Ruled out: not-affected with no external holder: the contract itself holds the whole supply (balanceOf(this) equals totalSupply), but it is the deployed, initialized token with a live owner and permit is open; an address that holds nothing and that nothing called is filed like any other, so the notice stands.
- Ruled out: a second signed path: the only recovery in the contract's functions is permit's call to precompile 1 (line 3048); the ECDSA library (lines 1135-1170) is unused, and isValidSignature ignores the signature argument.
- Ruled out: a sender gas limit or replay: the dossier's scan and use leads are empty and no transaction is cited; this card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
