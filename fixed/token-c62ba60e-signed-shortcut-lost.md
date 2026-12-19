---
id: token-c62ba60e-signed-shortcut-lost
format: 2
title: BABEL holders whose accounts take real code lose permit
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
  address: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead'
  fn: symbol()(string)
  is: BABEL
  says: the token's symbol is BABEL
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c62ba60e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BABEL carries an EIP-2612 permit: permit (ERC20.sol lines 116-160) hashes the Permit struct with
    the owner nonce, recovers with ecrecover (line 130) and requires the recovered address to equal the owner (line
    154), then writes the allowance; approve (line 69) sets the same allowance from msg.sender. PQ-19, INFORMATIONAL
    (the row was LOW): a holder whose account takes real code loses permit, and approve keeps working, so nothing
    is locked. The refuter agreed: a real permit for its own key ran at the block, the same signature under another
    owner reverted INVALID_SIGNER, a direct approve returned true, and the code has no ERC-1271 selector.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the owner argument (ERC20.sol:130,154), approve is direct, and a real permit ran at the block."
  claims: "8d6b38e026457ea1db3c1c71b499cd44d4b6e07e9ac6bae666d884b2e24cbcde"
related: []
---

## What happens

The BABEL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc62ba60e6d263f9a626fc8d78ea1d3d131a51ead#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (_/_/lib/v4-core/lib/solmate/src/tokens/ERC20.sol, line 116) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (_/_/lib/v4-core/lib/solmate/src/tokens/ERC20.sol, line 68) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: In use: this address is the token contract, and the reader read its supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
