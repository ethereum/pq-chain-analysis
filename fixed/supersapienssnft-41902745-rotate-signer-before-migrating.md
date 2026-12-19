---
id: supersapienssnft-41902745-rotate-signer-before-migrating
format: 2
title: Ticket mints stop once the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner key must be replaced before its account takes real code, or ticket mints stop.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  name: supersapienssnft
  code: verified
  code_url: https://etherscan.io/address/0x419027459b98465ac091066c01818c8b3c4e7ac0#code
  copies: 3
  family: 86f6d42b500483df31bf36f4caa22985
  upgradeable: 'no'
  admin: '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Move ownership to a new key with transferOwnership before the current owner's account takes real code.
evidence_level: source
checks:
- id: mint-recover
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 2556
  has: address headSigner = ECDSA.recover(headHash, mintTicket.headSig);
  says: the ticket's head signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: head-owner
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 2542
  has: require(headSigner == owner() && bodySigner == mintTicket.bodySigner, "invalid signanature");
  says: the recovered head signer must equal the contract's owner
  for:
  - evidence-1
  - justification
  - what
- id: sel-mint
  selector: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: mintWithTicket((uint256,uint256,uint256,address,bytes,bytes,bytes))
  says: the running code has the ticket mint entry
  for:
  - evidence-1
  - what
- id: mint-tokens
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 2544
  has: _mintTokens(mintTicket.num);
  says: a ticket mint creates the tokens it names
  for:
  - what
- id: window
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: getOpenCloseSetting()(uint256[6])
  is:
  - 1671879600
  - 1671884160
  - 1671496200
  - 1671858000
  - 1671253200
  - 1675177140
  says: the ticket window runs from 17 December 2022 to 31 January 2023
  for:
  - evidence-3
  - what
- id: closed
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: mintWithTicket((uint256,uint256,uint256,address,bytes,bytes,bytes))()
  args:
  - - 1
    - 1
    - 1
    - '0x0000000000000000000000000000000000000001'
    - 0x
    - 0x
    - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts: true
  says: a ticket mint reverts at the block
  for:
  - what
- id: reopened
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: mintWithTicket((uint256,uint256,uint256,address,bytes,bytes,bytes))()
  args:
  - - 1
    - 1
    - 1
    - '0x0000000000000000000000000000000000000001'
    - 0x
    - 0x
    - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x419027459b98465ac091066c01818c8b3c4e7ac0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000001c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000001d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature length'
  says: with the window zeroed the call passes it and fails in the recovery
  for:
  - what
- id: zero-call
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: mintWithTicket((uint256,uint256,uint256,address,bytes,bytes,bytes))()
  args:
  - - 1
    - 1
    - 1
    - '0x0000000000000000000000000000000000000001'
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x419027459b98465ac091066c01818c8b3c4e7ac0':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000001c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000001d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a ticket whose recovery returns no address reverts
  for:
  - what
- id: update-settings
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  lines:
  - 2597
  - 2621
  has: _ticketOpenDt = openCloseSetting[4];
  says: updateSettings, onlyOwner, writes both ticket window fields
  for:
  - evidence-3
  - what
- id: owner-now
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: owner()(address)
  is: '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  says: the stored key the code checks is 0xb8e0...f90 at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: owner-slot
  storage: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x000000000000000000000000b8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  says: the owner is the address held in storage slot 8
  for:
  - notes
- id: owner-code
  code: '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  min: 1
  says: the owner's account has sent transactions
  for:
  - what
- id: transfer-owner
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  lines:
  - 199
  - 201
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership hands ownership to a new account, and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-transfer
  selector: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: transferOwnership(address)
  says: the running code has the owner hand-over entry
  for:
  - action
- id: ecrecover
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 1182
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover opcode
  for:
  - what
- id: zero-check
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 1183
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - what
- id: zero-revert
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 1057
  has: 'revert("ECDSA: invalid signature");'
  says: the error reverts the call
  for:
  - what
- id: no-1271
  bytecode: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  has: 1626ba7e
  absent: true
  says: the running code has no ERC-1271 entry
  for:
  - justification
- id: no-proxy
  storage: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces this code
  for:
  - notes
- id: supply
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: totalSupply()(uint256)
  is: 4460
  says: 4,460 NFTs are minted at the block
  for:
  - notes
- id: cap
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: getMaxNumSetting()(uint256[7])
  is:
  - 0
  - 5
  - 5
  - 5
  - 7000
  - 4000
  - 3500
  says: the total supply cap is 7,000
  for:
  - notes
- id: minter-owner
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbe6a453fdd049461aaa0af9a3f749ab4b8f74b99e5f20df66f381f07e8a3cf5b'
  - '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  is: true
  says: the owner holds the minter role and can mint without a signature
  for:
  - notes
- id: admin-owner
  call: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90'
  is: false
  says: the owner does not hold DEFAULT_ADMIN_ROLE, so it cannot grant or revoke roles
  for:
  - notes
