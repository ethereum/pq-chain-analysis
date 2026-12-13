---
id: nativebridge-22af8321-rotate-signer-before-migrating
format: 2
title: Unlock validators must rotate keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A validator's signature stops counting once its account takes real code; the owner can replace validators
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  name: NativeBridge
  code: verified
  code_url: https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code
  copies: 3
  family: 5b4a744ee0950384f2bc0f594a663b75
  upgradeable: 'no'
  admin: '0x8d704882266ce6affc5fec94e88eca5fc6442665'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner raise minFee with setMinFee, then replace a validator's key with addValidator and removeValidator
  before it takes real code.
evidence_level: source
checks:
- id: onlyval
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 388
  has: require(_isValidator(msg.sender), "Not validator");
  says: the caller of the unlock function must be a validator
  for:
  - evidence-1
  - what
- id: verify
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 507
  has: return recoverSigner(txKey, signature) == signer;
  says: the signature is accepted when the recovered address equals the signer passed in (the caller)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 498
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  lines:
  - 428
  - 429
  has: if (signatureCount[payload.txKey] >= threshold) {
  says: the transfer runs once the signature count reaches the threshold
  for:
  - what
- id: balcheck
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 444
  has: address(this).balance >= data.amount,
  says: the release requires the contract's ETH balance to cover the amount
  for:
  - notes
- id: unlocksig
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  lines:
  - 384
  - 387
  has: ) public {
  says: the unlock function's declaration ends with public and carries no modifier
  for:
  - notes
- id: addval
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 215
  has: function addValidator(address validator) external onlyOwner {
  says: addValidator is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removeval
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 228
  has: function removeValidator(address validator) external onlyOwner {
  says: removeValidator is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setminfee
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 243
  has: function setMinFee(uint64 newMinFee) external onlyOwner {
  says: setMinFee is owner-only
  for:
  - action
- id: fee
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 545
  has: address signer = recoverSigner(txKey, signs[i]);
  says: the fee payout recovers each signature with the same ecrecover-only function
  for:
  - notes
- id: ownable
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 35
  has: modifier onlyOwner() {
  says: onlyOwner is the Ownable modifier that checks the owner
  for:
  - evidence-2
- id: owner
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: owner()(address)
  is: '0x8d704882266ce6AFfC5fec94e88Eca5Fc6442665'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x8d704882266ce6affc5fec94e88eca5fc6442665'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: threshold
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: threshold()(uint256)
  is: '2'
  says: the stored threshold is 2
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: minfee
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: minFee()(uint64)
  is: '0'
  says: the minimum fee is 0
  for:
  - action
- id: addrevert
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: addValidator(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x8d704882266ce6affc5fec94e88eca5fc6442665'
  reverts_with: minFee too small for validator count
  says: called by the owner, addValidator reverts at the block until the minimum fee is raised
  for:
  - action
- id: valcode1
  code: '0x0a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb'
  is: empty
  says: the first validator has no code
  for:
  - notes
- id: valcode2
  code: '0x56da18befe983f9d928a0ad6a581aa20ea69aaf5'
  is: empty
  says: the second validator has no code
  for:
  - notes
- id: valcode3
  code: '0x9e27d2cba81e462a1f4b6eeb646ced29ac5fdea7'
  is: empty
  says: the third validator has no code
  for:
  - notes
- id: valnonce1
  nonce: '0x0a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb'
  is: 12
  says: the first validator has sent 12 transactions
  for:
  - notes
- id: valnonce2
  nonce: '0x56da18befe983f9d928a0ad6a581aa20ea69aaf5'
  is: 5
  says: the second validator has sent 5 transactions
  for:
  - notes
- id: valnonce3
  nonce: '0x9e27d2cba81e462a1f4b6eeb646ced29ac5fdea7'
  is: 6
  says: the third validator has sent 6 transactions
  for:
  - notes
- id: val0
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: validators(uint256)(address)
  args:
  - '0'
  is: '0x0a2A1f2c339ed0e82E8f1433cF66f5D7FFa674fB'
  says: validator number 0 of the stored list is this address
  for:
  - what
- id: val1
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: validators(uint256)(address)
  args:
  - '1'
  is: '0x56da18befE983F9d928A0Ad6A581Aa20ea69AAF5'
  says: validator number 1 of the stored list is this address
  for:
  - what
- id: val2
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: validators(uint256)(address)
  args:
  - '2'
  is: '0x9E27d2cBa81E462a1f4b6eEb646ceD29AC5FDEa7'
  says: validator number 2 of the stored list is this address
  for:
  - what
- id: val3
  call: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  fn: validators(uint256)(address)
  args:
  - '3'
  reverts: true
  says: the stored list has no fourth entry
  for:
  - what
- id: srcname
  source: '0x22af8321d324d27dfedcf9955f75f99c79e32895'
  file: contracts/NativeBridge.sol
  line: 17
  has: contract NativeBridge is CCIPReceiver, Ownable, Pausable, ReentrancyGuard {
  says: the contract is declared NativeBridge
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22af8321, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: addValidator reverts until the owner raises minFee (setMinFee); the card should say so
    (the card was edited after this answer)'
- who: reader-50, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NativeBridge-like contract whose validators unlock with their own ECDSA signatures (no ERC-1271
    branch); the owner replaces validators; holds no ETH at the block. PQ-17, INFORMATIONAL (was LOW). Reader corrections:
    (1) after the refuter''s objection the action says addValidator reverts until the owner raises minFee with setMinFee
    (checks setminfee, minfee, addrevert); refuter answer kept as refute-before-edit.json; (2) the gate read the
    contract name from verified source while the card''s name was empty (the author''s submit ran while the source
    was unavailable): facts.name NativeBridge is now stated with a source check of the declaration line. The same
    code is verified on Blockscout; token balances were not read.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unLockTokenVL (NativeBridge.sol:384-430) needs a validator caller with ecrecover-only signature (lines 388, 498, 507); owner-only add/removeValidator; balance 0 and srcname check back every sentence."
  claims: "f9641cd07905437ef1689d12444d62dee17127e807fdda0eef91c57cd1f732b1"
related: []
---

## What happens

Each validator calls the unlock function with its own ECDSA signature, and the native token is sent once the signatures reach the threshold. A validator whose account takes real code stops counting. The owner can replace validators. The contract holds no ETH.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) requires the caller to be a validator whose ECDSA signature recovers to the caller.
- [addValidator](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) and removeValidator are owner-only, and the owner has no code.

## Reviewer notes

### Mechanism

unlock (onlyval, verify, ecrecover): the caller must be a stored validator and its signature must recover to the caller; no ERC-1271 branch. exec: signatures counted against the threshold (threshold, validators) release the amount if the balance covers it (balance, balcheck). addval/removeval: the owner (owner, ownercode, ownable) replaces validators; addValidator reverts at the block until the minimum fee is set (minfee, addrevert, setminfee).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: unlock and the fee payout recover with ecrecover only (ecrecover, fee).
- Ruled out: a pause gate on the unlock function: its signature carries no pause modifier (unlocksig); the contract holds no ETH at the block, so a release of any amount would revert (balance, balcheck).
- Ruled out: the validators have no code and have sent transactions (valcode1, valcode2, valcode3, valnonce1, valnonce2, valnonce3).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
