---
id: message-beaa09bd-signed-shortcut-lost
format: 2
title: Message meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  name: Message
  code: verified
  code_url: https://etherscan.io/address/0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a#code
  copies: 1
  admin: '0xe94027e8db471bb90619669ad49f8328b09b6d02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell users to call the contract directly instead of through the relay before moving the signing account
  to real code.
evidence_level: source
checks:
- id: code-here
  code: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  is: contract
  bytes: 23937
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: relay-fn
  selector: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  file: Users/sterlingcrispin/code/ConceptualLandscapesCONCEPT/Messages/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  file: Users/sterlingcrispin/code/ConceptualLandscapesCONCEPT/Messages/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  file: Users/sterlingcrispin/code/ConceptualLandscapesCONCEPT/Messages/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 111
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is open to the account itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-beaa09bd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Message is an ERC-721 with a NativeMetaTransaction relay: executeMetaTransaction rebuilds the
    EIP-712 meta-transaction from the user nonce, requires verify(userAddress,...) which recovers with ecrecover
    and requires the signer to equal the user, then runs the call on this contract with the user appended as sender.
    PQ-19, INFORMATIONAL (the row was LOW): a user whose account takes real code loses the relay, and calling the
    contract directly keeps working, so nothing is locked. The refuter agreed: a foreign signature reverts, a correctly
    signed meta-transaction ran at the block, and token 1''s owner approved directly with no signature. The card
    cites approve (ERC721.sol line 111) and says only _msgSender functions run through the relay.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers with ecrecover and requires the signer to be the user (NativeMetaTransaction.sol:47,99), and approve is open to the account itself (ERC721.sol:111)."
  claims: "b589b29d99cee827073a1bcfd15e66f87754a18cd370321086b13b830af92425"
related: []
---

## What happens

Message runs a call for a user when the user signs it, and the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0xbeaa09bd815ab6d26242ad0c40dc77ac8a12066a#code) is open to the account itself, so the same act needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (Users/sterlingcrispin/code/ConceptualLandscapesCONCEPT/Messages/contracts/common/meta-transactions/NativeMetaTransaction.sol, line 33) builds the EIP-712 meta-transaction from the user nonce and the call data, requires verify(userAddress, ...) (line 47), which recovers the signer with ecrecover (line 99) and requires it to equal the user, then runs the call on this contract with the user appended as its sender (line 61). approve (111) acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the relay compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call, advancing the user nonce.
- Ruled out: A relayed call that the direct path cannot replace: the relay appends the user to the call, so only functions reading _msgSender() can run through it; a user who wants another function calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
