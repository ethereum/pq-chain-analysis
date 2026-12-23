---
id: break-07e82b06-rotate-signer-before-migrating
format: 2
title: NFT burn-to-mint contract refuses its signer if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  name: Break
  code: verified
  code_url: https://etherscan.io/address/0x07e82b06ca71455b828c18e351e3e0432fd78f93#code
  copies: 2
  family: 2bc1043ab764c93a05d69d481ca14cb0
  upgradeable: 'no'
  admin: '0x5f5e2a298fb88e514e8919edfd2a1b7486296f40'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  file: contracts/Break.sol
  lines:
  - 113
  - 129
  has: _signer
  says: mintNFTs requires a signature that Sig.verify matches with the stored _signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  file: contracts/Sig.sol
  line: 30
  has: return ecrecover(signed, v, r, s);
  says: the signer is recovered with ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: burn
  source: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  file: contracts/Break.sol
  lines:
  - 140
  - 144
  has: token.burnFT(_msgSender(), burn, burnQty);
  says: mintNFTs burns the caller's token and then mints NFTs
  for:
  - evidence-2
  - what
- id: setter
  source: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  file: contracts/Break.sol
  lines:
  - 40
  - 42
  has: function setSignerAddress(address addr) public onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  fn: owner()(address)
  is: '0x5f5e2a298fb88e514e8919edfd2a1b7486296f40'
  says: the owner that can replace the signer
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x5f5e2a298fb88e514e8919edfd2a1b7486296f40'
  is: 739
  says: the owner is an account that has sent 739 transactions
  for:
  - justification
- id: signer
  call: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  fn: getSigner()(address)
  is: '0x8ab5b8e23893c7545f19ba23469b461a68af4a93'
  says: the stored signer key
  for:
  - what
- id: signer-code
  code: '0x8ab5b8e23893c7545f19ba23469b461a68af4a93'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: token
  call: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  fn: getToken()(address)
  is: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  says: the token this contract burns and mints
  for:
  - notes
- id: no-burn-role
  call: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  fn: hasRole(address,uint16)(bool)
  args:
  - '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  - 32
  is: false
  says: this contract lacks role 32 on the token
  for:
  - evidence-2
  - what
- id: burn-reverts
  call: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  fn: burnFT(address,uint256,uint256)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1
  - 1
  from: '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  reverts_with: '0x94ac1df2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000007e82b06ca71455b828c18e351e3e0432fd78f93'
  says: burnFT from this contract reverts NotAuthorized(32, this contract)
  for:
  - evidence-2
  - what
- id: can-mint
  call: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  fn: hasRole(address,uint16)(bool)
  args:
  - '0x07e82b06ca71455b828c18e351e3e0432fd78f93'
  - 16
  is: true
  says: this contract holds role 16 (batch mint) on the token
  for:
  - what
- id: token-owner
  call: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  fn: owner()(address)
  is: '0x5f5e2a298fb88e514e8919edfd2a1b7486296f40'
  says: the token's owner is the same account as this contract's owner
  for:
  - what
- id: set-role
  call: '0x5fb036442fd37318883e4148a0326353db2cc4c0'
  data: '0x15f924a900000000000000000000000007e82b06ca71455b828c18e351e3e0432fd78f930000000000000000000000000000000000000000000000000000000000000030'
  from: '0x5f5e2a298fb88e514e8919edfd2a1b7486296f40'
  is: 0x
  says: 'setRole(this contract, 48) from the token''s owner succeeds: the owner can grant the burn role'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-07e82b06, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Break''s mintNFTs burns a caller''s token and mints NFTs only on an ECDSA signature from one
    stored signer, compared with ecrecover and no ERC-1271 path; the live owner (739 transactions) replaces it with
    setSignerAddress. Re-rated LOW to INFORMATIONAL, PQ-17: nothing breaks unless the signer key''s account takes
    real code. The path is idle at the block (the contract lacks the token''s burn role) and the same owner can
    grant it, which the card states. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintNFTs checks ecrecover against stored _signer (Break.sol 113-129, Sig.sol 30/40), owner-only setSignerAddress (40-42); token lacks role 32 for it and its owner can grant it"
  claims: "8117688888d7c6486b13b58785ec724c15cc0d323726328df41dd375a482ccb9"
related: []
---

## What happens

mintNFTs burns a token and mints NFTs only with an ECDSA signature from one stored key. If that key's account takes real code, the signature stops counting; an EIP-7702 delegation keeps working. The path is idle today: it lacks the token's burn role, which the token's owner can grant.

## Evidence

- [mintNFTs](https://etherscan.io/address/0x07e82b06ca71455b828c18e351e3e0432fd78f93#code) checks the signature against the stored signer with ecrecover; the owner replaces it with setSignerAddress.
- The [token](https://etherscan.io/address/0x5fb036442fd37318883e4148a0326353db2cc4C0) refuses burnFT from this contract (role 32 missing), so every mintNFTs call reverts at the block.

## Reviewer notes

### Mechanism

mintNFTs (Break.sol lines 85-147) requires burnQty > 0 (line 101), checks Sig.verify(sig, hash, _signer) (lines 113-129), which recovers with ecrecover under two message-hash encodings and compares with the stored _signer (Sig.sol lines 5-21, 30, 40). It then burns burnQty of the caller's token with token.burnFT and mints with token.batchMintNFT. setSignerAddress (lines 40-42, onlyOwner) replaces _signer; the owner is an EOA with nonce 739. At the block the stored signer is an EOA with nonce 0 and no code. The token at getToken() grants this contract role 16 (batch mint) but not role 32 (burn FT): burnFT from this contract reverts NotAuthorized(32, this), so every mintNFTs call fails today. The token's owner (the same EOA) can call setRole, so the path can reopen; setTokenAddress can also point it at another token.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: Sig.verify has none (Sig.sol lines 5-21).
- Ruled out: closed for good: the token's owner can grant the burn role with setRole (simulated from the owner, it succeeds), and the owner is an EOA that has sent 739 transactions.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas.
- Ruled out: the old LOW rating: nothing breaks unless the signer key's account takes real code, so this is a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
