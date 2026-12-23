---
id: ecoid-5bc2fa94-entry-by-own-signature-only
format: 2
title: Recipients whose accounts take real code cannot register Eco ID claims
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a recipient moves its account to real code; it can register its claims first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  name: EcoID
  project: eco
  code: verified
  code_url: https://etherscan.io/address/0x5bc2fa9426e882710d055c1a60f8cc93a31edc58#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell recipients to register their claims before moving their accounts to real code.
evidence_level: source
checks:
- id: approve
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  line: 607
  has: return hash.recover(approveSig) == recipient;
  says: the approval signature must recover to the recipient named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  line: 641
  has: return hash.recover(verifierSig) == verifier;
  says: the verifier's signature must recover to the verifier named in the call
  for:
  - what
- id: register
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  lines:
  - 259
  - 301
  has: revert InvalidRegistrationApproveSignature();
  says: register reverts when the recipient's approval signature does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  line: 309
  has: vclaim.verifierMap[verifier] = true;
  says: a passing register records the verifier's attestation of the recipient's claim
  for:
  - what
- id: mint
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  lines:
  - 384
  - 387
  has: if (vclaim.verifiers.length == 0) {
  says: mintNFT refuses a claim that no verifier registered
  for:
  - evidence-2
- id: no1271
  selector: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer's code through ERC-1271
  for:
  - what
- id: minted
  call: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  fn: _tokenIDIndex()(uint256)
  is: 1971
  says: the next token ID is 1,971, so 1,970 Eco IDs were minted
  for:
  - evidence-2
- id: team
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  line: 28
  has: string public constant NFT_EXTERNAL_URL = "https://eco.org/eco-id";
  says: the verified source points to Eco's own site for the Eco ID
  for:
  - project
- id: mint-open
  source: '0x5bc2fa9426e882710d055c1a60f8cc93a31edc58'
  file: contracts/EcoID.sol
  lines:
  - 380
  - 400
  has: _safeMint(recipient, tokenID);
  says: 'mintNFT checks no signature: anyone mints the Eco ID of a registered claim to its recipient'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bc2fa94, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: minting needs no signature (mintNFT 380-400), so a recipient that registered a claim
    before moving to real code can still mint its Eco ID; the card should say it can no longer register a new claim,
    and so cannot mint an Eco ID for one, while a claim registered earlier still mints. (the card was edited after
    this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EcoID registers a claim only when the named recipient and a verifier both sign with ECDSA; no ERC-1271.
    A recipient whose account takes real code can no longer register a new claim. PQ-21, INFORMATIONAL, liveness;
    no unfixed: the recipient can send register itself and its code vouches. Refuter objected to what-2: mintNFT
    checks no signature, so a claim registered earlier still mints; the reader agreed and corrected what-2, with
    a new source check of mintNFT (lines 380-400). The card check then rejected a notes clause saying the contract
    holds $0 with no balance check; the reader dropped it.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register (EcoID.sol 259-318) needs approveSig to recover to the recipient (line 607), anyone may send it and nothing reads msg.sender, so it is covered and has no unfixed; mintNFT checks no signature"
  claims: "dac490bcb6be9663f41bc5b2b523eabc961012630c4a8fb7b0e4dc8aad32b04c"
related: []
---

## What happens

EcoID records a claim for a recipient only when the recipient and a verifier both sign it with ECDSA. A recipient whose account takes real code can no longer register a new claim; a claim registered earlier still mints. An EIP-7702 delegation keeps working.

## Evidence

- [register](https://etherscan.io/address/0x5bc2fa9426e882710d055c1a60f8cc93a31edc58#code) requires the approval signature to recover to the recipient named in the call.
- [mintNFT](https://etherscan.io/address/0x5bc2fa9426e882710d055c1a60f8cc93a31edc58#code) mints only for a claim that a verifier registered; 1,970 Eco IDs were minted.

## Reviewer notes

### Mechanism

register (EcoID.sol lines 259-318) takes a claim, a fee, the recipient, the verifier and two signatures. _verifyRegistrationApprove (lines 588-608) recovers approveSig with OpenZeppelin ECDSA and requires it to equal the recipient argument; _verifyRegistrationVerify (lines 623-642) requires verifySig to recover to the verifier argument. On success it sets verifierMap[verifier] = true for that recipient and claim and pulls the fee in the _token from the recipient to the verifier with transferFrom. mintNFT (lines 380-400) mints the non-transferable Eco ID only for a claim with at least one verifier. Anyone may send register: no function reads msg.sender, and no ERC-1271 path exists, so a recipient whose account has real code cannot pass the approval check. ECDSA.tryRecover calls the ecrecover builtin, which forwards all gas. Under the amended text the recipient's wallet can vouch for its own signature in a register transaction it sends itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a recipient with code: the selector 0x1626ba7e is absent from the runtime code and EcoID.sol never calls isValidSignature.
- Ruled out: a direct path that registers the caller: EcoID.sol has no msg.sender or _msgSender; register is the only function that sets verifierMap true (line 309).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA line 157 uses the ecrecover builtin, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: funds at stake here: the fee moves from the recipient to the verifier by transferFrom in the same call (line 312), so the contract keeps no fees.
- Ruled out: unfixed: the recipient loses, and can send register itself and vouch for its own signature; a verifier is named per call and can likewise send the transaction and vouch, so the amended text covers this contract.
- Ruled out: a separate notice for verifiers: unregister (lines 329-370) revokes a revocable claim only on the verifier's own signature (line 670); it is not part of this entry card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
