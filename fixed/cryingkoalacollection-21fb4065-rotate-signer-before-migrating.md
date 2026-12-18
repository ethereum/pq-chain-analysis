---
id: cryingkoalacollection-21fb4065-rotate-signer-before-migrating
format: 2
title: CryingKoalaCollection mint signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Minting works until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  name: CryingKoalaCollection
  code: bytecode
  code_url: https://etherscan.io/address/0x21fb406506d856bf0806580dc07fde2347fab9a0#code
  copies: 4
  family: 17f455631690395197c361558033e50d
  upgradeable: 'no'
  admin: '0x67daa6d093c2055a9b371eb29f855dde3f89f013'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSignerAddress with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: name()(string)
  is: CryingKoalaCollection
  says: the collection's name
  for:
  - name
  - what
- id: signer
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: signerAddress()(address)
  is: '0x3D1e3F17e262A6f2A5F64E9Be551b60Ddceee57f'
  says: the stored mint signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x3d1e3f17e262a6f2a5f64e9be551b60ddceee57f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: owner()(address)
  is: '0x67dAa6d093c2055a9B371eB29f855DdE3F89f013'
  says: the owner address
  for:
  - action
  - justification
- id: owner-code
  code: '0x67daa6d093c2055a9b371eb29f855dde3f89f013'
  is: empty
  says: the owner is an account with no code, so it can call
  for:
  - action
- id: setter-stranger
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: setSignerAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignerAddress refuses a caller that is not the owner
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: setSignerAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x67dAa6d093c2055a9B371eB29f855DdE3F89f013'
  is: ''
  says: setSignerAddress succeeds when the owner calls it (simulated)
  for:
  - action
  - justification
  - what
- id: mintwrong
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: mint(uint256,bytes)()
  args:
  - 12345
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid Signature
  says: mint rejects a well-formed signature that is not the signer's
  for:
  - evidence-1
  - what
- id: ecdsa
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: mint(uint256,bytes)()
  args:
  - 1
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ECDSA: invalid signature length'
  says: mint parses the signature with the OpenZeppelin ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: paused
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists
  for:
  - what
- id: mint-tx
  tx: '0x08f43b918a5165a0791e5c54c19257c03bf28f73a0292215c4aae66cf748e128'
  to: '0x21fb406506d856bf0806580dc07fde2347fab9a0'
  ok: true
  says: the one mint succeeded
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-21fb4065, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryingKoalaCollection mint signer must rotate before moving to real code. CryingKoalaCollection (CKC)
    mints a token when the caller brings a signature from its stored signer, an account with no code. If that signer
    takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the
    signer. Minting is not paused; one token exists. Call setSignerAddress with a new key before the current signer''s
    account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

CryingKoalaCollection (CKC) mints a token when the caller brings a signature from its stored signer, an account with no code. If that signer takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the signer. Minting is not paused; one token exists.

## Evidence

- [Collection code](https://etherscan.io/address/0x21fb406506d856bf0806580dc07fde2347fab9a0#code) is unverified; a wrong mint signature reverts "Invalid Signature".
- [signerAddress()](https://etherscan.io/address/0x21fb406506d856bf0806580dc07fde2347fab9a0#readContract) returns an account with no code.
- [The one mint](https://etherscan.io/tx/0x08f43b918a5165a0791e5c54c19257c03bf28f73a0292215c4aae66cf748e128) went through the signature check.

## Reviewer notes

### Mechanism

Unverified ERC-721 with mint(uint256,bytes), signerAddress(), setSignerAddress(address) (owner-only), pause. Mint reverts with OpenZeppelin's 'ECDSA: invalid signature length' for an empty signature and 'Invalid Signature' for a well-formed wrong one, so it recovers the signer with ECDSA. The bytecode has no ERC-1271 selectors, and the ecrecover call forwards all gas. Not read from source: that the recovered address is compared with the stored signerAddress. Off-chain, the one real mint (block 15,695,991) has signature r,s,v over keccak256(tokenId ++ sender) under the Ethereum signed-message prefix, which recovers 0x3D1e..e57f = signerAddress().

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode; a code-size branch to another selector is not excluded.
- Ruled out: fixed gas amount (PQ-14): the ecrecover STATICCALL is preceded by GAS, forwarding all gas.
- Ruled out: owner or signer already unable to act: the owner is an account with no code that has sent 5 transactions; the signer has never sent one, so it is presumed live.
- Ruled out: a second mint path without a signature: other selectors were listed from the bytecode (no other mint function), but the code was not read in full.

### Questions

- The code is unverified: the compare of the recovered address with signerAddress is read from behaviour and one off-chain recomputation of the real mint, not from source.
- Who holds the signer key (the owner or a separate service) is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
