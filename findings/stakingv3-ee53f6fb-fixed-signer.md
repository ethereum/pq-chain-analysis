---
id: stakingv3-ee53f6fb-fixed-signer
format: 2
title: Staked NFT exits need a signer key that fails once its account takes real code
status: candidate
severity: HIGH
justification: Works while the signer keeps only a delegation; once it takes real code, staked NFTs wait on the
  owner.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  name: StakingV3
  code: verified
  code_url: https://etherscan.io/address/0xee53f6fbffc8eb14f35f3cc894372809951a2299#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before the signer's account takes real code, its owner calls setCanUnstake(true) so stakers can unstake
  by hand.
evidence_level: onchain
checks:
- id: signer
  call: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  fn: signer()(address)
  is: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  says: the signer stored in the contract is the owner's account
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  fn: owner()(address)
  is: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: delegation
  code: '0xecfb1f31f012db0bf6720610301f23f064c567f9'
  is: delegation
  target: '0x868f2d39449bdc83c9aa92620b182a8affc049f1'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: manual-off
  call: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  fn: canManualUnstake()(bool)
  is: false
  says: manual unstake is off at this block
  for:
  - what
- id: manual-fn
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/ERC721_NFTStaking_V3.sol
  line: 103
  has: function setCanUnstake(bool _canManualUnstake) public onlyOwner {
  says: only the owner can turn manual unstake on
  for:
  - action
  - what
- id: manual-gate
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/ERC721_NFTStaking_V3.sol
  line: 82
  has: require(canManualUnstake, "manual unstake not enabled");
  says: manual unstake needs the flag set by the owner
  for:
  - justification
  - what
- id: ecdsa
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/ERC721_NFTStaking_V3.sol
  line: 55
  has: require(verify(messageHash, signature), "Invalid Signature");
  says: a signed unstake requires the signature to verify against the stored signer
  for:
  - evidence-1
  - what
- id: verify-fn
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/Crypto_SignatureVerifier.sol
  line: 28
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: verify compares the recovered address with the stored signer
  for:
  - evidence-1
  - what
- id: release
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/ERC721_NFTStaking_V3.sol
  line: 61
  has: nftContract.transferFrom(address(this), msg.sender, tokenId);
  says: the NFT goes to the caller, who holds the signature
  for:
  - evidence-1
  - what
- id: ctor-write
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/Crypto_SignatureVerifier.sol
  line: 11
  has: signer = _signer;
  says: the constructor sets the signer
  for:
  - what
- id: setter-internal
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/Crypto_SignatureVerifier.sol
  line: 14
  has: function setSigner(address _signer) internal {
  says: the only other writer of the signer is internal
  for:
  - what
- id: nft-setter
  source: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  file: contracts/ERC721_NFT.sol
  lines:
  - 71
  - 72
  has: function devSetSigner(address _signer) public onlyOwner { setSigner(_signer);
  says: the separate NFT contract has a setter, which this contract does not inherit
  for:
  - what
- id: no-dev-setter
  selector: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  fn: devSetSigner(address)
  absent: true
  says: this contract has no devSetSigner function
  for:
  - what
- id: slot0
  storage: '0xee53f6fbffc8eb14f35f3cc894372809951a2299'
  slot: '0x0'
  is: '0x000000000000000000000000ecfb1f31f012db0bf6720610301f23f064c567f9'
  says: the stored signer sits in slot 0 and is the owner's account
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the pinned EIP-8151 text: a delegation indicator still recovers, real code does not, and a vouch is written
    by the account''s own code'
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee53f6fb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'agree: non-blocking, pattern line on the card: the In-words line ''until the key is replaced'' does not
    fit this contract, where the signer cannot be replaced in place (no setter, not upgradeable); the card''s own
    text names the right remedy, manual unstake; non-blocking, action: manual unstake frees only NFTs whose record
    names the staker (lines 81-83); an NFT moved in without stake() needs the owner''s remap first, which the card
    does not say'
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakingV3 (verified, not a proxy): signedUnstake is public and requires an ECDSA signature recovering
    to the stored signer, which is the owner''s account and holds only an EIP-7702 delegation at the block (delegation
    still recovers); no function replaces the signer (setSigner internal, no devSetSigner here, no upgrade). Manual
    unstake is off; only the owner can enable it with setCanUnstake. If the signer takes real code, users'' signed
    unstakes fail and they cannot make it vouch: unfixed: third-party, whose users, impact funds-locked. Candidate
    with open question on how many NFTs are staked and in which collections (logs). Refuter agreed with two non-blocking
    notes (In-words line on replacing the key, and remap for NFTs moved in without stake).'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: signedUnstake requires an ECDSA signature recovering to the stored signer; manual unstake is off and no function replaces the signer."
  claims: "9368db3441456da9ce265bfd7cd628d601da9a775c79ba6d8bd693e7b317ec77"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; its owner can still turn on manual unstake, so HIGH, not CRITICAL, by R3/R4."
  claims: "bbb9101d572fd7442c3cf1dc3ba8111e00b125ddeabdf2b1c2982991b5911e0f"
related: []
---

## What happens

Staked NFTs leave by the signer's signature, or by manual unstake, which is off. The signer is the owner's account; its EIP-7702 delegation keeps its signatures counting. If it takes real code, its signatures stop counting until the owner enables manual unstake. No function here changes the signer.

## Evidence

- [Verified code](https://etherscan.io/address/0xee53f6fbffc8eb14f35f3cc894372809951a2299#code): a signed unstake passes only when the signature recovers to the stored signer, then returns the NFT to the caller.
- [Signer account](https://etherscan.io/address/0xecfb1f31f012db0bf6720610301f23f064c567f9#code): an EIP-7702 delegation at block 26,438,999, and the owner of the contract.
- [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md): a delegation still recovers, real code does not, and a vouch is the account's own decision.

## Reviewer notes

### Mechanism

signedUnstake (ERC721_NFTStaking_V3.sol, lines 40-63) checks the expiry, hashes the caller, collection, token, nonce and expiry, and calls verify (line 55). verify (Crypto_SignatureVerifier.sol, line 28) recovers the signer from the signature and compares it with the stored signer. The stored signer is storage slot 0 (SignatureVerifier.signer), written only in the constructor (line 11); setSigner (line 14) is internal and no function of StakingV3 calls it. The NFT contract in the same source has devSetSigner (ERC721_NFT.sol, lines 71-72), but StakingV3 does not inherit it. The owner is the same account as the signer (owner check). On a match, the NFT the contract holds goes to msg.sender (line 61). The other exit, unstake (lines 79-87), needs canManualUnstake (line 82), which is false at this block; setCanUnstake (lines 103-106) is onlyOwner and sets it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The NFT contract's devSetSigner (lines 71-72 of its file) is not in this contract: the selector is absent here (no-dev-setter).
- Ruled out: The signer's account holds an EIP-7702 delegation, not real code, so EIP-8151 does not stop its signatures today (delegation, eip).
- Ruled out: A vouch is written by the account's own code, and only for a signature the account decides to vouch for; a user who submits the signature does not control it (eip). So the signer cannot vouch for a user's transaction, and the amended text does not cover this contract.
- Ruled out: Manual unstake is the only other exit and it is off at this block (manual-off); of this contract's functions, only signedUnstake and unstake move a staked NFT out.
- Ruled out: No real transaction was read for this row, so no replay is cited and no signed unstake is claimed to have happened.

### Questions

- How many NFTs are staked in this contract now, and in which collections? Only the event logs show it, and the answer decides who waits.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to HIGH by R3/R4 (the owner, 2026-12-25), not CRITICAL: its owner can turn on manual unstake with setCanUnstake, so only that setting prevents the lock.
