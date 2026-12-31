---
id: lobstarbots-8af8957e-fixed-signer
format: 2
title: Lobstarbots slot booking stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the booking and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  name: Lobstarbots
  code: verified
  code_url: https://etherscan.io/address/0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c36040f298c23a64bfe600d89e3abd9ed424677'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: 1 received"
  for: [notes]
- id: recover
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  line: 324
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: the recovered address is compared with the stored signer address, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: uses
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  line: 124
  has: if (!_isTrustedSigner(hash, signature)) revert UntrustedSigner();
  says: bookSlot reverts unless the signer check passes
  for:
  - evidence-1
  - what
- id: holder
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  line: 119
  has: if (ownerOf(tokenId) != msg.sender) revert NotATokenHolder();
  says: only the holder of the token books with it
  for:
  - what
- id: signer-decl
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  line: 79
  has: address private _signerAddress = 0x542eA56F66bbCe7A7704b96fB130f08C03306061;
  says: the signer address is set when the contract is deployed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  slot: 17
  is: '0x000000000000000000000000542ea56f66bbce7a7704b96fb130f08c03306061'
  says: the stored signer at the block is still the deployment value
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x542ea56f66bbce7a7704b96fb130f08c03306061'
  is: empty
  says: the signer account has no code today, so its signatures recover now
  for:
  - what
- id: count-check
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  line: 118
  has: if (slotId > _bookingSlotsCount || slotId < 1) revert InvalidBookingSlotIndex();
  says: with a slot count of 0 every booking reverts
  for:
  - what
- id: count-slot
  storage: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  slot: 16
  is: '0x000000000000000000000000000000009a6f9334e0a495110000000000000000'
  says: the slot count (low 8 bytes) is 0 beside the hash salt
  for:
  - what
- id: set-count
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: LobstarsBot.sol
  lines:
  - 252
  - 254
  has: function setBookingSlotsCount(uint64 bookingSlotsCount) external onlyManager {
  says: a manager sets the number of bookable slots
  for:
  - what
- id: manager
  call: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  fn: isManager(address)(bool)
  args:
  - '0x9d90f6ab6f851c08c29867917f20b5b314dd9f25'
  is: true
  says: a manager is set at the block
  for:
  - what
- id: manager-live
  nonce: '0x9d90f6ab6f851c08c29867917f20b5b314dd9f25'
  min: 41
  says: that manager is an account that sends transactions
  for:
  - what
- id: "who-sends"
  source: "0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2"
  file: "LobstarsBot.sol"
  line: 119
  has: "if (ownerOf(tokenId) != msg.sender) revert NotATokenHolder();"
  says: "bookSlot acts for its sender: holders send it with the signature"
  for:
  - what
  - justification
  - notes
- id: manager-count
  storage: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  slot: 9
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'two managers are set (slot 9 length 2)'
  for:
  - what
  - notes
- id: manager-2
  call: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  fn: isManager(address)(bool)
  args: ['0x61d910d6332f23b39d4c727eaf8f1dd288406e94']
  is: true
  says: 'the second manager is set at the block'
  for:
  - what
  - notes
- id: manager-1-code
  code: '0x9d90f6ab6f851c08c29867917f20b5b314dd9f25'
  is: empty
  says: 'the first manager has no code'
  for:
  - what
  - notes
- id: manager-2-code
  code: '0x61d910d6332f23b39d4c727eaf8f1dd288406e94'
  is: empty
  says: 'the second manager has no code'
  for:
  - what
  - notes
- id: manager-2-nonce
  nonce: '0x61d910d6332f23b39d4c727eaf8f1dd288406e94'
  min: 1
  says: 'the second manager is an account that sends transactions'
  for:
  - what
  - notes
- id: owner
  call: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  fn: owner()(address)
  is: '0x4c36040f298c23a64bfe600d89e3abd9ed424677'
  says: 'the owner is 0x4c36...4677'
  for:
  - what
  - notes
- id: owner-code
  code: '0x4c36040f298c23a64bfe600d89e3abd9ed424677'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x4c36040f298c23a64bfe600d89e3abd9ed424677'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
  - notes
- id: add-manager
  source: '0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2'
  file: utils/Manageable.sol
  line: 42
  has: function addManager(address newManager) public virtual onlyOwner {
  says: the owner can add managers
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8af8957e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LobstarBots: bookSlot accepts only a signer set once at deployment (line 79); no function replaces
    it (manager functions change only the manager list) and it is not upgradeable, so this is a fixed signer, not
    a rotation: moved to fixed-signer, INFORMATIONAL (PQ-17), from the study''s LOW. Booking is dormant (0 slots)
    and a live manager can open slots. Refuter agreed. Candidate: whose, action and whether bookSlot was ever used
    are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "097936e8e5f08e481d9d6d05045e398301b04cb0244b53eb51fdff78f240afec"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LobstarsBot.sol:79 fixes the signer and slot 17 holds it; bookSlot checks it (line 124); slot count 0 (slot 16) but two managers can open it; owner (nonce 5) adds managers; signer has no code"
  claims: "8b13c952782ab9947aaa0131369819ddd8a7f4da73e6f394556aa1f4ced76e98"
related: []
---

## What happens

Holders of a Lobstarbots NFT book a time slot only with a signature that ECDSA must recover to one signer address set at deployment. If that account takes real code, every booking fails. Holders cannot make it vouch. No booking slots are open now; a manager can open them.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0x8af8957e0dd7fd489aeaa3e942dee147ae76b3b2#code) accepts a booking only when ECDSA recovers the signer address written into the contract.

## Reviewer notes

### Mechanism

bookSlot (LobstarsBot.sol 117-135) requires the caller to own the token (line 119), a slot id between 1 and _bookingSlotsCount (line 118), and _isTrustedSigner (line 124), which compares ECDSA.recover(hash, signature) with _signerAddress (line 324). _signerAddress is initialised at line 79 to 0x542ea56f66bbce7a7704b96fb130f08c03306061 (storage slot 17 holds it at the block) and no other line of the source writes it; the contract is not a proxy, so only a new deployment changes the signer. At the block _bookingSlotsCount (slot 16, low 8 bytes above the salt) is 0, so every bookSlot call reverts at line 118 until a manager calls setBookingSlotsCount (lines 252-254). Two managers are set (slot 9 length 2), both accounts without code that have sent transactions; the owner 0x4c36…4677 is an account without code that can add managers. Amended text: holders need the key's signature and lose the booking when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Holds at the block: no ETH, and one token that advertises a website, the only one ever sent to it.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has no isValidSignature, 1271 or code-length test; the only recovery is line 324.
- Ruled out: a function that replaces the signer (the earlier row named addManager, addManagers and removeManagers): those change only the manager list in Manageable.sol; _signerAddress appears only at lines 79 and 324.
- Ruled out: a rated issue: the recovery goes through OpenZeppelin ECDSA with all gas, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: funds at stake: the contract holds 0 ETH and none of its own tokens; minting and withdrawMoney use no signature.
- Use: the contract has logged no SlotBooked event up to the block (Etherscan's log search), so nobody has booked yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: action filled in; the log question answered.
- 2026-12-28: #6034: a check reads what it holds.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
