---
id: poligoonznft-d9de9824-signed-shortcut-lost
format: 2
title: PoligoonzNft meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  name: PoligoonzNft
  code: verified
  code_url: https://etherscan.io/address/0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b48a13bf76ece0fcd70aa24aab865972be23431'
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
  code: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  is: contract
  bytes: 18936
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: relay-fn
  selector: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  file: PoligoonzNft.sol
  line: 1458
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  file: PoligoonzNft.sol
  line: 1510
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  file: PoligoonzNft.sol
  line: 1472
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9'
  file: PoligoonzNft.sol
  line: 521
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
- who: r-d9de9824, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoligoonzNft is an ERC-721 with a NativeMetaTransaction relay: executeMetaTransaction passes
    the user to verify, which recovers with ecrecover and requires the signer to equal the user, then runs the call
    on this contract with the user appended as sender. PQ-19, INFORMATIONAL (the row was LOW): a user whose account
    takes real code loses the relay, and calling the contract directly keeps working, so nothing is locked. The
    refuter agreed: a bad signature reverts at the block, and token 1''s holder approved directly with no signature.
    The card cites approve (PoligoonzNft.sol line 521).'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers with ecrecover and requires the signer to be the user (PoligoonzNft.sol:1458,1509), and approve is open to the account (521)."
  claims: "a5707ea260d26a35d7fc42f6195f191df30e9a2b7c753513b397641029c4778b"
related: []
---

## What happens

PoligoonzNft runs a call for a user when the user signs it, and the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0xd9de9824a4b8a58bcdbfddd0d27b51f2787791c9#code) is open to the account itself, so a holder approves a spender with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (PoligoonzNft.sol, line 1444) builds the EIP-712 meta-transaction from the user nonce and the call data, requires verify(userAddress, ...) (line 1458), which recovers the signer with ecrecover (line 1510) and requires it to equal the user, then runs the call on this contract with the user appended as its sender (line 1472). mint (1581) acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the relay compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call, advancing the user nonce.
- Ruled out: A relayed call that the direct path cannot replace: the relay appends the user to the call, so only functions reading _msgSender() can run through it; a user who wants another function calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
