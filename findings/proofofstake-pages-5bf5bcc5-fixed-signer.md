---
id: proofofstake-pages-5bf5bcc5-fixed-signer
format: 2
title: Signed page messages stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, the holder loses the signed message update and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  name: ProofOfStake_Pages
  label: 'Proof Of Stake Pages: PoSp Token'
  code: verified
  code_url: https://etherscan.io/address/0x5bf5bcc5362f88721167c1068b58c60cad075aac#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef335a85717c13627bc612749cd7e4c305c3439c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have holders redeem signed page messages before the signer 0xd8dA…6045 moves to real code; nothing can replace
  this signer.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: contracts/ProofOfStake_Pages.sol
  line: 247
  has: address signer = ecrecover(hash, v, r, s);
  says: updateIfSigned recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: contracts/ProofOfStake_Pages.sol
  line: 249
  has: if (signer != vitalik) revert InvalidSignature();
  says: the call reverts unless the recovered address is the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-fixed
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: contracts/ProofOfStake_Pages.sol
  line: 85
  has: address internal immutable vitalik = 0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045;
  says: the signer is an immutable set in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-bytecode
  bytecode: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  has: 7f000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa96045
  says: the runtime code pushes the signer address as a constant
  for:
  - justification
- id: update
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: contracts/ProofOfStake_Pages.sol
  lines:
  - 252
  - 254
  has: tokens[tokenid].writtenMsg = _message;
  says: a valid signature rewrites the message of the caller's own token
  for:
  - evidence-2
  - what
  - whose
- id: no-upgrade
  selector: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: signer-delegation
  code: '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  is: delegation
  says: the signer account holds an EIP-7702 delegation at the block, not real code
  for:
  - what
- id: supply
  call: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  fn: totalSupply()(uint256)
  is: '71842'
  says: 71,842 tokens exist
  for:
  - evidence-2
  - whose
- id: pledge-closed
  call: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  fn: pledgeOpen()(bool)
  is: 'false'
  says: new pledges are closed at the block
  for:
  - evidence-2
- id: setmsg
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: contracts/ProofOfStake_Pages.sol
  lines:
  - 191
  - 196
  has: currentMessage = _message;
  says: the signer's direct call sets only the message for future mints
  for:
  - notes
- id: who-sends
  source: '0x5bf5bcc5362f88721167c1068b58c60cad075aac'
  file: 'contracts/ProofOfStake_Pages.sol'
  line: 236
  has: 'uint160(msg.sender),'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-5bf5bcc5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proof of Stake Pages: updateIfSigned rewrites a holder''s token message only on a signature from
    the immutable signer 0xd8dA..6045, with no ERC-1271 or upgrade. PQ-17 notice, INFORMATIONAL from MEDIUM: the
    signer holds an EIP-7702 delegation today, which still recovers; setMessage only affects future mints, so it
    is not a direct path for holders. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateIfSigned accepts only the immutable signer (lines 247-249); signer holds a 7702 delegation; no upgrade"
  claims: "10256c37e0b38a616fe3eaaf4e54bc165ec5ac5d57edf39f00827f6a408e7ca8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the holder need the key's signature and lose the signed message update; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "3565d063bc793dd6cfd89d7f63a05d52a3f4dbae1b38ab864289e6ffee8f2b13"
related: []
---

## What happens

A holder of this soulbound token can replace its message with one signed by an address fixed in the code (named vitalik). If that account takes real code, the signature stops counting and nothing can change the signer. The holder can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [updateIfSigned](https://etherscan.io/address/0x5bf5bcc5362f88721167c1068b58c60cad075aac#code) recovers the signature and reverts unless it is the immutable signer 0xd8dA…6045.
- [The contract](https://etherscan.io/address/0x5bf5bcc5362f88721167c1068b58c60cad075aac#readContract) has 71,842 tokens; new pledges are closed, which does not stop message updates.

## Reviewer notes

### Mechanism

updateIfSigned (ProofOfStake_Pages.sol, lines 220-255) builds an EIP-712 hash over the fixed signer, the caller, the pledge value, timestamp and message, recovers it with ecrecover (line 247) and reverts unless the recovered address equals the immutable vitalik (line 249, set at line 85 to 0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045, present as a PUSH32 constant in the runtime code). It then writes the message into the caller's own token (lines 252-254). There is no ERC-1271 path and no setter for the signer; the contract is not a proxy and has no upgrade function. At the block the signer account holds an EIP-7702 delegation, which EIP-8151 still recovers; the card applies only if that account takes real code. Pledging is closed (pledgeOpen false), but updateIfSigned is not gated by it. Under the amended EIP-8151 only the key's own code could vouch for its signature. The holder loses here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: setMessage (lines 191-196) lets the signer set currentMessage, which is written only into tokens minted later by pledge (line 185); it does not change an existing token's message, and pledging is closed at the block.
- Ruled out: an ERC-1271 or code-size branch: updateIfSigned has none (lines 220-255).
- Ruled out: the owner replacing the signer: vitalik is immutable (line 85) and the code has no upgrade function.
- Ruled out: a signature another party already acted on (rated): a holder that has a signed message has given nothing in return for it on chain; the pledge is paid before and independent of the signature.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
