---
id: queenapiens-f4ad7c2b-rotate-signer-before-migrating
format: 2
title: Queen Apiens signed mints stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  name: QueenApiens
  code: verified
  code_url: https://etherscan.io/address/0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e#code
  copies: 1
  admin: '0xc4c313291e03aed45259397ebc55a158bd2820a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signing key with setSigningAddress before moving the current key's account to real code.
evidence_level: source
checks:
- id: mods
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: contracts/QueenApiens.sol
  line: 193
  has: requiresAllowSig(signature,msg.sender)
  says: allowlistMint is gated by the signature modifier
  for:
  - what
- id: recover
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: contracts/EIP712Allowlisting.sol
  line: 54
  has: address recovery = digest.recover(sig);
  says: the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: contracts/EIP712Allowlisting.sol
  line: 55
  has: require(recovery == sigKey, "invalid signature");
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: contracts/EIP712Listable.sol
  lines:
  - 37
  - 38
  has: function setSigningAddress(address _sigKey) public onlyOwner
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigkey
  call: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  fn: getSigningAddress()(address)
  is: '0x44b19a4915c215aadd494cede6d06d6e5813c3d2'
  says: the signing key at the block
  for:
  - what
- id: signercode
  code: '0x44b19a4915c215aadd494cede6d06d6e5813c3d2'
  is: empty
  says: the signing key's account has no code yet
  for:
  - what
- id: owner
  call: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  fn: owner()(address)
  is: '0xc4c313291e03aed45259397ebc55a158bd2820a0'
  says: the owner that can replace the key and switch minting on
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xc4c313291e03aed45259397ebc55a158bd2820a0'
  min: 732
  says: the owner account has sent 732 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notlive
  call: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  fn: airdrop(address,uint256,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - false
  from: '0xc4c313291e03aed45259397ebc55a158bd2820a0'
  reverts_with: '0x03eaac93'
  says: 'a mint by the owner reverts with MintIsNotLive: minting is switched off'
  for:
  - what
- id: livesrc
  source: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  file: contracts/Mintable.sol
  lines:
  - 19
  - 20
  has: function setMintLive(bool _isLive) public onlyOwner
  says: the owner can switch minting on
  for:
  - what
- id: pasttx
  tx: '0x06d6c57f7b70760b856b9398fdb32405bb865f93150ebca545fc3e65a8f14100'
  to: '0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e'
  ok: true
  says: a signed allowlistMint (selector 0x0b97b705) succeeded at block 17,117,249
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4ad7c2b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QueenApiens: allowlist, bag and free-claim mints check one stored key with ECDSA only; the live
    owner can setSigningAddress. Minting is off but can be switched on. Key-rotation notice: INFORMATIONAL (PQ-17),
    from LOW. Refuter agreed; holds nothing.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "21d20166390136774c40b5c94bae5784fe53e59571cc8f3af389c9f73b97c82f"
related: []
---

## What happens

Allowlist, bag and free-claim mints need a signature from one stored key, checked with ECDSA only. Minting is switched off at this block, and the owner can switch it on. If the key's account takes real code, those mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [requiresAllowSig](https://etherscan.io/address/0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e#code) recovers the signer with ECDSA and requires it to equal the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0xf4ad7c2b953418db9cc2c64c14b6fbf2c56aae7e#code) lets the owner replace that key; the owner is an account without code.
- [A signed allowlist mint](https://etherscan.io/tx/0x06d6c57f7b70760b856b9398fdb32405bb865f93150ebca545fc3e65a8f14100) to this contract succeeded.

## Reviewer notes

### Mechanism

allowlistMint, bagAllowMint and freeClaimMint run the modifiers requiresAllowSig, requiresBagSig and requiresClaimSig (EIP712Allowlisting.sol). Each requires sigKey to be set, builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271) and requires the result to equal sigKey and the caller to be the recipient. sigKey is 0x44b19a4915c215aadd494cede6d06d6e5813c3d2 at the block, an account without code that has sent no transaction (presumed live, it signs off chain). setSigningAddress (onlyOwner) replaces it; the owner 0xc4c313291e03aed45259397ebc55a158bd2820a0 is an account without code with 732 transactions. Every mint goes through _mint, which reverts MintIsNotLive while isLive is false: an owner airdrop call at the block reverts with that error, so the signed paths are dormant; setMintLive (onlyOwner) reopens them. One key gates each signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifiers call ECDSA.recover only (EIP712Allowlisting.sol lines 54-55, ECDSA.sol line 152).
- Ruled out: path closed for good: minting is off, but the owner is a live account without code and setMintLive can switch it on.
- Ruled out: a direct path for the same act: publicMint needs no signature but is a different sale phase with its own price and per-wallet limit; it does not replace the allowlist or the free claim.
- Ruled out: a failure with nobody migrating: the dossier lists no replays and no fixed gas for the recovery (ECDSA.recover uses the precompile with all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
