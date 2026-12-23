---
id: whitelister-8bb9d7e0-fixed-signer
format: 2
title: Whitelister stops whitelisting if its fixed backend key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users submit the fixed backend key's signature; once it takes real code it cannot vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  name: Whitelister
  code: verified
  code_url: https://etherscan.io/address/0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the backend account free of real code, or deploy a new Whitelister with a new backend key before that
  account migrates.
evidence_level: source
checks:
- id: whole
  source: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  file: browser/Whitelister.sol
  lines:
  - 11
  - 29
  has: contract Whitelister { SupportsWhitelisting private target_contract; address private backend; constructor
    (address _target, address _backend) public { target_contract = SupportsWhitelisting(_target); backend = _backend;
    } function ecrecover1(bytes32 msgHash, bytes32 r, bytes32 s, uint8 v) public pure returns (address ret) { ret
    = ecrecover(msgHash, v, r, s); } function submit(bytes32 r, bytes32 s, uint8 v) external { bytes32 assertion
    = keccak256(abi.encodePacked(msg.sender)); require(ecrecover(assertion, v, r, s) == backend); target_contract.addToWhiteList(msg.sender);
    }
  says: the complete contract body has only the constructor, a pure helper and submit; no later function writes
    storage
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  file: browser/Whitelister.sol
  lines:
  - 16
  - 19
  has: backend = _backend;
  says: the constructor sets the backend address once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: submit
  source: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  file: browser/Whitelister.sol
  lines:
  - 25
  - 29
  has: function submit(bytes32 r, bytes32 s, uint8 v) external { bytes32 assertion = keccak256(abi.encodePacked(msg.sender));
    require(ecrecover(assertion, v, r, s) == backend); target_contract.addToWhiteList(msg.sender); }
  says: submit recovers the signer of the caller's hash, requires it to equal backend, then whitelists the caller;
    it never calls backend
  for:
  - evidence-1
  - justification
  - what
- id: assertion
  source: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  file: browser/Whitelister.sol
  line: 26
  has: bytes32 assertion = keccak256(abi.encodePacked(msg.sender));
  says: the signed message is the hash of the caller's address
  for:
  - evidence-1
- id: no-setbackend
  selector: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  fn: setBackend(address)
  absent: true
  says: the contract has no setBackend function
  for:
  - action
  - justification
- id: no-1271
  selector: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: slot0
  storage: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000f8e30096dd15ce4f47310a20edd505b42a633808'
  says: slot 0 holds the target contract 0xf8e3...3808
  for:
  - what
- id: slot1
  storage: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000bfcb12048bd3bc0e894b5587045d4fe770a4a16b'
  says: slot 1 holds the backend address 0xbfcb...a16b
  for:
  - action
  - evidence-2
  - what
- id: backend-code
  code: '0xbfcb12048bd3bc0e894b5587045d4fe770a4a16b'
  is: empty
  says: the backend account has no code at the block
  for:
  - evidence-2
  - what
- id: backend-nonce
  nonce: '0xbfcb12048bd3bc0e894b5587045d4fe770a4a16b'
  is: 0
  says: the backend account has sent no transaction
  for:
  - evidence-2
- id: test-recover
  call: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  fn: ecrecover1(bytes32,bytes32,bytes32,uint8)(address)
  args:
  - '0x528b55564e8518548e42b534da3a526179b820f264ee7c6929d00b0b6a31cfc2'
  - '0x71915f7d5434dc475f80bfb2830a1c4bcf70bae623fa2a05b289bbb9d811fd47'
  - '0x70deb39607e690632cc2fdd3b86d96d8ee99ab183bedd74e859d4b37f9beba9b'
  - 27
  is: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: a test signature over the caller's hashed address recovers to the test key through ecrecover1
  for:
  - evidence-2
- id: submit-bad
  call: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  fn: submit(bytes32,bytes32,uint8)()
  args:
  - '0x71915f7d5434dc475f80bfb2830a1c4bcf70bae623fa2a05b289bbb9d811fd47'
  - '0x70deb39607e690632cc2fdd3b86d96d8ee99ab183bedd74e859d4b37f9beba9b'
  - 27
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: today submit with a signature from another key reverts
  for:
  - evidence-2
  - what
- id: submit-good
  call: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  fn: submit(bytes32,bytes32,uint8)()
  args:
  - '0x71915f7d5434dc475f80bfb2830a1c4bcf70bae623fa2a05b289bbb9d811fd47'
  - '0x70deb39607e690632cc2fdd3b86d96d8ee99ab183bedd74e859d4b37f9beba9b'
  - 27
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the backend slot set to the test key, submit succeeds end-to-end and adds the caller on the target
  for:
  - evidence-2
  - what
- id: target-admin
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9cc798953f1657230a000cfd0cfb877f321fc37733bbdaba923c800c0f6f63b6'
  - '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  is: true
  says: the Whitelister holds the target's whitelist admin role
  for:
  - evidence-3
  - what
- id: role-admin
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0af0c3ebe77999ca20698e1ff25f812bf82409a59d21ca15a41f39e0ce9f2500'
  is: '0x9cc798953f1657230a000cfd0cfb877f321fc37733bbdaba923c800c0f6f63b6'
  says: the target's WHITELIST role is administered by WHITELIST_ADMIN
  for:
  - notes
- id: target-add
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: addToWhiteList(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad'
  is: 0x
  says: the target accepts addToWhiteList from the Whitelister
  for:
  - evidence-3
  - what
- id: target-add-other
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: addToWhiteList(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'AccessControl: sender must be an admin to grant'
  says: a caller other than the whitelist admin cannot add itself directly
  for:
  - evidence-3
- id: target-whitelist
  source: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  file: browser/ConvergentAuction.sol
  lines:
  - 1091
  - 1095
  has: grantRole(WHITELIST, account);
  says: addToWhiteList grants the WHITELIST role
  for:
  - evidence-3
  - what
- id: target-bid
  source: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  file: browser/ConvergentAuction.sol
  line: 1097
  has: function create_bid(uint64 amount, uint16 price) external whenAuctionGoing {
  says: create_bid is gated on the auction running
  for:
  - what
- id: target-role
  source: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  file: browser/ConvergentAuction.sol
  line: 1104
  has: 'require(hasRole(WHITELIST, _sender), "AccessControl: only white list address can join the auction");'
  says: create_bid requires the caller to hold the WHITELIST role
  for:
  - what
- id: auction-ended
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: auctionEnded()(bool)
  is: true
  says: the target auction has ended at the block
  for:
  - evidence-3
  - what
- id: start-time
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: _start_time()(uint256)
  is: 1599336000
  says: the auction started on 5 September 2020
  for:
  - what
- id: target-end
  source: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  file: browser/ConvergentAuction.sol
  line: 1085
  has: return block.timestamp > _start_time + (7 * dayish);
  says: the auction ends seven days after its start time
  for:
  - what
- id: bidding-phase
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: isInBiddingPhase()(bool)
  is: false
  says: the target bidding phase is over
  for:
  - evidence-3
  - what
- id: submission-phase
  call: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  fn: isInSubmissionPhase()(bool)
  is: false
  says: the target submission phase is over
  for:
  - evidence-3
  - what
- id: target-start
  source: '0xf8e30096dd15ce4f47310a20edd505b42a633808'
  file: browser/ConvergentAuction.sol
  line: 1056
  has: _start_time = start_time;
  says: the constructor assigns the auction start time
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched earlier, warm or cold;
    a 7702 delegation still recovers
  for:
  - evidence-1
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8bb9d7e0, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelister is a PQ-17 migration notice (INFORMATIONAL, liveness): submit recovers the backend''s
    ECDSA signature over msg.sender against the backend set in the constructor and calls addToWhiteList on the fixed
    target; the target auction ended in 2020 so the role no longer gates bidding, and the card states it; submit
    is open at the block. The caller sends and cannot make the backend vouch, so unfixed third-party. Refuter agreed;
    no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit recovers the fixed backend's ECDSA signature over msg.sender and whitelists it on the target; the caller sends and cannot make the backend vouch, so unfixed third-party; checks pass."
  claims: "2143eaeac5e7ee0d5eab44cf331fa763737f397f77ac412f5c27b6e06ec68819"
related: []
---

## What happens

Whitelister whitelists a caller on its fixed target on a signature from the fixed backend key over that caller's address. The target auction ended in 2020, so the whitelist no longer gates bidding. If the backend takes real code, submit reverts: the caller loses and cannot make the key vouch.

## Evidence

- [The source](https://etherscan.io/address/0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad#code) sets backend once and compares ecrecover of the caller's hash with it; an EIP-7702 delegation keeps working.
- [At the block](https://etherscan.io/address/0x8bb9d7e0af2e6547dd51e716b058393fff87c7ad) the backend has no code; a call with a test signature reverts and passes with the backend slot set to that key.
- [The target](https://etherscan.io/address/0xf8e30096dd15ce4f47310a20edd505b42a633808) has ended its auction: bidding and submission are over, and addToWhiteList needs its whitelist admin role.

## Reviewer notes

### Mechanism

Whitelister stores two addresses in slots 0 and 1: target_contract 0xf8e3...3808 and backend 0xbfcb...a16b, both set once in the constructor (Whitelister.sol 16-19). The source has only a pure helper ecrecover1 (21-23) and submit (25-29). submit hashes msg.sender, recovers the signer with ecrecover, requires it to equal backend, then calls target_contract.addToWhiteList(msg.sender); it never calls the backend address. On the target (ConvergentAuction.sol), addToWhiteList (1091-1095) grants the WHITELIST role to a caller holding WHITELIST_ADMIN (role admin at 1054); Whitelister holds that role and its call succeeds. create_bid (1097-1106) checks WHITELIST and requires the auction running; no other function reads the role. At the block auctionEnded() is true (start 1599336000, 5 September 2020, plus seven days), so the role no longer gates bidding. Under the amended EIP-8151 ecrecover returns nothing for an account with real code unless its own code vouched earlier; a 7702 delegation still recovers. The caller sends submit, whose transaction never calls the backend, so its code cannot run first to vouch; warming changes only the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the backend: submit calls ecrecover directly and the runtime has no isValidSignature selector (no-1271); the submit body never calls the backend.
- Ruled out: a setter or upgrade for the backend: the complete contract body (whole) has only the constructor, ecrecover1 and submit; setBackend is absent (no-setbackend); the contract is not a proxy and has no owner or admin.
- Ruled out: a direct path for users: addToWhiteList reverts from another caller with 'AccessControl: sender must be an admin to grant' (target-add-other) and succeeds from the Whitelister, which holds WHITELIST_ADMIN (target-admin, role-admin).
- Ruled out: closed for good: submit succeeds at the block with the backend slot overridden to a test key (submit-good), and the target grants the role (target-add). The auction ended and _start_time is set only in the constructor (target-start, target-end), so the role no longer gates bidding, but the signed path is open.
- Ruled out: PQ-15: the signature is checked in the call that whitelists the caller, not later.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas (no PQ-14).
- Ruled out: a signer that can send the checking call itself: the signature is over msg.sender and the caller is whitelisted (assertion, submit), so the backend cannot whitelist a user by sending the call.
- Ruled out: activity and holdings: the dossier has no use leads and no log scan was run; value.usd is 0 from the tool's facts, and no claim about unpriced tokens is made.
- Ruled out: copies: the dossier lists none; this row is this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
