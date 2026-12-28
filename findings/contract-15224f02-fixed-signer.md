---
id: contract-15224f02-fixed-signer
format: 2
title: NFT mint stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  code: bytecode
  code_url: https://etherscan.io/address/0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf#code
  copies: 2
  family: 9246ba9bcd4520b7c430e84c0a16ba35
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key free of real code, or move signed mints to a new contract before that key migrates.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  has: 600073a98673d426bcf78ea72aef978f2cff756d941d2a611c788484611fe9565b6001600160a01b031614
  says: the code pushes the constant signer, recovers the signature and compares the two
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  has: 6d34b73b30b634b21039b4b3b732b960911b
  says: the mint reverts with "invalid signer" when the comparison fails
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile at address 1 with all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: no1271
  bytecode: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: mintsel
  selector: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  fn: secureMint(uint256,bytes32,bytes,uint256,uint256)
  says: the signed mint function is in the code
  for:
  - what
- id: name
  call: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  fn: name()(string)
  is: Jerkface Genesis
  says: the token's name
  for:
  - what
- id: lockrev
  bytecode: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  has: 6e18dbdb9d1c9858dd081b1bd8dad959608a1b
  says: the mint reverts with "contract locked" when locked
  for:
  - what
- id: locked
  call: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  fn: locked()(bool)
  is: 'false'
  says: minting is not locked at the block
  for:
  - what
- id: supply
  call: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  is: '0'
  says: the contract holds no ETH
  for:
  - justification
  - what
- id: scode
  code: '0xa98673d426bcf78ea72aef978f2cff756d941d2a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
- id: snonce
  nonce: '0xa98673d426bcf78ea72aef978f2cff756d941d2a'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - evidence-2
- id: owner
  call: '0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf'
  fn: owner()(address)
  is: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
  says: the owner
  for:
  - notes
- id: ononce
  nonce: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
  is: 236
  says: the owner is a live account
  for:
  - notes
- id: "who-sends"
  call: "0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf"
  data: "0x4593ad970000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "ECDSA: invalid signature"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-15224f02, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but the code settles it; it should say e.g. ''Keep the signing key an EOA or a
    7702 delegation, or move sales to a new contract before migrating it.'' (the card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Jerkface Genesis NFT: secureMint requires a signature recovering to the signer 0xa986..1d2a
    fixed in the code; no setter, no proxy, no unsigned mint. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only
    if that key moves to real code; holds 0 ETH and has minted nothing. Reader correction from the refuter''s objection:
    the empty action now says to keep the key free of real code or move signed mints to a new contract first; the
    open question on who holds the key no longer blocks it. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: secureMint requires recovery to the constant 0xa986..1d2a; no setter, proxy or unsigned mint; holds 0 ETH"
  claims: "2dd195b4b1bf36a384461efe627836e5c35d9c7600f504db62326cc7d945a868"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only a signed mint is lost; nothing minted, 0 ETH held, minting not locked; signer is a code constant (unverified source), so unfixed third-party holds."
  claims: "5b33c5989c87f61a6dd4ed9a805245491b095e0c1f95575f17609ab684fbe846"
related: []
---

## What happens

This Jerkface Genesis NFT sale mints against a signature that must recover to one key written into its code. If that key's account takes real code, every signed mint reverts. Buyers cannot make it vouch. Nothing is minted yet, minting is not locked, and it holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x15224f0285e0f3266aff3bc4f7bd5425fd3c9ecf#code) compares the recovered signer with the constant 0xa986…1d2a and reverts with "invalid signer" otherwise.
- [The signer](https://etherscan.io/address/0xa98673d426bcf78ea72aef978f2cff756d941d2a) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. secureMint(uint256,bytes32,bytes,uint256,uint256) is payable. It first asks a fixed library (delegatecall to 0x85d9dbad…3414) whether the contract is locked and reverts with "contract locked"; then checks the variant (below 4), that msg.value equals price times amount, and the caller's allocation. It then calls an internal check at 0x1c57 that pushes the constant 0xa98673d426bcf78ea72aef978f2cff756d941d2a, recovers the bytes signature over the given hash (OpenZeppelin ECDSA, 65- or 64-byte signatures, STATICCALL to the precompile with all remaining gas) and returns signer == recovered; on false it reverts with "invalid signer". Next it rebuilds the hash from the caller and the amounts with the Ethereum signed-message prefix and reverts with "invalid hash" if it differs, then mints. The signer is a PUSH20 in the runtime code, not storage, and the address is not a proxy, so no function replaces it. The dispatcher holds no other mint function (selectors: ERC-721 set, burn, registerBurnerAddress, revokeBurnerAddress, toggleLocked, enablePublicLive, setters for URIs, withdraw, ownership). The owner withdraws ETH without a signature. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a direct path for the signer: the signer's own call to secureMint still needs its signature to recover; no owner or public mint without a signature is among the selectors.
- Ruled out: the path being closed: locked() is false at the block and the owner 0xa507…a2ee is an account with 236 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
