---
id: nftoneof-861ff7cf-signed-shortcut-lost
format: 2
title: OneofTest NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a user whose account takes real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  name: NFTOneof
  code: verified
  code_url: https://etherscan.io/address/0x861ff7cf5306ebe361d37a442502e897be40d854#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0db6854c93bf578f6fa2962decf92ed0d08474c1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call transfers and approvals directly, not by signed relay, once their accounts take real
  code.
evidence_level: source
checks:
- id: entry
  selector: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay entry point is in the runtime code
  for:
  - evidence-1
  - what
- id: recover
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  lines:
  - 1498
  - 1499
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: verify-req
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  line: 1468
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), 'Signer and signature do not match');
  says: executeMetaTransaction runs only when verify passes
  for:
  - evidence-1
- id: relay-sender
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  line: 1476
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: the relayed call runs on the contract with the user's address appended as sender
  for:
  - justification
  - what
- id: direct-sender
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  line: 1363
  has: sender = payable(msg.sender);
  says: outside a relayed call, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  line: 1685
  has: 'require(from == _msgSender() || isApprovedForAll(from, _msgSender()), ''ERC1155: caller is not owner nor
    approved'');'
  says: a holder moves its own tokens by calling safeTransferFrom directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  file: NFTOneof.sol
  line: 903
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: a holder sets an approval by calling setApprovalForAll directly
  for:
  - action
- id: no-1271
  bytecode: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: name
  call: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: name()(string)
  is: OneofTest
  says: the contract names itself OneofTest
  for:
  - what
- id: not-paused
  call: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: not-destroyed
  call: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: destroyed()(bool)
  is: 'false'
  says: the contract is not destroyed at the block
  for:
  - notes
- id: held-1
  call: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: ownerOf(uint256)(address)
  args:
  - '86844066927987146567678238756515930890292770866151361493056562613366615441409'
  is: '0xa4650af8995bfc86653d119d11f87cb1b40a75ec'
  says: an item of the first type is owned by a user, not by the contract
  for:
  - whose
- id: held-2
  call: '0x861ff7cf5306ebe361d37a442502e897be40d854'
  fn: ownerOf(uint256)(address)
  args:
  - '86844066927987146567678238756515930890292770866151361493056562613366615441410'
  is: '0x15f09e7119484a7443c796558e3c61340d483890'
  says: another item of the first type is owned by another user
  for:
  - whose
- id: owner-live
  nonce: '0x0db6854c93bf578f6fa2962decf92ed0d08474c1'
  min: 34
  says: the owner has sent transactions and can act
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-861ff7cf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Oneof ''OneofTest'' NFT: executeMetaTransaction runs a relayed call only when ecrecover returns
    the user (no ERC-1271); direct transfers and approvals stay open; not paused. LOW to INFORMATIONAL PQ-19. Refuter
    agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "afdc67caacc4159003e7db9357207830b7b811863f984f434b7dbc2d692d96f6"
related: []
---

## What happens

This OneofTest NFT contract runs a call a user signed with ECDSA, relayed by anyone, as if that user sent it. A user whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and the user can still call every function directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x861ff7cf5306ebe361d37a442502e897be40d854#code) requires the named user to equal the address ecrecover returns, with no ERC-1271 path.
- In the [verified source](https://etherscan.io/address/0x861ff7cf5306ebe361d37a442502e897be40d854#code), a direct call counts its caller as the sender, so transfers need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NFTOneof.sol, lines 1455-1480) builds the user's meta-transaction with its nonce, requires verify() to pass (line 1468), bumps the nonce and calls the contract itself with the user's address appended (line 1476). verify (lines 1491-1500) requires the named user to be non-zero and equal to ecrecover of the EIP-712 hash. msgSender (ContextMixin, lines 1354-1366) reads the appended address only when the caller is the contract itself; otherwise it returns msg.sender, so safeTransferFrom (line 1685), setApprovalForAll (lines 900-904), burn and the owner and creator functions are also open by direct call. Guards on the relayed functions: whenNotPaused and whenNotDestroyed; at block 26,438,999 paused() and destroyed() both return false. The owner 0x0db6...74c1 is an account without code that has sent 34 transactions, and can pause or destroy the contract (lines 1859-1869); destroy is one-way. The contract names itself OneofTest; three power-mint types exist and items of the first are held by two other addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a rated issue: the recovery is Solidity's ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replay and no recoveries for this address.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is executed in the call that checks it, with a nonce.
- Ruled out: a closed path: paused() and destroyed() return false at the block.
- Ruled out: unused implementation: not a proxy target; it holds its own state (types created, items owned by users).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
