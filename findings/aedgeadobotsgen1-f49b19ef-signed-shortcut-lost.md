---
id: aedgeadobotsgen1-f49b19ef-signed-shortcut-lost
format: 2
title: AEdgeAdobotsGen1 meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  name: AEdgeAdobotsGen1
  code: verified
  code_url: https://etherscan.io/address/0xf49b19ef21d45c7f70c007f2520a5b0698233f49#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb36d436793f54303f49afa309a4793306aeb64ae'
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
  code: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  is: contract
  bytes: 19224
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: relay-fn
  selector: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0xf49b19ef21d45c7f70c007f2520a5b0698233f49'
  file: erc721a/contracts/ERC721A.sol
  line: 352
  has: function approve(address to, uint256 tokenId) public override {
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
- who: r-f49b19ef, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AEdgeAdobotsGen1 is an ERC-721A with a NativeMetaTransaction relay: executeMetaTransaction rebuilds
    the EIP-712 meta-transaction from the user nonce, requires verify(userAddress,...) which recovers with ecrecover
    and requires the signer to equal the user, then runs the call on this contract with the user appended as sender.
    PQ-19, INFORMATIONAL (the row was LOW): a user whose account takes real code loses the relay, and calling the
    contract directly keeps working, so nothing is locked. The refuter agreed: a foreign signature reverts, token
    1''s owner approved directly at the block, and the code has no ERC-1271 selector. The card cites approve (ERC721A.sol
    line 352).'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers with ecrecover and requires the signer to be the user (NativeMetaTransaction.sol:46-49,96-104), and approve is open to the account (ERC721A.sol:352)."
  claims: "930419703b72e568e20e6e81262e1876c578684c6f25175533ad4d80a4d3a5a9"
related: []
---

## What happens

AEdgeAdobotsGen1 runs a call for a user when the user signs it, and the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0xf49b19ef21d45c7f70c007f2520a5b0698233f49#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0xf49b19ef21d45c7f70c007f2520a5b0698233f49#code) is open to the account itself, so the same act needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/common/meta-transactions/NativeMetaTransaction.sol, line 33) builds the EIP-712 meta-transaction from the user nonce and the call data, requires verify(userAddress, ...) (line 47), which recovers the signer with ecrecover (line 99) and requires it to equal the user, then runs the call on this contract with the user appended as its sender (line 61). approve (352) acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the relay compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call, advancing the user nonce.
- Ruled out: A relayed call that the direct path cannot replace: the relay appends the user to the call, so only functions reading _msgSender() can run through it; a user who wants another function calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
