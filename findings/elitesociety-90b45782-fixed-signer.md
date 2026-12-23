---
id: elitesociety-90b45782-fixed-signer
format: 2
title: Elite Society whitelist mints stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints need the fixed signer's ECDSA voucher; if it takes real code, recovery fails and
  minters lose the mint.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  name: EliteSociety
  code: verified
  code_url: https://etherscan.io/address/0x90b457825555fe8d92276875fc21917b1bc9314d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x866c2f3e8370d54b5b0cb7e60d9fe0459cfc2352'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new collection with a new signer before the authenticator account takes real code; this contract
  has no way to replace it.
evidence_level: source
checks:
- id: auth-decl
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  line: 1111
  has: address authenticator = 0x866c2F3E8370D54b5B0cB7e60d9FE0459Cfc2352;
  says: authenticator is assigned 0x866c…2352 where it is declared
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  line: 1221
  has: return recoverSigner(ethSignedMessageHash, signature) == authenticator;
  says: verifyPassword accepts a signature only when it recovers to authenticator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  lines:
  - 1235
  - 1238
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner calls ecrecover directly on the 65-byte signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ogmint
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  lines:
  - 1153
  - 1163
  has: require(verifyPassword(msg.sender, 0, signature),
  says: ogMint requires a whitelist signature for the caller
  for:
  - justification
  - what
- id: ogmint-state
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  line: 1154
  has: require(state == 1, "OG Elite mint is currently closed.");
  says: ogMint reverts unless the state is 1
  for:
  - what
- id: mint-presale
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  lines:
  - 1165
  - 1166
  has: 'state == 2 ? verifyPassword(msg.sender, 1, signature) : state == 3'
  says: mint checks a whitelist signature only in state 2; state 3 needs none
  for:
  - justification
  - what
- id: mint-to-caller
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  lines:
  - 1174
  - 1177
  has: _mint(msg.sender, mintIndex);
  says: mint sends the tokens to msg.sender
  for:
  - what
- id: state
  call: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: state()(uint8)
  is: 3
  says: the sale is in state 3 at the block
  for:
  - evidence-3
  - what
- id: setstate
  source: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  file: EliteSociety.sol
  lines:
  - 1197
  - 1199
  has: function setState(uint8 newState) external onlyOwner
  says: setState changes the state and only the owner can call it
  for:
  - evidence-3
  - what
- id: owner
  call: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: owner()(address)
  is: '0x866c2f3e8370d54b5b0cb7e60d9fe0459cfc2352'
  says: owner() returns 0x866c…2352 at the block
  for:
  - evidence-3
  - what
- id: slot11
  storage: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x000000000000000103140539866c2f3e8370d54b5b0cb7e60d9fe0459cfc2352'
  says: slot 11 holds authenticator 0x866c…2352, state 3 and revealed true
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0x866c2f3e8370d54b5b0cb7e60d9fe0459cfc2352'
  is: 45
  says: the owner account has nonce 45 at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x866c2f3e8370d54b5b0cb7e60d9fe0459cfc2352'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: no-setter
  selector: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: setAuthenticator(address)
  absent: true
  says: the runtime code has no setAuthenticator function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-2
- id: no-1271-legacy
  selector: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
- id: ogmint-sel
  selector: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: ogMint(bytes)
  says: the deployed code has ogMint(bytes)
  for:
  - evidence-2
- id: mint-sel
  selector: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: mint(uint8,bytes)
  says: the deployed code has mint(uint8,bytes)
  for:
  - evidence-2
- id: total-supply
  call: '0x90b457825555fe8d92276875fc21917b1bc9314d'
  fn: totalSupply()(uint256)
  is: 262
  says: 262 tokens are minted at the block
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90b45782, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EliteSociety is a PQ-17 migration notice (INFORMATIONAL, liveness): the whitelist mints compare an
    ECDSA voucher with the authenticator set at declaration; at the block state() is 3 (public sale) and the owner,
    the same key, can reopen the whitelist. ecrecover directly, no ERC-1271, no setter; minters submit and cannot
    make the key vouch, so unfixed third-party. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist mints compare an ECDSA voucher with the fixed authenticator; state 3 at the block and the owner can reopen; minters cannot make the key vouch, so unfixed third-party; all checks pass."
  claims: "529a73bb765c2f862f4e58e4e26606f25b97583cc092a01f84ae5a72a70afe58"
related: []
---

## What happens

Whitelist mints take an ECDSA voucher for the fixed signer key 0x866c…2352. If it takes real code, recovery returns nothing and both mints revert for voucher holders, who cannot make it vouch. At the block the sale is in state 3 (no signature); its owner, the same key, can reopen the whitelist.

## Evidence

- [EliteSociety.sol](https://etherscan.io/address/0x90b457825555fe8d92276875fc21917b1bc9314d#code) sets authenticator to 0x866c…2352 and verifyPassword compares the recovered signer with it.
- [The code](https://etherscan.io/address/0x90b457825555fe8d92276875fc21917b1bc9314d#code) recovers with ecrecover directly, with no ERC-1271 function and no setter for the authenticator.
- [At the block](https://etherscan.io/address/0x90b457825555fe8d92276875fc21917b1bc9314d) state() is 3, the public sale, and owner() is the same 0x866c…2352, which can call setState.

## Reviewer notes

### Mechanism

EliteSociety declares address authenticator = 0x866c2F3E8370D54b5B0cB7e60d9FE0459Cfc2352 at line 1111; no function assigns it and the contract is not a proxy. ogMint (1153-1163) requires state 1 and verifyPassword(msg.sender, 0, signature), then mints to msg.sender. mint (1165-1180) requires verifyPassword(msg.sender, 1, signature) only in state 2; in state 3 it needs no signature. verifyPassword (1217-1222) hashes abi.encode(user, listId), prefixes it as an Ethereum signed message, and compares recoverSigner(...) with authenticator. recoverSigner (1235-1238) splits the 65-byte signature and calls ecrecover directly; there is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the comparison fails and both whitelist mints revert. Voucher holders send these calls themselves and the signer's code does not run in their transaction, so the signer cannot vouch and the signer loses nothing. At the block state is 3 (public sale; 262 tokens minted, cap 1317 mintable) and the owner is the same 0x866c2F3E8370D54b5B0cB7e60d9FE0459Cfc2352, nonce 45, which can call setState to reopen states 1 or 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifyPassword calls recoverSigner, which calls ecrecover directly (lines 1235-1238); neither isValidSignature selector is in the runtime code.
- Ruled out: A way to replace the authenticator: the verified source assigns it only at line 1111, the constructor body is empty, setAuthenticator(address) is not in the runtime code, and the contract is not a proxy and not upgradeable.
- Ruled out: A fixed gas amount: recoverSigner uses Solidity's ecrecover, which forwards the remaining gas; no fixed stipend is set.
- Ruled out: A closed path: the owner is the same address as the authenticator, has nonce 45 and no code at the block, and can call setState to reopen the whitelist states; the signed paths are dormant at the block, not closed.
- Ruled out: A signature checked later by another party: the voucher is checked in the same call that mints, so the signer has nothing to take back and this is a migration notice.
- Ruled out: A sender gas limit: the dossier has no scan or use leads and no transaction was read.
- Ruled out: Another copy or dependent: none in the dossier; this card is this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
