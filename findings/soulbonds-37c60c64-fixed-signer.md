---
id: soulbonds-37c60c64-fixed-signer
format: 2
title: 'Soulbonds mints stop if its fixed metadata signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  name: Soulbonds
  code: verified
  code_url: https://etherscan.io/address/0x37c60c642934d82c36f8d94f893c2acee90a6e5e#code
  copies: 2
  family: a2acc34d75b56cef5da2bbb3e97da545
  upgradeable: 'no'
  admin: '0x10f55205faaaed53b24accc6294730897d005acf'
value:
  usd: 485
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  file: src/contracts/Soulbonds.sol
  line: 214
  has: (address recoveredSigner, ECDSA.RecoverError recoverError) = ethSignedMessageHash.tryRecover(signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  file: src/contracts/Soulbonds.sol
  line: 215
  has: require(recoverError == ECDSA.RecoverError.NoError, "Error retrieving signature author");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  file: src/contracts/Soulbonds.sol
  line: 13
  has: address constant public METADATA_SIGNER = 0x1F89047445b44708bDbb4fA1620eDb4dB9249D57;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x37c60c642934d82c36f8d94f893c2acee90a6e5e'
  fn: METADATA_SIGNER()(address)
  is: '0x1f89047445b44708bdbb4fa1620edb4db9249d57'
  says: A signer fixed at deployment is 0x1f89047445b44708bdbb4fa1620edb4db9249d57 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1f89047445b44708bdbb4fa1620edb4db9249d57'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x37c60c642934d82c36f8d94f893c2acee90a6e5e"
  file: "src/contracts/Soulbonds.sol"
  line: 213
  has: "bytes32 ethSignedMessageHash = keccak256(abi.encodePacked(metadata, msg.sender)).toEthSignedMessageHash();"
  says: "the signed message names the sender of the mint: the minter sends it"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x37c60c642934d82c36f8d94f893c2acee90a6e5e"
  file: "src/contracts/Soulbonds.sol"
  line: 89
  has: "referralsClaim[refAddress] += GEN1_MINT_PRICE * refRate / 100;"
  says: "what stays in the contract is the referral reward its holders claim; the rest goes to the team at once"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters send the key's signature and lose the mint; METADATA_SIGNER is a constant; mints have no end; they cannot make the key vouch"
  claims: "7ce8068358bca59b0eb1336d630f4256379249874bc6d31645229b91dcd0eaa6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters send the key's signature and lose the mint; METADATA_SIGNER is a constant; mints have no end; they cannot make the key vouch"
  claims: "4a8b2ec2847b0fe0f8c4db1c0b2d354a34ab60372d7770632f694543c2d77b11"
related: []
---

## What happens

Soulbonds mints a non-transferable token only when a backend key fixed in the code has signed its metadata for the sender. If that key's account takes real code, minters lose the mint and cannot make it vouch; an EIP-7702 delegation keeps working. Referral rewards are paid with no signature.

## Evidence

- [_verify](https://etherscan.io/address/0x37c60c642934d82c36f8d94f893c2acee90a6e5e#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x37c60c642934d82c36f8d94f893c2acee90a6e5e#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x1f89…9d57](https://etherscan.io/address/0x1f89047445b44708bdbb4fa1620edb4db9249d57), an account without code.

## Reviewer notes

### Mechanism

_verify (src/contracts/Soulbonds.sol, line 209) recovers a signer on line 214 and tests it on line 215 against a signer fixed at deployment (METADATA_SIGNER() returns 0x1f89047445b44708bdbb4fa1620edb4db9249d57). Neither isValidSignature selector is in the code, so that account is never asked. METADATA_SIGNER is written on line 13 of src/contracts/Soulbonds.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the two mints have no pause or end; once the first 800 tokens are minted, the second mint takes over with no cap.
- Ruled out: locked rewards: claimRef pays a referrer with no signature.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
