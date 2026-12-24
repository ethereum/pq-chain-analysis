---
id: sportsiconlionesses-9399bedc-fixed-signer
format: 2
title: SportsIcon Lionesses mints stop if its fixed whitelist signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  name: SportsIconLionesses
  code: verified
  code_url: https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code; if it must take real code, deploy a replacement collection
  with a new signer first.
evidence_level: source
checks:
- id: mint
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: contracts/SportsIconLionesses.sol
  lines:
  - 29
  - 41
  has: onlyWhitelisted(signature, amount, whitelistIndex, salt)
  says: mint takes the signature and checks the whitelist first
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: contracts/EIP712Whitelisting.sol
  line: 63
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist check recovers the signature with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) {
  says: no address returned by ecrecover is treated as an invalid signature
  for:
  - what
- id: match
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 63
  - 66
  has: if (recoveredAddress != whitelistSigner) {
  says: the recovered address must equal the stored whitelist signer or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 24
  - 37
  has: whitelistSigner = _whitelistSigner;
  says: the constructor sets the whitelist signer from its argument
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  slot: 9
  is: '0x0000000000000000000000006b07fc78b0cac7d66b89a58124f147c8c38a13bd'
  says: slot 9 holds the whitelist signer 0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd
  for:
  - action
  - evidence-2
  - what
- id: owner-slot
  storage: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  slot: 8
  is: '0x0000000000000000000000005f2b564a2ad0f01a3cd80713f1ec6290272e550a'
  says: slot 8 holds the owner, confirming the layout before the signer slot
  for:
  - notes
- id: signer-code
  code: '0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd'
  is: empty
  says: the whitelist signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd'
  is: 0
  says: the whitelist signer account has never sent a transaction
  for:
  - notes
- id: total-supply
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: totalSupply()(uint256)
  is: 299
  says: 299 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: MAX_SUPPLY()(uint256)
  is: 1000
  says: the collection cap is 1,000 tokens
  for:
  - evidence-3
  - what
- id: index-free
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: isAlreadyWithdrawn(uint16)(bool)
  args:
  - 0
  is: false
  says: whitelist index 0 is unused at the block
  for:
  - evidence-3
  - what
- id: mint-test
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: mint(bytes,uint256,uint16,uint8)()
  args:
  - '0xac3d21face901e95235e63d79791765fd3c9b721d5b00d31cd871cf5e6d6debf45d65318171fcdfd0c95ef510884d34c8ee1062fa4a2638d6b2a34a157920d0d1c'
  - 0
  - 0
  - 1
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: ''
  override:
    '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the signer slot set to a test key, a mint signed by it succeeds
  for:
  - evidence-3
  - what
- id: mint-other
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: mint(bytes,uint256,uint16,uint8)()
  args:
  - '0xac3d21face901e95235e63d79791765fd3c9b721d5b00d31cd871cf5e6d6debf45d65318171fcdfd0c95ef510884d34c8ee1062fa4a2638d6b2a34a157920d0d1c'
  - 0
  - 0
  - 1
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0x8baa579f'
  says: the same signature against the stored signer reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: owner
  call: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  fn: owner()(address)
  is: '0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a'
  says: the owner at the block is 0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a
  for:
  - notes
- id: owner-code
  code: '0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: set-base-uri
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: contracts/SportsIconLionesses.sol
  lines:
  - 43
  - 45
  has: baseURI = baseURI_;
  says: the contract's only owner function sets the metadata base URI
  for:
  - notes
- id: ownable
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 61
  - 73
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: Ownable's setters only transfer or renounce ownership
  for:
  - notes
- id: who-sends
  source: '0x9399bedc2467cdda635ec6ffe67721f732a6b6d0'
  file: 'contracts/SportsIconLionesses.sol'
  line: 29
  has: 'function mint('
  says: 'mint does not test its sender: any buyer can send it with the signature'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9399bedc-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SportsIconLionesses 0x9399bedc: mint (SportsIconLionesses.sol 29-41) runs onlyWhitelisted (EIP712Whitelisting.sol
    39-68), which recovers with ECDSA.recover (63; ecrecover precompile ECDSA.sol 157) and requires the recovery
    to equal whitelistSigner (64-66). whitelistSigner is written only in the constructor (EIP712Whitelisting.sol
    24-37, slot 9 = 0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd, EOA, no code, nonce 0); no function replaces it
    and the contract is not a proxy, so the row moves from rotate-signer-before-migrating to fixed-signer (PQ-17,
    INFORMATIONAL). Neither ERC-1271 selector is in the runtime code. Minting is open: totalSupply 299 of MAX_SUPPLY
    1,000, index 0 unused, and a simulated mint with the signer succeeds while the same call without the override
    reverts InvalidSignature. Owner is 0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a (EOA, live); setBaseUri is owner-only
    and writes only baseURI. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: mint (SportsIconLionesses.sol 29-41) runs onlyWhitelisted (EIP712Whitelisting.sol 39-68), which recovers with ECDSA.recover (63) and requires the recovery to equal whitelistSigner (64-66); whitelistSigner is written only in the constructor (36, slot 9 = 0x6b07fc78..., an EOA with no code and nonce 0) and the contract is not a proxy and has no setter. Neither ERC-1271 selector is present. Minting is open: totalSupply 299 of MAX_SUPPLY 1,000, index 0 unused, and a test mint with the signer succeeds in a simulated call. Pattern fixed-signer (PQ-17) migration notice INFORMATIONAL fits (the old rotate-signer root issue was wrong); no other finding for this address."
  claims: "ffd948487ab426c9ad78a3c04a2c1dd02ceb816906a1cbac7b03a641a4156cb8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "d942302053c38e86284f53d4ae2022aaedcd06023f9eb203798b43ca7bdf14a1"
related: []
---

## What happens

A mint accepts only an ECDSA signature that recovers to one whitelist signer set at deployment. No function replaces it, and the code never asks it. Minting is open: 299 of 1,000 tokens. If the signer's account takes real code, mints fail and buyers can't make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code) recovers the signature with ECDSA and requires the signer set at deployment; it never asks a contract to validate.
- [The whitelist signer](https://etherscan.io/address/0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd) has no code; no function changes it and the code holds no ERC-1271 check.
- [Minting is open](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code): 299 of 1,000 tokens exist, and a test mint with a matching signer succeeds in a simulated call.

## Reviewer notes

### Mechanism

mint (SportsIconLionesses.sol, lines 29-41) runs onlyWhitelisted first (EIP712Whitelisting.sol, lines 39-68). That modifier hashes the EIP-712 digest of (msg.sender, amount, index, salt) with the constructor's domain separator (lines 24-37), recovers the signer with ECDSA.recover (line 63), which calls ecrecover (ECDSA.sol line 157), and requires the result to equal whitelistSigner (lines 64-66). whitelistSigner is written only in the constructor (line 36); no other verified source file writes it, the contract is not a proxy and has no upgrade function, so no function replaces it. Neither ERC-1271 selector is in the runtime code and onlyWhitelisted has no code-size branch, so a signer account with code is never asked. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so the recovery fails and every mint reverts; an EIP-7702 delegation still recovers. At the block totalSupply is 299 of MAX_SUPPLY 1,000, index 0 is unused, and a call with slot 9 set to a test key succeeds while the same call without the override reverts InvalidSignature, so the mint path is open. Minters can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither 1626ba7e nor 20c13b0b is in the runtime code, and onlyWhitelisted has no branch.
- Ruled out: a setter or upgrade (the old row's rotation premise): whitelistSigner is written only at constructor line 36; no other source writes it and the contract is not a proxy.
- Ruled out: a closed path: totalSupply is 299 of MAX_SUPPLY 1,000; isAlreadyWithdrawn(0) is false; with slot 9 set to a test key a mint succeeds, and without the override the same call reverts InvalidSignature.
- Ruled out: the signer being unset or a contract: slot 9 is 0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd, an account with no code and nonce 0.
- Ruled out: a direct call without a signature: mint always runs onlyWhitelisted, whatever the caller.
- Ruled out: a signature another party already relies on: the whitelist signature is checked in the same call that mints, and no earlier party acts on it.
- Ruled out: a break with nobody migrating: the recovery is OpenZeppelin ECDSA with all gas forwarded and no fixed gas amount; the dossier lists no replay.
- Ruled out: the owner's role: owner is 0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a (no code, nonce 43); its only function is setBaseURI and Ownable's setters only move ownership; none writes whitelistSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
