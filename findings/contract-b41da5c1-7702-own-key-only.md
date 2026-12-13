---
id: contract-b41da5c1-7702-own-key-only
format: 2
title: Signed-batch account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb41da5c1f450997c6979ec606925e823ec646a2c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb41da5c1f450997c6979ec606925e823ec646a2c#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 99
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: "0xb41da5c1f450997c6979ec606925e823ec646a2c"
  is: delegation
  target: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  says: the account's code is an EIP-7702 delegation to 0x8c0b...32fe
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: impl
  code: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  is: contract
  bytes: 4763
  says: the delegate is a 4,763-byte contract
  for:
  - what
- id: nonce
  nonce: "0xb41da5c1f450997c6979ec606925e823ec646a2c"
  is: 1
  says: the account has sent 1 transaction
  for:
  - whose
  - evidence-2
- id: batch
  selector: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  fn: executeBatch((address,uint256,bytes)[])
  says: the delegate has an executeBatch function
  for:
  - what
  - notes
- id: prec
  bytecode: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  has: 5f6001888386866040515f81526020016040526040516106ab949392919061108b565b6020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the 0x01 precompile with all gas
  for:
  - evidence-1
  - notes
- id: own
  bytecode: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610358576040517f8baa579f
  says: the signed batch reverts (0x8baa579f) unless the recovered address equals the account's own address
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self
  bytecode: "0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe"
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461019d57
  says: execute and executeBatch revert (0x82b42900) unless the caller is the account itself
  for:
  - what
  - evidence-1
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate's signed batch reverts unless the recovered signer is ADDRESS and its other entries need CALLER == ADDRESS (checks own, self); the account delegates to it"
  claims: "bc9ea7f5b99c37fe61aafb22d20f62b7be636605a8a30f88b5d5feda1a3fc934"
related: []
---

## What happens

It runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayed batch needs a signature that recovers to the account itself; direct batches need the account to call itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe#code) runs a signed batch only when the recovered signer equals the account's own address, and its other batch entries only on the account's own call.
- The [account](https://etherscan.io/address/0xb41da5c1f450997c6979ec606925e823ec646a2c) delegates to this logic and has sent 1 transaction; it holds $99 in priced tokens.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to unverified logic 0x8c0b...32fe (4,763 bytes). Its dispatcher has executeBatch((address,uint256,bytes)[]) 0x34fcd5be and execute(address,uint256,bytes) 0xb61d27f6, both requiring CALLER == ADDRESS (revert 0x82b42900); nonces(address) 0x7ecebe00; digestFor 0x9943fb6d; and 0xd570ea2f, which takes calls, a nonce and a 65-byte low-s signature, checks the nonce, recovers the signer of the digest through the 0x01 precompile with all gas and requires it to equal ADDRESS (revert 0x8baa579f) before running the calls. There is no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xb41da5c1f450997c6979ec606925e823ec646a2c: not verified
- Sourcify/Blockscout for 0x8c0b49dc264fd97772de31d0ec5849bc5dd932fe: not verified
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $99
- Ruled out: another key or owner: the only comparison after the recovery is with ADDRESS, and the code holds no other address.
- Ruled out: breaks-by-itself: the recovery forwards all gas.
- Accounts: XATU code diffs from block 26,438,999 to 26,590,000 show this one account delegating to 0x8c0b...32fe at the block (the delegate is a post-snapshot row of #465).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
