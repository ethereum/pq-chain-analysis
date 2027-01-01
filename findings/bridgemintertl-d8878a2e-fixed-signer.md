---
id: bridgemintertl-d8878a2e-fixed-signer
format: 2
title: "Bridged tokens are never minted if either fixed bridge key takes real code"
status: confirmed
severity: HIGH
justification: "If either key takes real code, tokens bridged here are never minted, unless this contract's owner sets a new minter."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  name: BridgeMinterTL
  code: verified
  code_url: https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90cf5721a285e71425752b86df434aafe7b259a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: funds-locked
unfixed: third-party
action: "Hand the token to a new minter with new keys before the approver's or the notary's account takes real code."
evidence_level: source
checks:
- id: actor-threshold
  call: '0x90cf5721a285e71425752b86df434aafe7b259a5'
  fn: getThreshold()(uint256)
  is: '2'
  says: "the owner is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x90cf5721a285e71425752b86df434aafe7b259a5'
  fn: getOwners()(address[])
  is: ["0x79c26e23c8a7749e2fe6006258488485f71c9a50", "0x003d46b2808c13a2354887112654e4e5aa41c0f0"]
  says: "the Safe has 2 owners"
  for: [justification, action, notes]
- id: recover
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 134
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: the stored signer is compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 175
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ecrecover
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 38
  - 39
  has: approver = _approver;
  says: the constructor assigns the approver, and the notary on the next line
  for:
  - evidence-2
  - justification
  - what
- id: approver-slot
  storage: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  slot: '0x2'
  is: '0x00000000000000000000000004c55def257624e45ace4520b00cc543ba655dbe'
  says: slot of approver holds an address
  for:
  - what
- id: notary-slot
  storage: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  slot: '0x1'
  is: '0x00000000000000000000000038e21a32ee83e0d56895a08b12e597e3c656eb10'
  says: slot of notary holds an address
  for:
  - what
- id: signer-code-a
  code: '0x04c55def257624e45ace4520b00cc543ba655dbe'
  is: empty
  says: the approver has no code today
  for:
  - what
- id: signer-code-n
  code: '0x38e21a32ee83e0d56895a08b12e597e3c656eb10'
  is: empty
  says: the notary has no code today
  for:
  - what
- id: no-1271
  bytecode: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
- id: handoff
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 76
  - 79
  has: function initiateTransferTokenOwnership(address _newOwner) public onlyOwner
  says: the owner can start moving token ownership
  for:
  - action
  - justification
  - what
- id: complete
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 82
  - 85
  has: tokenAddress.transferOwnership(erc20PendingOwner);
  says: the owner completes it after 48 hours
  for:
  - action
- id: token-owner
  call: '0xb2089a7069861c8d90c8da3aacab8e9188c0c531'
  fn: owner()(address)
  is: '0xd8878a2eC434D1661940d4B2591b03cbEF486ca8'
  says: this bridge owns the token at 0xb208
  for:
  - action
  - what
- id: setter
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 38
  - 39
  has: approver = _approver; notary = _notary;
  says: approver and notary are written only in the constructor
  for:
  - notes
- id: open-submit
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  lines:
  - 96
  - 97
  has: external checkNonce(nonce) {
  says: bridge has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: owner
  call: "0xd8878a2ec434d1661940d4b2591b03cbef486ca8"
  fn: "owner()(address)"
  is: "0x90cf5721a285e71425752b86df434aafe7b259a5"
  says: "the Safe owns this contract"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-d8878a2e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge() (BridgeMinterTL.sol:96-125) needs approver and notary ecrecover signatures (134,175); keys set only in ctor (38-39), no ERC-1271, no pause or owner mint."
  claims: "83157d98670e659d3d91f111758230a57e625511bb6a7e61b8a91f7564c568ae"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Keys written only in the constructor (BridgeMinterTL.sol:38-39), bridge open (96-97), the token is owned by this contract, and the 48-hour hand-off (76-85) settle it"
  claims: "a985c7dc855228229a4c839136639a9049352e011c08afbd1c8da0ad8babd988"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 96-125 require both approver and notary signatures, constructor writes keys only, owner Safe 2/2 can transfer token ownership after 48h."
  claims: "10782c3944cbd28b38110b037aef6e31c7f0af2c3bd2d757cc826f979a1de5db"
---

## What happens

This bridge mints its token to users who gave theirs up on another chain, when its two fixed keys both sign. If either key's account takes real code, those users get nothing and can't make it vouch. No function here replaces a key; its owner can move the token to a new minter, after 48 hours.

## Evidence

- [checkEncoding](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) compares the recovered address with the stored signer.
- [The constructor](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) stores both signers; the bytecode holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

bridge (lines 96-125) calls checkEncoding for the approver and the notary; checkEncoding (128-135) returns signer == recoverSigner(...), which ends in ecrecover (line 175). Both keys are assigned only in the constructor (lines 38-39); the whole verified source has no other write. No ERC-1271 call exists, so a signer with real code is refused. The owner can call initiateTransferTokenOwnership and, after 48 hours, completeTransferTokenOwnership; the token's owner is this contract, so a new minter with new keys is the way to replace a key. Amended text: bridge takes any caller (open-submit); the key's code never runs there to vouch, and only the constructor (setter) writes the keys.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the mint pays for tokens users already gave up on the other chain, and nothing gives those back. This contract's owner can install another minter: an update path, not a way out users can take.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the keys: none in the verified source (182 lines, read whole).
- Ruled out: an ERC-1271 path: no call and no selector 1626ba7e in the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-28: who owns this contract is now read (#6034).
