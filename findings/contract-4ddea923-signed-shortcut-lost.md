---
id: contract-4ddea923-signed-shortcut-lost
format: 2
title: WrappedEpic holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc#code
  proxy_of: '0x515a46ad796dc5eca687670b4afee16a3f87fe88'
  copies: 2
  family: aff910598bb7312e96c9dacad364fa90
  upgradeable: 'yes'
  admin: '0x274000fca45510d04c7c2bb3eece07408bfa466c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to approve spenders with a direct call instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  fn: name()(string)
  is: WrappedEpic
  says: the token at this address is named WrappedEpic
  for:
  - what
- id: permit
  selector: '0x515a46ad796dc5eca687670b4afee16a3f87fe88'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has permit
  for:
  - what
- id: approve
  selector: '0x515a46ad796dc5eca687670b4afee16a3f87fe88'
  fn: approve(address,uint256)
  says: the code behind the proxy has a direct approve
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x515a46ad796dc5eca687670b4afee16a3f87fe88'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x515a46ad796dc5eca687670b4afee16a3f87fe88'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e46'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner when it is not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  fn: totalSupply()(uint256)
  is: 349290435972
  says: 3,492.9 WEPIC are in circulation
  for:
  - whose
- id: self-balance
  call: '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ddea923788c11e6fcab7bf4f8bcbbe3779c97fc'
  is: 0
  says: 'the token contract holds none of its own tokens: the supply is the holders'''
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ddea923, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedEpic proxy (unverified implementation 0x515a): permit accepts only an ECDSA signature
    from the holder (ERC2612InvalidSigner otherwise), no ERC-1271 path; approve works directly, even from an account
    with code. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed by
    supply and holdings. Refuter agreed. Candidate on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "87e0c2109b2499c6b1d072ab0270aaefb01c0a449c25adeb2dc5043aed2b11bf"
related: []
---

## What happens

WrappedEpic (WEPIC) is an upgradeable token whose permit sets an allowance when the holder signs with ECDSA. A holder whose account takes real code can no longer approve by signature; it can still call approve directly. An EIP-7702 delegation keeps working.

## Evidence

- The token's [code](https://etherscan.io/address/0x515a46ad796dc5eca687670b4afee16a3f87fe88#code) recovers the permit signer with ECDSA, reverts unless it is the holder, and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0x515a...fe88: an OpenZeppelin-style ERC-20 with ERC20Permit, Pausable, Ownable and UUPS upgrade (selectors d505accf, 095ea7b3, 4f1ef286). permit recovers the signer with the ecrecover precompile (one STATICCALL to address 1 at offset 0x1b8a, forwarding all gas) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address differs from the owner argument; a call at the block with a dummy signature returns exactly that revert. The code holds no ERC-1271 selector, so an owner whose account has real code cannot sign a permit after EIP-8151. approve stays open as a direct call. The proxy holds no WEPIC of its own; the supply sits with holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile passes GAS, all remaining gas.
- Ruled out: another signed path: the implementation has one call to the precompile, reached by permit (the dummy-signature call reverts with ERC2612InvalidSigner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
