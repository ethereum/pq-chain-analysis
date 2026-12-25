---
id: contract-67c408ec-fixed-signer
format: 2
title: 'Bid escrow bidders'' ETH locks if its fixed signing key takes code'
status: candidate
severity: CRITICAL
justification: 'Bidders submit the key''s signature; it cannot vouch in their transactions, and the key is fixed in the code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x67c408ec6aafa34f3d6a5eda72244779be7d91b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Settle every open bid before moving the signing account to real code; the key is fixed in the code and cannot
  be replaced.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  has: 600060018285888860405160008152602001604052604051610d12949392919061125b565b6020604051602081039080840390855afa158015610d34573d6000803e3d6000fd5b50505060206040510351905073f3f78a32b36299364aca311adf3b9eb91fddabe673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the signature is recovered by a staticcall to precompile 0x01 and the result compared with a PUSH20 constant,
    not a stored value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  has: 60003560e01c80638da5cb5b1161004e5780638da5cb5b146100c4578063912f6e36146100ef578063f1706a921461010b578063f2fde38b1461012757610070565b80634835df991461007557806351ae257c14610091578063715018a6146100ad575b600080fd
  says: 'the dispatcher has exactly seven selectors: four bid functions and three ownership ones; anything else
    reverts'
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: makebid
  bytecode: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  has: 5b61075860008634878787610cbb565b610797576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161078e90611380565b60405180910390fd5b60018160000160006101000a81548160ff021916908360038111156107bf576107be611608565b5b02179055503481600101819055
  says: makeBid checks the signature over the sent ETH and stores msg.value as the bid amount
  for:
  - what
  - whose
- id: cancel
  bytecode: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  has: 60003373ffffffffffffffffffffffffffffffffffffffff16826001015460405161047c906111dd565b60006040518083038185875af1
  says: cancelBid sends the stored bid amount to the caller
  for:
  - what
  - whose
- id: claim
  bytecode: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  has: 5b73f3f78a32b36299364aca311adf3b9eb91fddabe673ffffffffffffffffffffffffffffffffffffffff1682604051610a81906111dd565b60006040518083038185875af1
  says: claimBid sends a fee to the same constant address
  for:
  - what
- id: owner
  call: '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the owner is the same address as the signing key
  for:
  - action
- id: signer
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the signing account has no code at the block
  for:
  - justification
- id: live
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 1145
  says: the signing key has sent 1,145 transactions and is live
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x67c408ec6aafa34f3d6a5eda72244779be7d91b9'
  is: 0
  says: the escrow holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-67c408ec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''none withdraws ETH'' is false, cancelBid refunds the bid to the caller and claimBid
    pays it out; it should say no function sets a signer and no owner function moves ETH (the card was edited after
    this answer)'
- who: reader-18, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bid escrow: all four bid functions (make, raise, cancel and claim a bid) check
    a signature against one key fixed in the code (0xf3f78a32), with no setter. Re-rated from HIGH to INFORMATIONAL
    (PQ-17, migration notice): nothing breaks unless that key''s account moves to real code; then every bid function
    reverts. It holds 0 ETH at the block. The refuter''s objection holds: cancelBid refunds and claimBid pays out
    ETH, so I changed the second Evidence bullet from ''none sets a signer or withdraws ETH'' to ''none sets a signer,
    and no ownership function moves ETH''. I also changed impact from liveness to funds-locked: since cancelBid''s
    refund needs the signer too, bids held when the key moves would be locked. The refuter''s answer is kept as
    refute-before-edit.json.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The signer is fixed (set in the constructor, or a constant in the code) with no setter and no ERC-1271 path, and the signers have no code, so nothing breaks until a key holder moves its account to code: a migration notice (INFORMATIONAL, PQ-17). Holdings and the bid and payout functions are described as the checks show."
  claims: "423e4c66745ad615e3083c2bcfdbd980cc2b1e94fcc0a1ec7c0721c0634ca883"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "1b6e78c61a8a18f9f74f85bd7ef6077a1c13ec916277d4c38c7103a01de94a00"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 9 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "08a66baea4d04040c4535f17b0b6cfc4915999426cc4d170691051ef8fc82b48"
related: []
---

## What happens

This escrow takes ETH bids; each bidder sends its own make, raise, cancel or claim with an ECDSA signature from one key written into its code. If that key's account takes real code, it recovers nothing in the bidder's transaction, so every bid function reverts and nothing can replace the key.

## Evidence

- [The bytecode](https://etherscan.io/address/0x67c408ec6aafa34f3d6a5eda72244779be7d91b9#code) compares the recovered address with the constant 0xf3f78a32b36299364aca311adf3b9eb91fddabe6, read from no storage.
- [The dispatcher](https://etherscan.io/address/0x67c408ec6aafa34f3d6a5eda72244779be7d91b9#code) has seven functions: four bid functions and three ownership ones; none sets a signer, and no ownership function moves ETH.

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.7). Selectors: makeBid 0x912f6e36, upBid 0x4835df99, cancelBid 0x51ae257c, claimBid 0xf1706a92, plus owner, transferOwnership, renounceOwnership; calls with fewer than 4 bytes or other selectors revert. Each bid function checks the bid state (mapping at slot 1), then the helper at 0x0cbb hashes (type, bid id, amount, msg.sender), calls ecrecover (precompile 0x01, all gas) and returns recovered == PUSH20 0xf3f78a32b36299364aca311adf3b9eb91fddabe6. makeBid (type 0) stores msg.value as the bid; upBid (type 3) adds msg.value; cancelBid (type 2) sends the whole bid to msg.sender; claimBid (type 1) sends 85% to msg.sender and 15% (amount/100*15) to the same constant address. The owner (storage slot 0, the same address as the signer) can only transfer or renounce ownership; no function writes a signer, withdraws ETH or delegatecalls (the DELEGATECALL byte the tool saw lies in the metadata after INVALID at 0x1870). The signer account has no code and nonce 1,145 at the block. Amended text: the cancel pays the caller (cancel), so the bidder sends; the key's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: the helper at 0x0cbb only compares the ecrecover result with the constant; no EXTCODESIZE in the runtime code.
- Ruled out: A direct path without a signature: every bid function calls the helper; owner functions only change ownership.
- Ruled out: A break with nobody migrating: ecrecover gets all gas (GAS before STATICCALL), so the higher price does not fail it.
- Ruled out: Funds at stake now: the address holds 0 ETH at the block, so no bid holds ETH; impact is liveness. Bids made later would lock if the key moved to real code.
- Ruled out: Use: the dossier has no activity data for this address; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
