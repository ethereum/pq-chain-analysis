---
id: achievements-17f5655c-fixed-signer
format: 2
title: Supremacy players cannot mint achievements if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key and players cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  name: Achievements
  code: verified
  code_url: https://etherscan.io/address/0x17f5655c7d834e4772171f30e7315bbc3221f1ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, move new achievements to a contract with another signer.
evidence_level: source
checks:
- id: ctor
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/SignatureVerifier.sol
  lines:
  - 8
  - 10
  has: signer = _signer;
  says: the constructor sets the signer, the one write to it in the source
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner
  for:
  - action
  - justification
- id: signedmint
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/AccessTokens.sol
  lines:
  - 53
  - 62
  has: require(verify(messageHash, signature), "Invalid Signature");
  says: a player mints by sending the signature; there is no pause, cap or date
  for:
  - evidence-1
  - what
- id: digest
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/AccessTokens.sol
  lines:
  - 54
  - 58
  has: msg.sender,
  says: the signed message names the caller
  for:
  - evidence-1
  - justification
  - what
- id: minted
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/AccessTokens.sol
  line: 61
  has: _mint(msg.sender, tokenID, 1, bytes(""));
  says: the token goes to the caller
  for:
  - what
  - whose
- id: compare
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/SignatureVerifier.sol
  line: 19
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered signer must be the stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownermint
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/AccessTokens.sol
  lines:
  - 22
  - 38
  has: ) public onlyOwner {
  says: the owner mints to any account without a signature
  for:
  - what
- id: game
  source: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  file: contracts/AccessTokens.sol
  line: 14
  has: https://achievements.supremacy.game/api/metadata/{id}.json
  says: the tokens are achievements of the game Supremacy
  for:
  - what
- id: signer
  call: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  fn: signer()(address)
  is: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  says: the signer at the block
  for:
  - what
- id: owner
  call: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  fn: owner()(address)
  is: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  says: the owner at the block is the same account
  for:
  - what
- id: signercode
  code: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  is: delegation
  says: that account holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: used
  tx: '0x27649994e86d9fe844ba6fee7d82e4ae03be5560ee45ff0f1ca2a9808ce16935'
  to: '0x17f5655c7d834e4772171f30e7315bbc3221f1ee'
  ok: true
  says: a signed mint of March 2025 went through
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17f5655c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Achievements of the game Supremacy: signed mints need a signature of one key set at deployment,
    and players submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The
    path is open, last used in March 2025. Refuter agreed; the reader changed the action to a contract with another
    signer.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Achievements of the game Supremacy: signed mints need a signature of one key set at deployment, and players submit it. PQ-17 INFORMATIONAL, liven"
  claims: "e7f84d4d391910445c0efb80c623606e3ab075cbe21d77595661d314396dfec7"
related: []
---

## What happens

Supremacy players mint achievement tokens here with a signature of one key set at deployment. Minting is open and was used in March 2025. If that key's account takes real code, signed mints revert: players send them and cannot make the key vouch. The owner, the same account, can still mint for them.

## Evidence

- [signedMint](https://etherscan.io/address/0x17f5655c7d834e4772171f30e7315bbc3221f1ee#code) reverts unless the signature, which names the caller, recovers to the stored signer.
- [This signed mint](https://etherscan.io/tx/0x27649994e86d9fe844ba6fee7d82e4ae03be5560ee45ff0f1ca2a9808ce16935) went through in March 2025.

## Reviewer notes

### Mechanism

signedMint (AccessTokens.sol 53-62) hashes msg.sender, the token id and the caller's nonce, and verify (SignatureVerifier.sol 12-20) recovers the signer with ecrecover and requires it to equal signer. signer is written in the constructor (8-10) and nowhere else; the address is not a proxy. The player is the caller, so the key's account cannot send the signed mint for it, and the player cannot make that account vouch: third-party.

The owner's mint and mintBatch (22-38) take no signature. At the block the owner and the signer are the same account, which holds an EIP-7702 delegation and no real code, so the team can keep serving players by hand; a player cannot trigger that. The path is open: there is no pause, cap or date. The last signed mint found is in block 22,000,912 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (SignatureVerifier.sol 19).
- Ruled out: a setter or upgrade for the key: signer has one write, in the constructor; ownership can move, the signer cannot.
- Ruled out: covered by the owner's mint: it is the team's choice and not a way for the player to act.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that mints, which is free.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
