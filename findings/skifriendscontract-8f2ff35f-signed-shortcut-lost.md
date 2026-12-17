---
id: skifriendscontract-8f2ff35f-signed-shortcut-lost
format: 2
title: Ski Friends NFT users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves its own account to real code loses relayed calls; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  name: SkiFriendsContract
  code: verified
  code_url: https://etherscan.io/address/0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68372a4d01e4261a5d60d81eabff6f712d09b7bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that relayed calls stop once their account takes real code, and that they can call the contract
  directly instead.
evidence_level: source
checks:
- id: name
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 1789
  has: ERC721Tradable("Ski Friends", "FSKI", _proxyRegistryAddress)
  says: the token is named Ski Friends in its constructor
  for:
  - what
- id: meta
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 407
  has: function executeMetaTransaction(
  says: executeMetaTransaction is the relayed entry
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 421
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call requires the named user's signature over the request
  for:
  - evidence-1
- id: ecrecover
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  lines:
  - 472
  - 473
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 436
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with any function the user signed, the user's address appended
  for:
  - what
- id: sender-direct
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 138
  has: sender = payable(msg.sender);
  says: for a call not made by the contract itself, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 1326
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a token by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 1284
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the token's owner approve by a direct call
  for:
  - action
  - evidence-2
- id: domain-set
  source: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  file: SkiFriendsContract.sol
  line: 1629
  has: _initializeEIP712(_name);
  says: the constructor sets the signing domain
  for:
  - what
- id: code
  code: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  has: 631626ba7e
  absent: true
  says: the runtime code never pushes the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xbaec506479b20c111d270bf2651f04a16118edacde4fdbc209ccd73dd3ad9943'
  says: the signing domain is set for Ski Friends, version 1, this address and chain 1, so signed requests can verify
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8f2ff35f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this NFT contract''s relayed call runs
    only when ECDSA recovers the user named in it; direct calls stay open. Live: nothing can pause the relay. The
    refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (407-441) needs ecrecover==user (463-479), no 1271 or pause; transferFrom/approve (1326, 1284) use _msgSender, which is msg.sender for direct calls (138)"
  claims: "13df43ce0eb25cb8b5ba447a6a86edb47ae40a68787571f9a7e156b5518e130a"
related: []
---

## What happens

This Ski Friends NFT runs any of its functions for a user who signs a relayed call with ECDSA, and nothing pauses that relay at the block. A user whose account takes real code loses that path (an EIP-7702 delegation keeps it); direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7#code) runs a call only if ecrecover of the signed request equals the user named in it; no ERC-1271.
- [transferFrom and approve](https://etherscan.io/address/0x8f2ff35f2e1b266d7b2a6c2c968ede84ea1327c7#code) check the direct caller, so a holder with real code still moves and approves its tokens itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 407-441) builds a request from nonces[userAddress], requires verify (lines 463-479), which requires a non-zero user and compares it with ecrecover of the EIP-712 hash, raises the user's nonce and calls the contract itself with the user's address appended. _msgSender (line 1773) reads that appended address when the caller is the contract itself (ContextMixin, lines 126-141), else msg.sender, so a relayed call acts as the user. The function has no pause, flag or window; its only state is the per-user nonce and the domain separator set once in the constructor (line 1629). Every relayed act is also open by a direct call (transferFrom, approve, setApprovalForAll, mintTo, and the owner functions renounceOwnership, transferOwnership, mintToAdmin, mintToBulkAdmin, openMinting, stopMinting, setPrice, withdrawAll). The signature is checked when the relayed call runs, so signing in advance does not help.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the verified source never calls isValidSignature and verify compares only with ecrecover (lines 463-479).
- Ruled out: a pause or window on the relayed path: executeMetaTransaction (lines 407-441) checks only the signature and the user's nonce.
- Ruled out: a not-in-use implementation: the contract sets its domain, payees and owner in its constructor (lines 1619-1630, 604-606), not in an initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
