---
id: contract-1c949186-signed-shortcut-lost
format: 2
title: MATTER token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  project: antimatter-finance
  code: bytecode
  code_url: https://etherscan.io/address/0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f#code
  proxy_of: '0x79297fe56571df6e248566c81982530991f140bd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71b81836e1fa9a947be1cad39b548c7e561b0338'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell MATTER holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: name()(string)
  is: Antimatter.Finance Governance Token
  says: the token's name is Antimatter.Finance Governance Token
  for:
  - project
- id: symbol
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: symbol()(string)
  is: MATTER
  says: the token's symbol is MATTER
  for:
  - what
- id: supply
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: sel-permit
  selector: '0x79297fe56571df6e248566c81982530991f140bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit selector
  for:
  - evidence-1
  - what
- id: typehash
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the token uses the standard EIP-2612 permit type hash
  for:
  - evidence-1
  - what
- id: bc-msg
  bytecode: '0x79297fe56571df6e248566c81982530991f140bd'
  has: 7065726d697420494e56414c49445f5349474e4154555245
  says: the implementation holds the revert text permit INVALID_SIGNATURE
  for:
  - evidence-1
- id: permit-ok
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  data: '0xd505accf000000000000000000000000a1b0bf4984d2994e64dd1154c52b24e40ae54deb00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ba0f6ffb6e70f3796572ec1dc65200bb4bc108a0580ac9083fd8e84ed8cb05f730fd84a0911e41f132747b46e50e378980d78268e45425504d1b32ef752b0b90e'
  is: 0x
  says: a permit signed with ECDSA by the holder 0xa1b0bf4984d2994e64dd1154c52b24e40ae54deb for itself succeeds
    at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ba0f6ffb6e70f3796572ec1dc65200bb4bc108a0580ac9083fd8e84ed8cb05f730fd84a0911e41f132747b46e50e378980d78268e45425504d1b32ef752b0b90e'
  reverts_with: permit INVALID_SIGNATURE
  says: 'the same signature with another holder named reverts: permit accepts only the holder its ECDSA signature
    recovers'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expired
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '1'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: permit EXPIRED
  says: permit checks a deadline before the signature
  for:
  - notes
- id: approve
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x79297fe56571df6e248566c81982530991f140bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x79297fe56571df6e248566c81982530991f140bd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x6c8a55f67a7a6274d11e20bde30ee45049bdb570'
  says: the Uniswap V2 factory names 0x6c8a55f6 as the pair of this token and WETH
  for:
  - what
  - whose
- id: pair-name
  call: '0x6c8a55f67a7a6274d11e20bde30ee45049bdb570'
  fn: name()(string)
  is: Uniswap V2
  says: the pair is a Uniswap V2 pool
  for:
  - what
  - whose
- id: pair-balance
  call: '0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c8a55f67a7a6274d11e20bde30ee45049bdb570'
  is: '1052899926688129230292022'
  says: the pool holds about 1.05 million tokens for its liquidity providers
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c949186, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: MATTER token proxy (unverified implementation 0x79297fe5). permit accepts only the holder''s
    ECDSA signature (no ERC-1271, all gas forwarded); approve stays open to a holder with code, so PQ-19 INFORMATIONAL;
    stays a candidate (bytecode evidence). Refuter agrees; no corrections. The bridge receive path is the earlier
    removed rotate-signer row of another lane, not covered here.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "160df6c618661a3c48b965164164e8187dc7363f1f4c39b495e597e1a4cea288"
related: []
---

## What happens

The MATTER token sets an allowance by approve, or by permit when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. A Uniswap V2 pool holds about 1.05 million of its 100,000,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x79297fe56571df6e248566c81982530991f140bd#code) sets the allowance for a signature of the holder named in the call and reverts "permit INVALID_SIGNATURE" for any other.
- [approve](https://etherscan.io/address/0x79297fe56571df6e248566c81982530991f140bd#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x1c9491865a1de77c5b6e19d2e6a5f1d7a6f2b25f#readProxyContract) has 100,000,000 tokens in supply.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running the unverified implementation 0x79297fe56571df6e248566c81982530991f140bd. The implementation holds the selector of permit(address,address,uint256,uint256,uint8,bytes32,bytes32) and the standard EIP-2612 PERMIT_TYPEHASH, which PERMIT_TYPEHASH() returns. Read from the decompiler and probed at block 26,438,999: permit reverts "permit EXPIRED" when the deadline has passed, recovers the signer with ecrecover (a STATICCALL that forwards all remaining gas, no fixed gas amount) and reverts "permit INVALID_SIGNATURE" unless the recovered address is the owner argument; a permit signed by a fresh key for itself (nonce 0, deadline 99,999,999,999) succeeds in an eth_call at the block, and the same signature with another owner reverts. No pause or other guard stops permit at the block. approve(address,uint256) sets the caller's own allowance with no signature and returns true for any caller at the block. Neither ERC-1271 selector is in the implementation's code. name() is "Antimatter.Finance Governance Token", symbol MATTER, totalSupply 100,000,000 tokens; the Uniswap V2 MATTER/WETH pair returned by the Uniswap V2 factory holds about 1,052,900 MATTER, and the proxy itself holds about 23,697 MATTER (totalMapped).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a failure with nobody migrating: both ecrecover STATICCALLs in the implementation forward all gas (DUP6 GAS STATICCALL); no replay is recorded in the dossier.
- Ruled out: a rated finding: permit acts in the same call that checks the signature; nobody relies on the signature later, and approve gives the same allowance.
- Ruled out: the bridge receive path with authority signatures: receive reverts at the block for any input, as the removed rotate-signer row of this proxy found; that row's reopening by an upgrade back to an older implementation is not this card's issue.
- Ruled out: implementation code unused on its own: this address is the proxy users call; its supply is held by a Uniswap V2 pair and by the proxy itself at the block.
- Ruled out: holders by name: no Transfer event of this token in the 38,000 blocks before the block (2,000-block log windows from 26,401,000 to 26,438,999); other holders are not listed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
