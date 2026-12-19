---
id: contract-326bf896-signed-shortcut-lost
format: 2
title: WOWSTR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  code: bytecode
  code_url: https://etherscan.io/address/0x326bf896c5f4fb7a03d90caed96001a6da8ef603#code
  proxy_of: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  copies: 2
  family: 3401ec14da7f476ff973f9fa81dfc685
  upgradeable: 'yes'
  admin: '0xbfd9b3acf9c3b102745dadad7fd90d622bb18550'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  says: the proxy runs the implementation at 0xdd6b3fcf
  for:
  - what
- id: symbol
  call: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  fn: symbol()(string)
  is: WOWSTR
  says: the token's symbol is WOWSTR
  for:
  - what
- id: name
  call: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  fn: name()(string)
  is: WowStrategy
  says: the token's name is WowStrategy
  for:
  - what
- id: supply
  call: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  has: 60208060805f60015afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  has: 60015afa90843d510361352e57
  says: the returned address is compared with the holder (RETURNDATASIZE MLOAD SUB, then a jump to the InvalidPermit
    revert)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  has: 5b63ddafbaef5f526004601cfd
  says: the mismatch branch reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit2
  call: '0x326bf896c5f4fb7a03d90caed96001a6da8ef603'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: Permit2 holds an infinite allowance for any holder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-326bf896, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: WowStrategy''s permit is ECDSA-only, and approve still works by direct
    call. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit staticcalls precompile 1 and reverts InvalidPermit on mismatch, no ERC-1271 selector; approve present; owner is an EOA (nonce 14) and upgradeToAndCall exists"
  claims: "3aa0b3895690ade0a5bd98d799516f8de323b14d72c05838f8ac74fc0699cca1"
related: []
---

## What happens

The WowStrategy token (WOWSTR) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdd6b3fcf4f14708bef17c7a12f2a3b85ab4d2b49#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation built on Solady's ERC20. permit builds the EIP-712 digest with the Permit typehash, calls the ecrecover precompile with all remaining gas, and compares the returned word with the holder; on mismatch it reverts with InvalidPermit (0xddafbaef), otherwise it bumps the nonce and stores the allowance (seed 0x7f5e9f20). Under EIP-8151 the precompile returns nothing for an account with real code, so the compare fails and permit reverts; a delegated account still recovers. approve sets the caller's own allowance with no signature. The recovery forwards all gas, so no fixed gas amount breaks. The owner (an EOA, nonce 14) can upgrade through upgradeToAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS directly (bytes 60208060805f60015afa).
- Ruled out: a second signed path: Permit2 holds an infinite allowance on this token (allowance of any holder to Permit2 reads max), so holders can also authorise through Permit2's own signature scheme.
- Ruled out: an unused address: the token has a supply of 1e27 base units and 14 transactions called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
