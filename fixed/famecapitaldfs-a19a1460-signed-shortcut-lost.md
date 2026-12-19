---
id: famecapitaldfs-a19a1460-signed-shortcut-lost
format: 2
title: FameCapitalDFS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa19a146038865c682352cea3dc29722ff284765d'
  name: FameCapitalDFS
  code: verified
  code_url: https://etherscan.io/address/0xa19a146038865c682352cea3dc29722ff284765d#code
  copies: 4
  family: cd2bae369f7d6417b41cf0ffc0bff5fd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-body
  source: '0xa19a146038865c682352cea3dc29722ff284765d'
  file: '@openzeppelin/contracts@4.1.0/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 40
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and sets the holder's allowance when it matches
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xa19a146038865c682352cea3dc29722ff284765d'
  file: '@openzeppelin/contracts@4.1.0/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 57
  - 60
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa19a146038865c682352cea3dc29722ff284765d'
  file: '@openzeppelin/contracts@4.1.0/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile and must be non-zero
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa19a146038865c682352cea3dc29722ff284765d'
  file: '@openzeppelin/contracts@4.1.0/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 133
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-selector
  selector: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-selector
  selector: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: totalSupply()(uint256)
  is: '31060780000000000000000'
  says: the token has 31,060.78 FCDFS in supply at this address
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: symbol()(string)
  is: FCDFS
  says: the token's symbol is FCDFS
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals
  for:
  - evidence-3
  - what
- id: name
  call: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: name()(string)
  is: FameCapitalDFS
  says: the token's name is FameCapitalDFS
  for:
  - evidence-3
  - what
- id: domain
  call: '0xa19a146038865c682352cea3dc29722ff284765d'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x517480caf519b0c390dfceb48797f34aa6bd3305b4220254993ec4f21192d299'
  says: the domain separator matches the verified source's EIP-712 domain
  for:
  - notes
- id: code
  code: '0xa19a146038865c682352cea3dc29722ff284765d'
  is: contract
  bytes: 15025
  says: the address holds 15,025 bytes of contract code
  for:
  - notes
- id: no-proxy
  storage: '0xa19a146038865c682352cea3dc29722ff284765d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a19a1460, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs the FameCapitalDFS ERC-20 token (symbol FCDFS, 31,060.78 FCDFS in supply at
    the block): permit recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 selector
    in the runtime code; approve sets the caller''s own allowance by a direct call. A holder whose account takes
    real code loses permit; an EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced). The fix is a notice: use approve directly once the account takes real code. The refuter agreed
    without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts directly, and the token has 31,060.78 FCDFS in supply."
  claims: "708dfe65aa3cf99b868fdc170b760e8ae3cdaa2f54ca097569340a732921088b"
related: []
---

## What happens

FameCapitalDFS sets an allowance when the holder calls approve or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The token has 31,060.78 FCDFS in supply at this address.

## Evidence

- [permit](https://etherscan.io/address/0xa19a146038865c682352cea3dc29722ff284765d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa19a146038865c682352cea3dc29722ff284765d#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xa19a146038865c682352cea3dc29722ff284765d#readContract) has 31,060.78 FCDFS in supply.

## Reviewer notes

### Mechanism

FameCapitalDFS is an OpenZeppelin 4.1.0 ERC20 with ERC20Permit, ERC20Burnable, ERC20Snapshot and AccessControl, and is not a proxy. permit (draft-ERC20Permit.sol lines 40-61) checks the deadline, hashes the EIP-712 permit with the holder's current nonce, calls ECDSA.recover (ECDSA.sol lines 65-83), which runs the ecrecover precompile (line 79) and reverts if it returns zero (line 80), requires the recovered signer to equal the owner argument (line 58), and calls _approve(owner, spender, value) (line 60). There is no ERC-1271 branch: the runtime code holds neither isValidSignature selector. approve (ERC20.sol lines 130-133) calls _approve(_msgSender(), spender, amount) with no signature, so a holder whose account takes real code sets the same allowance directly; an EIP-7702 delegation still recovers. The runtime selectors, the EIP-712 domain separator (name FameCapitalDFS, version 1, chain 1, this address) and name and symbol match the verified source. At block 26,438,999 the token has 31,060.78 FCDFS in supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code holds neither isValidSignature selector and permit has no branch for one (draft-ERC20Permit.sol lines 40-61).
- Ruled out: a fixed or capped gas amount on the way to ecrecover: ECDSA.recover calls the precompile with all remaining gas (ECDSA.sol line 79); there is no assembly gas cap.
- Ruled out: an idle or unused copy: this address is not a proxy; its runtime code answers name, symbol and totalSupply, and 31,060.78 FCDFS exist at this address; other addresses running the same code are separate rows.
- Ruled out: another signed path: the contract source defines only snapshot and mint beyond the inherited ERC20, snapshot and AccessControl functions; permit is the only function that recovers a signature.
- Ruled out: the old LOW rating: a migration notice is INFORMATIONAL under the study's rule.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
