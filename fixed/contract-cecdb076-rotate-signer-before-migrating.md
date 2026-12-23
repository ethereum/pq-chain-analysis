---
id: contract-cecdb076-rotate-signer-before-migrating
format: 2
title: Signed requests stop if the admin wallet moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks if the admin wallet takes real code; the owner can replace that wallet before it moves.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcecdb0762558acc81e56afeff246e169682980ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xcecdb0762558acc81e56afeff246e169682980ab#code
  proxy_of: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x279b19ab4aabf2fda6c38a68f7688671c4646156'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the admin wallet with updateAdminWallet before moving that account to real code.
evidence_level: bytecode
checks:
- id: proxy-impl
  storage: '0xcecdb0762558acc81e56afeff246e169682980ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  says: the proxy's EIP-1967 implementation slot points at 0xb41d...
  for:
  - evidence-1
  - what
- id: impl-code
  code: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  is: contract
  bytes: 14934
  says: the implementation has 14,934 bytes of runtime code
  for:
  - evidence-1
- id: signer-slot
  storage: '0xcecdb0762558acc81e56afeff246e169682980ab'
  slot: 1
  is: '0xa95d05ed918b10a83fbdc090f34399161f08cd49'
  says: slot 1 holds the admin wallet the signature check compares with
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ecrecover
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 60006001888888886040516000815260200160405260405161259594939291906139a7565b6020604051602081039080840390855afa
  says: the ECDSA helper calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614611a9e57
  says: the code loads slot 1 and jumps past the revert when it equals the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: revert-branch
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 6040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401611a9590613791565b60405180910390fd
  says: on a mismatch the code builds an Error(string) revert through the helper at 0x3791
  for:
  - evidence-1
  - what
- id: sig-string
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 5b7f496e76616c6964205369676e617475726521000000000000000000000000000060008201525056
  says: the message helper at 0x3791 holds the text Invalid Signature!
  for:
  - evidence-1
  - what
- id: eth-prefix
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a33320000000060
  says: the verifier applies the Ethereum signed message prefix before recovery
  for:
  - evidence-1
  - what
- id: open-call
  call: '0xcecdb0762558acc81e56afeff246e169682980ab'
  data: '0xedfecfa20000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: ECDSA recovery failed
  says: a call with a dummy signature reaches ECDSA recovery and reverts ECDSA recovery failed
  for:
  - justification
  - what
- id: setter
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 5b6108b3611438565b80600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: updateAdminWallet calls the owner check at 0x1438 and writes its argument into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-guard
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 5b611440611fbe565b73ffffffffffffffffffffffffffffffffffffffff1661145e610969565b73ffffffffffffffffffffffffffffffffffffffff16146114bd57611481611fbe565b6040517f118cdaa70000000000000000000000000000000000000000000000000000000081526004016114b49190612a12565b60405180910390fd5b
  says: the owner check compares the caller with owner() and reverts with 0x118cdaa7 otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-sel
  selector: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  fn: updateAdminWallet(address)
  says: the implementation exposes updateAdminWallet(address)
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcecdb0762558acc81e56afeff246e169682980ab'
  fn: owner()(address)
  is: '0x279b19ab4aabf2fda6c38a68f7688671c4646156'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x279b19ab4aabf2fda6c38a68f7688671c4646156'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x279b19ab4aabf2fda6c38a68f7688671c4646156'
  is: 12
  says: the owner has sent transactions, so the owner-only setter is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa95d05ed918b10a83fbdc090f34399161f08cd49'
  is: empty
  says: the admin wallet is an account without code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xa95d05ed918b10a83fbdc090f34399161f08cd49'
  is: 0
  says: the admin wallet has never sent a transaction, so it is presumed live
  for:
  - evidence-3
  - justification
- id: no1271
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-paused
  selector: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
  for:
  - notes
- id: token
  call: '0xcecdb0762558acc81e56afeff246e169682980ab'
  fn: token()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the token stored in slot 0 is USDT
  for:
  - notes
- id: sstore-status
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 6001600760008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060010160006101000a81548160ff021916908315150217905550
  says: after a valid signature the code writes the caller's status byte in mapping slot 7
  for:
  - notes
- id: dispatch
  bytecode: '0xb41d3dc40859e4dab6537ddda47d0bfff32d285f'
  has: 63edfecfa2
  says: the implementation dispatches the signed function selector 0xedfecfa2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cecdb076, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): the proxy''s signed path trusts an ECDSA signature
    from the stored admin wallet (slot 1), which the live owner can replace with updateAdminWallet before that wallet
    takes real code. At block 26,438,999 the implementation is unverified (bytecode evidence, card candidate), the
    stored signer has no code and nonce 0, the owner has nonce 12, the signed path is open, and no ERC-1271 path
    or pause was found. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed path recovers ECDSA and compares to stored admin wallet slot 1; updateAdminWallet owner-guarded; wallet code-less; candidate bytecode evidence"
  claims: "18403fcaddf2bda2335f0e653ffd64adcc3a6b40c293fcfa70868bfee4746daa"
related: []
---

## What happens

This proxy's signed path recovers the signer with ECDSA and requires it to equal the stored admin wallet. If that wallet's account takes real code, its signatures stop recovering under EIP-8151 and the signed path fails until the owner replaces it; an EIP-7702 delegation still recovers.

## Evidence

- The [implementation code](https://etherscan.io/address/0xb41d3dc40859e4dab6537ddda47d0bfff32d285f#code) recovers the signer with ECDSA and requires it to equal the stored admin wallet.
- The [owner](https://etherscan.io/address/0x279b19ab4aabf2fda6c38a68f7688671c4646156) can set a new admin wallet with updateAdminWallet.
- The stored admin wallet [0xa95d...cd49](https://etherscan.io/address/0xa95d05ed918b10a83fbdc090f34399161f08cd49) is an account without code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The proxy 0xcecd... delegates to implementation 0xb41d... through the EIP-1967 slot. The signed function (selector 0xedfecfa2) checks the caller's status in mapping slot 7; for a caller not yet set it calls the verifier at 0x189b, which packs the (address,uint256) entries from the call, hashes them, applies the Ethereum signed message prefix at 0x2156 and recovers the signer at 0x218c through the ECDSA helper, which calls the ecrecover precompile (address 1) with all remaining gas (PUSH1 1 ... GAS STATICCALL at 0x25a6). At 0x1a0f the code loads slot 1 and reverts with 'Invalid Signature!' unless the recovered address equals it; on success it sets the caller's status in slot 7, stores the entries and calls 0x1aa8, which uses the token in slot 0 (USDT, per token()). updateAdminWallet (selector 0x5eec0870, body at 0x08ab) calls the owner check at 0x1438 and writes its argument into slot 1. At the block slot 1 is 0xa95d... (no code, nonce 0), owner 0x279b... (no code, nonce 12), and no ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: no fixed gas amount: the ECDSA helper forwards all remaining gas to the ecrecover precompile (GAS before the STATICCALL).
- Ruled out: not a later re-check: the signature is checked in the same call that sets the caller's status and stores the entries, not in a later call.
- Ruled out: no pause guard: the code has no paused() selector, and a call with a dummy signature from an unset address reaches ECDSA recovery and reverts 'ECDSA recovery failed'.
- Ruled out: the admin wallet and owner are accounts without code at the block; the owner has nonce 12, so the owner-only setter is live, and the admin wallet has nonce 0 (presumed live).
- Ruled out: the reader's table lists this proxy as a runner of implementation 0xb41d...; the dossier has no copies and no 90-day activity data, and the tool reads 0 ETH and 0 priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