- id: setup-role
  source: '0x419027459b98465ac091066c01818c8b3c4e7ac0'
  file: supersapienssnft.sol
  line: 2335
  has: _setupRole(ADMIN_MINTER_ROLE, _msgSender());
  says: the constructor sets only the minter role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41902745, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: supersapienssnft (verified, 15,718 bytes): mintWithTicket and mintForAllowListSale recover a head
    signer with ECDSA and require it to equal owner(), a code-less account (nonce 220) that transferOwnership replaces;
    the body signer is supplied by the caller, not stored, and no role can be granted because only the minter role
    was set up and nobody holds DEFAULT_ADMIN_ROLE. Kept PQ-17, INFORMATIONAL, impact liveness: the ticket window
    closed in January 2023 but updateSettings (onlyOwner) rewrites both dates and 2,540 of the 7,000 cap remain,
    so the path is dormant and reopenable rather than closed; nothing is held at this address. Fix: transfer ownership
    to a replacement key before the owner''s account takes real code. Corrections: the queue''s grantRole/revokeRole
    claim is wrong, the key is the owner. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the owner and its empty code, the source lines for both recoveries and the head-signer comparison with owner(), the onlyOwner transferOwnership and updateSettings, the window and cap reads, the zero-recovery revert, the mint-with-ticket revert and the window-cleared probe, and the absence of any grantable role. PQ-17 INFORMATIONAL follows: a stored owner key with a live setter whose migration stops ticket mints."
  claims: "4802fafe3124e1f79f628d9b80db34a1aefe854375576f6e6db3cb766a5eccc5"
related: []
---

## What happens

This contract mints NFTs, and a ticket mint needs a signature from the contract's owner. The ticket window is closed at the block, but the owner can reopen it. If the owner's account takes real code, ticket mints revert until ownership moves to a new key; an EIP-7702 delegation still works.

## Evidence

- [mintWithTicket](https://etherscan.io/address/0x419027459b98465ac091066c01818c8b3c4e7ac0#code) recovers the head signer with ECDSA and requires it to equal the owner.
- [The owner](https://etherscan.io/address/0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90) has no code at the block, and transferOwnership can hand ownership to a new key.
- [The ticket window](https://etherscan.io/address/0x419027459b98465ac091066c01818c8b3c4e7ac0#code) closed on 31 January 2023, and updateSettings, which only the owner can call, sets it again.

## Reviewer notes

### Mechanism

mintWithTicket (2519-2529) applies the ticket window (2521) and the supply cap (2522), then _mintWithTicket (2537-2545) calls _recoverSigners (2547-2578): the head signer is recovered with ECDSA over the body signer's address (2556) and the body signer over the ticket fields (2575), and the mint reverts unless headSigner == owner() (2542); the body signer is compared with the address the caller supplies, so it names no stored key. owner() is Ownable's _owner in slot 8, 0xb8e0ebf2f852dec4c86ac5bd2208a96032200f90 at the block, an account with no code and nonce 220. transferOwnership (199-201) writes it, onlyOwner. OpenZeppelin's ECDSA.recover turns a zero answer from ecrecover (1182) into an error (1183-1185) and reverts (1057), so an owner with real code makes every ticket mint revert. The window is closed at the block (ticketCloseDt 1675177140) and updateSettings (2597-2624, onlyOwner) rewrites both fields (2620-2621); with slots 28 and 29 zeroed, the same call passes the window and reverts in the recovery. Roles cannot replace the key: the constructor sets only ADMIN_MINTER_ROLE (2335) and nothing else grants a role, so DEFAULT_ADMIN_ROLE has no holder and grantRole and revokeRole (926, 941) cannot be called; the row's grantRole/revokeRole claim is wrong, and owner() is the key to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the running code has no 0x1626ba7e selector, and the source recovers with ECDSA only (2556, 2575).
- Ruled out: a fixed gas amount: the source calls the ecrecover opcode (1182), not the precompile with a gas operand.
- Ruled out: the key unset or already an account with real code: owner() is 0xb8e0...f90 and that account has no code.
- Ruled out: the path closed for good: the window closed in January 2023, but updateSettings is onlyOwner, writes both fields (2620-2621), and the owner is a live account with no code.
- Ruled out: the supply cap closing the path: 4,460 of 7,000 minted, so 2,540 remain.
- Ruled out: an upgrade replacing the code: the EIP-1967 implementation slot is empty.
- Ruled out: a signature re-checked later: both are checked in the call that mints, and the window is closed at the block, so no ticket is outstanding; the owner can also void outstanding tickets by handing ownership to a new key.
- Ruled out: a direct call for the same act: the owner holds ADMIN_MINTER_ROLE and can mint with mint(to,tokenId) (2404-2414), but that mints a chosen token id and does not redeem a ticket.
- Ruled out: the body signer as the stored key: it is compared with the address the caller supplies (2542), not a stored value.
- Ruled out: a replay: the study's record holds no replay for this code, so the card rests on source and calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
