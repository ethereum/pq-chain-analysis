---
id: poapdelegatedmint-6f223586-fixed-signer
format: 2
title: POAP delegated mint stops if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  name: PoapDelegatedMint
  code: verified
  code_url: https://etherscan.io/address/0x6f2235864cf897078fcdcc2854b76c482cd16874#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7c257324b69406964622cdd981db832d6370082'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new delegated mint with another signer before moving the signer key's account to real code.
evidence_level: source
checks:
- id: ctor
  source: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  file: contracts/PoapDelegatedMint.sol
  line: 27
  has: validSigner = _validSigner;
  says: the signer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  file: contracts/PoapDelegatedMint.sol
  line: 65
  has: return (_recoverSigner(message, _signedMessage) == validSigner);
  says: the recovered address must equal validSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  file: contracts/PoapDelegatedMint.sol
  line: 37
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: signer
  call: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  fn: validSigner()(address)
  args: []
  is: '0xa7c257324b69406964622cdd981db832d6370082'
  says: the signer key at the block
  for:
  - action
  - justification
- id: signercode
  code: '0xa7c257324b69406964622cdd981db832d6370082'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: notadmin
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isAdmin(address)(bool)
  args:
  - '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  is: false
  says: this contract is not a POAP admin
  for:
  - what
- id: mintrevert
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: mintToken(uint256,uint256,address)(bool)
  args:
  - 1
  - 999999999999
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  reverts_with: Sender is not Event Minter
  says: a mint from this contract is refused
  for:
  - what
- id: who-sends
  source: '0x6f2235864cf897078fcdcc2854b76c482cd16874'
  file: 'contracts/PoapDelegatedMint.sol'
  line: 68
  has: 'function mintToken(uint256 eventId, uint256 tokenId, address receiver, bytes memory signedMessage) public whenNotPaused returns (bool) {'
  says: 'mintToken does not test its sender: any account can send it with the signature'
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
- who: r-6f223586, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POAP delegated mint (verified): mints only on a signature from validSigner, set once in the constructor
    and compared directly with ecrecover (no ERC-1271 path). Re-rated from MEDIUM to INFORMATIONAL PQ-17. Dormant,
    not dead: the contract is not a POAP admin today, but the signer (also its owner and a POAP admin) could add
    it back. Stays a candidate with its question (event-minter roles). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validSigner is set only in the constructor (line 27) and compared to the ecrecover result (lines 37, 65); there is no setter and no ERC-1271 path, and the signer has no code at the block"
  claims: "0b6ce05450058276d6a0e397a4b6f6c1ad4d609c34d18211a322f8763bd20d60"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "138d72e5adfc6dd14c008ce394157308aa22808d484c3aa8f521df5ee05df0e3"
related: []
---

## What happens

This contract mints POAP tokens for messages signed by one key, set once at deployment. If that key's account takes real code, the signature no longer recovers and the mint stops. At this block the POAP token refuses its mints: it is not a POAP admin. Minters can't make the key vouch.

## Evidence

- [mintToken](https://etherscan.io/address/0x6f2235864cf897078fcdcc2854b76c482cd16874#code) requires the recovered address to equal validSigner, which only the constructor sets.

## Reviewer notes

### Mechanism

mintToken (lines 68-80) requires _isValidData: keccak256(eventId, tokenId, receiver) recovered with ecrecover (line 37) must equal validSigner (line 65). validSigner is written only in the constructor (line 27); the contract has no setter and is not upgradeable. It then calls the POAP token's mintToken, which requires an event minter. At block 26,438,999 validSigner is 0xa7c2...0082 (an account with no code, nonce 188), also the owner and a POAP admin itself, so it can mint on the token directly. This contract is not a POAP admin at the block and a static mint from it reverts 'Sender is not Event Minter'. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _isValidData has only ecrecover (lines 63-66).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.
- Ruled out: path closed for good: POAP admins can grant minter rights again, so the delegated mint can restart.

### Questions

- Does this contract hold an event-minter role for any event on the POAP token at the block? Only the token's event logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
