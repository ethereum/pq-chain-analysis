---
id: blankgroupcollectionv2-38d6347c-fixed-signer
format: 2
title: Blank group stops admitting invitees if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; nothing replaces the owner and invitees cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  name: BlankGroupCollectionV2
  code: verified
  code_url: https://etherscan.io/address/0x00efe8715b45e5aeec6fbb16396e415da51346df#code
  proxy_of: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  copies: 1
  upgradeable: 'no'
  admin: '0xcd1efdd9e0c9cbb7149878252366c71159697677'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the group owner's account free of real code while invites are needed; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  file: home/mak/Documents/repos/blank/smart-contracts/contracts/libs/Signature.sol
  line: 29
  has: return ecrecover(message, v, r, s);
  says: recoverSigner calls ecrecover with all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  file: home/mak/Documents/repos/blank/smart-contracts/contracts/minter/BlankGroupCollectionV2.sol
  line: 667
  has: 'require(message.recoverSigner(signature) == owner, "Collection: signature is invalid");'
  says: addParticipant requires the invite to be signed by the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  file: home/mak/Documents/repos/blank/smart-contracts/contracts/minter/BlankGroupCollectionV2.sol
  line: 671
  has: require(msgSender != owner && msgSender == accounts[index]
  says: the caller must be a listed invitee and not the owner
  for:
  - evidence-1
  - what
- id: owner-set
  source: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  file: home/mak/Documents/repos/blank/smart-contracts/contracts/minter/BlankOwnable.sol
  lines:
  - 22
  - 29
  has: _owner = sender;
  says: _owner is written only in the internal initialize, behind the initializer modifier
  for:
  - evidence-2
  - justification
  - what
- id: initialized
  storage: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's Initializable flag is set, so initialize cannot run again
  for:
  - what
- id: no-transfer
  selector: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - evidence-2
  - justification
  - what
- id: no-renounce
  selector: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  fn: renounceOwnership()
  absent: true
  says: the implementation has no renounceOwnership
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x00efe8715b45e5aeec6fbb16396e415da51346df'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 check
  for:
  - notes
- id: owner
  call: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  fn: owner()(address)
  is: '0xcd1efdd9e0c9cbb7149878252366c71159697677'
  says: the group's owner at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xcd1efdd9e0c9cbb7149878252366c71159697677'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xcd1efdd9e0c9cbb7149878252366c71159697677'
  is: 131
  says: the owner account has sent 131 transactions
  for:
  - notes
- id: bad-sig
  call: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  data: '0x0057854d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Collection: signature is invalid'
  says: an invite signed by another key is refused
  for:
  - what
- id: members
  call: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  fn: totalParticipants()(uint256)
  is: 2
  says: the group has 2 members
  for:
  - evidence-3
  - what
- id: supply
  call: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  fn: totalSupply()(uint256)
  is: 1
  says: the group has minted 1 token
  for:
  - evidence-3
  - what
- id: name
  call: '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  fn: name()(string)
  is: Test group
  says: the group is named Test group
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38d6347c34bc2181ced7ed998797ab8330c8edbe'
  is: 0
  says: the group holds no ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched in the transaction; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38d6347c, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An NFT group that admits a member only on an invite the group''s owner signed. The owner is written
    once, in initialize, and nothing replaces it. The invitee sends the call and the owner may not, so nobody can
    make the owner''s account vouch: third-party, INFORMATIONAL, since only the refused invite is at stake. Fix:
    keep the owner''s account free of real code. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addParticipant compares ecrecover with owner(), written only in initialize; the caller must be an invitee, so nobody else can vouch; members and supply read at the block"
  claims: "f57c3e3599c371feef082c6969c630ecf19582e23e34bf7398b90ba10bf0fde1"
related: []
---

## What happens

This NFT group admits a new member only when the invitee sends an invite signed by the group's owner, set once at creation with no way to replace it. If the owner's account takes real code, invites fail; invitees send them and cannot make it vouch. It holds no ETH, has 2 members and 1 token.

## Evidence

- [addParticipant](https://repo.sourcify.dev/1/0x00efe8715b45e5aeec6fbb16396e415da51346df) requires the recovered signer to equal the owner and the caller to be an invitee other than the owner.
- The [owner](https://etherscan.io/address/0xcd1efdd9e0c9cbb7149878252366c71159697677) has no code; the contract has no function that changes it.
- [This group](https://etherscan.io/address/0x38d6347c34bc2181ced7ed998797ab8330c8edbe) is named Test group, has 2 members and 1 token.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of BlankGroupCollectionV2 (0x00efe871). addParticipant (lines 660-686) hashes the invite list, expiry, nonce and the contract, recovers the signer with ecrecover (Signature.sol line 29) and requires it to equal owner() (line 667). The caller must be the listed invitee and not the owner (line 671); it is then added as a member, which lets it mint (line 617). The owner is _owner of BlankOwnable, written only in the internal initialize (BlankOwnable lines 22-29) behind OpenZeppelin's initializer, and the clone is initialized (slot 0 is 1). BlankOwnable has no transferOwnership or renounceOwnership, and their selectors are absent from the implementation. The owner can only remove members (removeParticipants); it cannot add one directly. Under EIP-8151, once the owner's account has real code, ecrecover returns nothing for its invites unless its own code vouches in the same transaction; the invitee sends that transaction, so the key is a third party's: unfixed third-party. Existing members keep minting and moving tokens by direct calls; only new admissions stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the implementation.
- Ruled out: a way to replace the owner: no transferOwnership or renounceOwnership selector, and initialize cannot run again on an initialized clone (Initializable line 32).
- Ruled out: a direct path to admit a member: the owner may not call addParticipant (line 671), and no other function sets a member.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all gas (Signature.sol line 29).
- Ruled out: a fault that breaks by itself: nothing fails under the change unless the owner's account takes real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
