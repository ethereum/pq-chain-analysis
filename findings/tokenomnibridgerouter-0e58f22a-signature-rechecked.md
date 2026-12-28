---
id: tokenomnibridgerouter-0e58f22a-signature-rechecked
format: 2
title: Stranded bridge deliveries stop when a signing validator takes real code
status: confirmed
severity: MEDIUM
justification: "A stranded delivery's signatures stop working, but the owner can move the tokens and other validators can sign again."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-25
block: 26707600
contract:
  address: "0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c"
  name: "TokenOmnibridgeRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaf2ce0189f46f5663715b0b9ed2a10ea924ab9b0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 3
  last: 2026-12-06
impact: liveness
action: "Have five validators without real code sign the stranded message again, or release its tokens with claimTokens."
evidence_level: source
checks:
- id: recover-fn
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 442
  has: function recover(bytes calldata message, bytes calldata signatures) external returns (DeliveryOutcome outcome) {
  says: recover replays a stranded message and re-checks the validator signatures
  for:
  - what
  - evidence-1
  - justification
- id: recover-verify
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 502
  has: _verifySignatures(validatorContract, message, signatures);
  says: recover re-checks the bridge validators' signatures before paying
  for:
  - what
  - evidence-1
  - justification
- id: recover-relayed
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 522
  has: if (!arbitraryMessageBridge.relayedMessages(messageIdentifier)) revert MessageNotRelayed();
  says: recover runs only after the bridge relayed the message
  for:
  - what
  - evidence-1
- id: recover-status
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 523
  has: if (!arbitraryMessageBridge.messageCallStatus(messageIdentifier)) revert MessageNotDelivered();
  says: the mediator call must have succeeded, as a stranded delivery does
  for:
  - what
  - notes
- id: verify-fn
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  lines:
  - 896
  - 900
  has: uint256 requiredSignatures = IBridgeValidators(validatorContract).requiredSignatures();
  says: the check reads the validator contract's required signature count
  for:
  - what
  - evidence-2
- id: verify-ecrecover
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  lines:
  - 921
  - 922
  has: address recovered = ecrecover(hash, v, r, s); if (recovered == address(0)) revert InvalidSignature();
  says: a signature by a validator whose account has real code recovers to zero and reverts
  for:
  - what
  - evidence-2
  - justification
- id: verify-isvalidator
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 923
  has: if (!IBridgeValidators(validatorContract).isValidator(recovered)) revert SignerNotValidator();
  says: each recovered signer must be a current validator
  for:
  - what
  - evidence-2
- id: claim-tokens
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 957
  has: function claimTokens(address _token, address _to) external onlyOwner {
  says: the router owner can move any token out as a rescue
  for:
  - action
  - justification
  - evidence-3
- id: claim-transfer
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/upgradeable_contracts/Claimable.sol
  lines:
  - 50
  - 53
  has: token.safeTransfer(_to, balance);
  says: claimTokens transfers the router's whole balance of the token
  for:
  - action
  - evidence-3
- id: required-sigs
  call: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  fn: requiredSignatures()(uint256)
  is: 5
  says: the bridge validator contract requires five signatures
  for:
  - what
  - evidence-2
- id: validator-count
  call: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  fn: validatorCount()(uint256)
  is: 8
  says: eight validators are configured, so one can be removed
  for:
  - action
  - justification
- id: validator-owner
  call: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  fn: owner()(address)
  is: '0x3ea02ef8a3956f69d23b5b30327e0f5e352e513f'
  says: the validator contract owner can add and remove validators
  for:
  - action
  - justification
- id: validator-impl
  call: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  fn: implementation()(address)
  is: '0x95b303987a60c71504d99aa1b13b4da07b0790ab'
  says: the validator contract is a proxy over an implementation
  for:
  - notes
  - action
- id: add-validator
  source: '0x95b303987a60c71504d99aa1b13b4da07b0790ab'
  file: BridgeValidators.sol
  line: 349
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator owner can add a validator
  for:
  - action
  - justification
- id: remove-validator
  source: '0x95b303987a60c71504d99aa1b13b4da07b0790ab'
  file: BridgeValidators.sol
  line: 354
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner can remove the validator whose account took real code
  for:
  - action
  - justification
- id: remove-rule
  source: '0x95b303987a60c71504d99aa1b13b4da07b0790ab'
  file: BridgeValidators.sol
  line: 238
  has: require(validatorCount() > requiredSignatures());
  says: a validator can be removed while the count exceeds the required signatures
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x3ea02ef8a3956f69d23b5b30327e0f5e352e513f'
  min: 1
  says: the validator owner account has sent transactions
  for:
  - action
  - notes
- id: router-owner
  call: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  fn: owner()(address)
  is: '0xaf2ce0189f46f5663715b0b9ed2a10ea924ab9b0'
  says: the router owner can call claimTokens
  for:
  - action
  - notes
- id: router-owner-nonce
  nonce: '0xaf2ce0189f46f5663715b0b9ed2a10ea924ab9b0'
  min: 1
  says: the router owner account is live
  for:
  - notes
- id: amb
  call: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  fn: validatorContract()(address)
  is: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  says: the bridge uses the validator contract that holds the five-of-eight set
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code; only its own code can vouch
  for:
  - what
  - justification
- id: first-five
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 911
  has: 'for (uint256 i = 0; i < requiredSignatures; i++) {'
  says: recover reads only as many signatures as the bridge requires, from the bytes its caller passes
  for: [what, evidence-2, justification, action, notes]
- id: caller-bytes
  source: '0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 442
  has: 'function recover(bytes calldata message, bytes calldata signatures) external'
  says: anyone may call recover and chooses which signatures to pass
  for: [what, action, justification, notes]
- id: router-owner-eoa
  code: '0xaf2ce0189f46f5663715b0b9ed2a10ea924ab9b0'
  is: empty
  says: the router's owner is a plain account
  for: [justification, notes]
sources:
- who: "skylenet:T-01a2ad2a-3061-715f-9494-63063fdbffa3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover re-checks five validator signatures after the relay; the caller may pass fresh ones from the other validators and the owner can release the tokens, so MEDIUM."
  claims: "87ff8e51f2775243b1395d5cfc906755d02ae2cee059af7d2ce6b4d5b112bd7f"
related: []
---

## What happens

The router pays a bridge delivery that got stuck by checking the validators' signatures on it a second time. If one of the five that signed has moved to real code since, those signatures fail. The recipient waits until enough other validators sign again or the router's owner moves the tokens.

## Evidence

- [TokenOmnibridgeBase](https://etherscan.io/address/0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c#code) recover re-checks the validator signatures with ecrecover before paying a stranded delivery; a zero recovery reverts.
- The bridge's validator contract [0x2fa878Ab](https://etherscan.io/address/0x2fa878Ab3F87CC1C9737Fc071108F904c0B0C95d#code) wants five of its eight validators to sign, so the other three can stand in for up to three that migrated.
- The router owner can call [claimTokens](https://etherscan.io/address/0x0e58f22a9fd1c7260d0add6eea809f49bf6fc75c#code) to move any token out to an address it picks; the router holds no priced tokens at the block.

## Reviewer notes

### Mechanism

recover (TokenOmnibridgeBase.sol 442) parses the message, requires the bridge to have relayed it and recorded the mediator call successful (_requireDeliveredByBridge, 514-524), calls _verifySignatures (502), then pays (_payRecoveredMessage, 543). _verifySignatures (896-931) reads requiredSignatures from the validator contract (5) and recovers each signature with ecrecover (921); a zero address reverts InvalidSignature (922), and each recovered signer must be a current validator (923). The bridge verified the same validators' signatures when it relayed the message, so this is a second check after the relay. If a validator's account has real code, its signature recovers to zero and recover reverts; the stranded tokens stay in the router. The router is not upgradeable. Its owner can claimTokens (957) to move any token out. The validator contract (an EternalStorageProxy at 0x2fa878Ab) has 5 required signatures of 8 validators, owned by 0x3eA02E; its implementation (0x95B30398) has onlyOwner addValidator and removeValidator (BridgeValidators.sol 349-355), so the owner can replace the migrated validator and fresh signatures from the new set pass _verifySignatures. No ERC-1271 path.

### Checks

- Header facts from the scaffold at block 26,707,600: 11,866 bytes, verified, not a proxy, owner 0xaf2ce..., value 0 ETH + 0 priced tokens.
- Bridge 0xe20E337D bridgeContract() = 0xd0764FAe; its validatorContract() = 0x2fa878Ab; requiredSignatures 5, validatorCount 8, owner 0x3eA02E (EOA nonce 2), implementation 0x95B30398, upgradeabilityOwner 0xDf5d16 (EOA nonce 0).
- Ruled out: ERC-1271: _verifySignatures calls ecrecover only (921-923).
- Ruled out: fixed gas: the ecrecover call forwards Solidity's remaining gas, so the amended price does not break it.
- Rated MEDIUM, not HIGH: the function stops for a message, but a rescue path still moves the money. Four of the eight validators would have to take real code before no fresh set of five signatures exists. Ruled out: locked for good: the owner's claimTokens moves the router's whole token balance, and the validator owner can add and remove validators (8 > 5).
- Activity: 3 calls in the 90 days to the block, last 2026-12-06 (fct_address_call_daily).

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26707600; found by the #5339 PQ-15 scan of code created in blocks 26,439,000 to 26,707,600.
- 2026-12-25: re-rated HIGH to MEDIUM on confirmation (#5375): one migrated validator doesn't stop recover for good, because its caller may pass five fresh signatures by the others, and the owner can release the tokens; impact set from funds-locked to liveness.
- 2026-12-26: #5638: to block 26,714,000 no token transfer has reached the router and it holds no ETH, so no recipient is waiting; none of the eight validators has code.
