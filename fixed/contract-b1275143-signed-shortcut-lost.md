---
id: contract-b1275143-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  code: bytecode
  code_url: https://etherscan.io/address/0xb12751432fdf624acb95b0a2c78885f5c5220930#code
  copies: 8
  family: 49fbbb8cdd077a57e48e44b141c7a4ee
  upgradeable: 'no'
  admin: '0xd90f0c030652dd2d32c90fbbeb39216d530c6ec3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Use a direct approve call instead of permit for any share holder whose account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: name()(string)
  args: []
  is: CherryOn Lighter WETH/USDC
  says: the token is named CherryOn Lighter WETH/USDC, a vault share token
  for:
  - what
- id: sel-permit
  selector: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime
  for:
  - what
- id: permit-typehash
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit type
  for:
  - what
- id: permit-deadline
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 8442116102f057
  says: permit's own guard before the signature is the deadline (TIMESTAMP > deadline reverts)
  for:
  - what
- id: permit-recover
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 82805260015afa15
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: permit-compare
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 5b6001600160a01b03168481036102d957506102d79350610df9565b005b84906325c0072360e11b5f
  says: permit approves only if the recovered address equals the owner argument, else reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 631626ba7e
  absent: true
  says: the runtime never pushes the ERC-1271 isValidSignature selector
  for:
  - what
- id: approve-path
  bytecode: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  has: 6024359033610df956
  says: approve passes CALLER as owner to the same internal approve permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x163b01c69539cccdc6c95e0dbaa22828d2f520f0'
  is: 'true'
  says: a holder calling approve directly succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the supply is 1,000 base units at the block
  for:
  - evidence-3
  - what
- id: dead-bal
  call: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000'
  says: the dead address holds all 1,000 base units
  for:
  - evidence-3
  - what
- id: token-owner
  call: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  fn: owner()(address)
  args: []
  is: '0xd90f0c030652dd2d32c90fbbeb39216d530c6ec3'
  says: the token's owner is the vault 0xd90f...6ec3
  for:
  - whose
- id: vault-operator
  call: '0xd90f0c030652dd2d32c90fbbeb39216d530c6ec3'
  fn: operator()(address)
  args: []
  is: '0x163b01c69539cccdc6c95e0dbaa22828d2f520f0'
  says: the vault's operator is 0x163b...20f0
  for:
  - whose
- id: mint-logs
  logs: '0xb12751432fdf624acb95b0a2c78885f5c5220930'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26033864
  count: 2
  has: 163b01c69539cccdc6c95e0dbaa22828d2f520f0
  says: at launch the token minted 1,000 base units to the dead address and the rest of the first deposit to the
    vault's operator
  to: 26033864
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1275143, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CherryOn Lighter WETH/USDC vault share token, unverified: an OpenZeppelin-style permit checks ECDSA
    only, with no ERC-1271 path and no pause; approve still works directly. Candidate INFORMATIONAL PQ-19 from bytecode,
    live. whose operator: only the vault''s operator ever held shares besides the dead address. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-recover/permit-compare bytecode and approve-path/approve-call settle the signed and direct paths; supply and dead-bal show 1,000 units at dead; card states permit live"
  claims: "15ccd233ef68f91aad1aa7494c3a5c302f322ee7fd5f2b4d00f5634ea8149ff3"
related: []
---

## What happens

This vault share token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit is open at the block; all 1,000 base units of supply are at the dead address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb12751432fdf624acb95b0a2c78885f5c5220930#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xb12751432fdf624acb95b0a2c78885f5c5220930#code) sets the same allowance for the caller directly, with no signature.
- [totalSupply and balanceOf](https://etherscan.io/address/0xb12751432fdf624acb95b0a2c78885f5c5220930#readContract) show all 1,000 base units at 0x...dEaD at the block.

## Reviewer notes

### Mechanism

Unverified runtime, read from the disassembly. permit (0xd505accf, entry pc 0x1be) checks callvalue, calldata and v < 256, reverts with ERC2612ExpiredSignature when TIMESTAMP > deadline (pc 0x1f6), increments nonces[owner] (slot 8 mapping), hashes the EIP-2612 Permit typehash with the domain separator, recovers with STATICCALL to 0x01 forwarding all GAS (pc 0xf3c, OZ tryRecover with the s bound), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the result equals the owner argument (pc 0x2c8); then it jumps to the internal _approve at pc 0xdf9. approve (0x095ea7b3, pc 0x99d) jumps to the same _approve with CALLER as owner. No pause or other guard sits on the path, so permit is live; it only matters once a holder has shares. The token's owner() is the vault 0xd90f...6ec3, whose operator() is 0x163b...20f0; whitelistEnabled() is true. At launch (block 26,033,864) it minted 1,000 base units to 0x...dEaD and 99,999,999,999,999,999,000 to 0x163b; Etherscan's transfer list (a lead) shows no other mint and the burn of 0x163b's shares at block 26,376,594, so the only depositor so far is the vault's operator.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: ERC-1271: the runtime has no isValidSignature selector (0x1626ba7e) and permit never reads the owner's code; the one EXTCODESIZE (pc 0xbf7) is the transfer hook to the slot-0 owner vault.
- Ruled out: fixed gas: the ecrecover STATICCALL forwards GAS, so nothing breaks with nobody migrating; no replay is listed for this code family.
- Ruled out: proxy or unused implementation: the address runs its own ERC-20 dispatcher and has had mints and a burn, so it is in use itself; its 7 code copies are other addresses with their own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
