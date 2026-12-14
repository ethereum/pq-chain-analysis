---
id: zooethereum-b0976f5b-signed-shortcut-lost
format: 2
title: Zooethereum meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  name: Zooethereum
  code: verified
  code_url: https://etherscan.io/address/0xb0976f5b655e0840f455c683d519671ca06325f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d23efb68457e9e54c12afe819c86e4794c38318'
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
  code: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  is: contract
  bytes: 11325
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: relay-fn
  selector: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  file: Zooethereum.sol
  line: 409
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  file: Zooethereum.sol
  line: 461
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  file: Zooethereum.sol
  line: 423
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0xb0976f5b655e0840f455c683d519671ca06325f9'
  file: Zooethereum.sol
  line: 1270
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
- who: r-b0976f5b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zooethereum is an ERC-721 with a NativeMetaTransaction relay: executeMetaTransaction rebuilds
    the EIP-712 meta-transaction from the user nonce, requires verify(userAddress,...) which recovers with ecrecover
    and requires the signer to equal the user, then runs the call on this contract with the user appended as sender.
    PQ-19, INFORMATIONAL (the row was LOW): a user whose account takes real code loses the relay, and calling the
    contract directly keeps working, so nothing is locked. The refuter agreed: a fresh key''s signature ran the
    relay, a changed user reverted, and token 1''s owner approved by a direct call with no signature. The card cites
    the ERC-721 approve (Zooethereum.sol line 1270) and says in ruled_out that only _msgSender functions run through
    the relay.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers with ecrecover and requires the signer to be the user (NativeMetaTransaction.sol:47,99), and approve is open to the account itself (Zooethereum.sol:1270): a real signature ran the relay at the block."
  claims: "b49d0a927348b8447df42b3fa0631034544e07f89e52573ecf06f8983448b7d2"
related: []
---

## What happens

Zooethereum runs a call for a user when the user signs it, and the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0xb0976f5b655e0840f455c683d519671ca06325f9#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0xb0976f5b655e0840f455c683d519671ca06325f9#code) is open to the account itself, so a holder approves a spender with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (Zooethereum.sol, line 395) builds the EIP-712 meta-transaction from the user nonce and the call data, requires verify(userAddress, ...) (line 409), which recovers the signer with ecrecover (line 461) and requires it to equal the user, then runs the call on this contract with the user appended as its sender (line 423). mint (7) acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the relay compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call, advancing the user nonce.
- Ruled out: A relayed call that the direct path cannot replace: the relay appends the user to the call, so only functions reading _msgSender() can run through it; a user who wants another function calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
