---
id: campaign-a67d0fa1-rotate-signer-before-migrating
format: 2
title: 'Campaign: no operator set; rotate any key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized with no operator key set; a key set later can be replaced before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  name: Campaign
  code: verified
  code_url: https://etherscan.io/address/0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then replace any operator key with addOperator and removeOperator before its account takes
  real code.
evidence_level: source
checks:
- id: claim-sig
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 453
  - 456
  has: verifySignatureAndUpdateNonce(messageHash, signature) == false
  says: claimReward rejects a call unless the signature recovers to an operator
  for:
  - evidence-1
  - what
- id: merge-sig
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 373
  - 376
  has: verifySignatureAndUpdateNonce(messageHash, signature) == false
  says: claimMergeReward rejects a call unless the signature recovers to an operator
  for:
  - evidence-1
  - what
- id: withdraw-sig
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 337
  - 340
  has: verifySignatureAndUpdateNonce(messageHash, signature) == false
  says: withdrawFundCampaign rejects a call unless the signature recovers to an operator
  for:
  - evidence-1
  - what
- id: is-operator
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  line: 578
  has: return isOperator[signer] == 1;
  says: the recovered signer must be a stored operator
  for:
  - evidence-1
  - what
- id: ecdsa-recover
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  line: 585
  has: return ECDSAUpgradeable.recover(messageHash, signature);
  says: the signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: invalid-sig
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: ECDSAUpgradeable.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns no address
  for:
  - what
- id: init-open
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 106
  - 113
  has: ) external initializer {
  says: initialize has no access check besides the initializer modifier
  for:
  - action
  - what
- id: init-sets
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  line: 119
  has: isOperator[operatorAddress] = 1;
  says: initialize sets one operator key
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: init-owner
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  line: 114
  has: __Ownable_init_unchained();
  says: initialize sets the owner through __Ownable_init_unchained
  for:
  - evidence-2
- id: owner-init
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: OwnableUpgradeable.sol
  lines:
  - 33
  - 35
  has: _transferOwnership(_msgSender());
  says: __Ownable_init_unchained makes the caller the owner
  for:
  - evidence-2
- id: add-operator
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 127
  - 133
  has: function addOperator(address operatorAddress) external onlyOwner {
  says: addOperator adds an operator key and requires the owner
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: remove-operator
  source: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  file: contracts/Campaign.sol
  lines:
  - 135
  - 141
  has: function removeOperator(address operatorAddress) external onlyOwner {
  says: removeOperator removes an operator key and requires the owner
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-zero
  call: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block
  for:
  - evidence-3
  - justification
  - what
- id: uninit
  call: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  data: '0xddb5d662000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'initialize succeeds from an arbitrary caller at the block: the contract is uninitialized'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-flag
  storage: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  slot: '0x0'
  is: 0
  says: the Initializable flag is unset at the block
  for:
  - evidence-3
  - what
- id: nonce-zero
  call: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  fn: getNonce()(uint72)
  is: 0
  says: no signed claim or withdrawal has succeeded at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a67d0fa1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Campaign is dormant and uninitialized. At block
    26,438,999 the Initializable slot and owner are zero and initialize succeeds from any caller; its signed claim
    and withdrawal functions recover ECDSA against stored operator keys, which addOperator and removeOperator (owner-only,
    usable once initialize sets the owner) can rotate; no ERC-1271 path; the address holds 0 ETH and no priced tokens.
    A signer account taking real code stops recovering until replaced, a 7702 delegation keeps working. Refuter
    agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: Campaign is uninitialized with open initialize; claim/withdraw recover ECDSA against stored operator keys replaceable by owner-only addOperator/removeOperator; no ERC-1271."
  claims: "b5deaca39708361a7e8c9778561dfbd9701383cee1c34a94412f2b2e7063f486"
related: []
---

## What happens

Claims and withdrawals need an ECDSA signature from an operator key the owner can replace. The signed path is dormant at the block: uninitialized, no operator set, no owner, initialize open. An operator whose account takes real code is refused until its key is replaced; EIP-7702 delegations work.

## Evidence

- [claimReward](https://etherscan.io/address/0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51#code), claimMergeReward and withdrawFundCampaign recover each signature with ECDSA and require an operator.
- [addOperator](https://etherscan.io/address/0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51#code) and removeOperator, owner-only, change the operator set; initialize sets one and makes its caller owner.
- [owner()](https://etherscan.io/address/0xa67d0fa1c0ee0ae4b41851af5d37621c47efca51#readContract) returns zero at the block, no operator is set, and initialize succeeds: the contract is uninitialized.

## Reviewer notes

### Mechanism

claimReward (Campaign.sol lines 445-456), claimMergeReward (365-376) and withdrawFundCampaign (332-340) build messageHash = keccak256(abi.encodePacked(nonce, msg.sender, data)) (565-567) and call verifySignatureAndUpdateNonce (569-579). It increments nonce, applies the Ethereum signed-message prefix and recovers the signer through ECDSAUpgradeable.recover (581-586; ecrecover at ECDSAUpgradeable.sol line 152, which reverts 'ECDSA: invalid signature' when ecrecover returns zero, line 27), then returns isOperator[signer] == 1 (578). isOperator is written by initialize (119, sets operatorAddress), addOperator (127-133) and removeOperator (135-141), the last two onlyOwner. initialize (106-125) is external initializer, calls __Ownable_init_unchained (owner = msg.sender, OwnableUpgradeable lines 33-35) and sets admins, tokens, sharePercent and cutReceiver. At block 26,438,999 owner() is zero, getNonce() is zero, storage slot 0 (Initializable flag) is zero, and initialize succeeds from an arbitrary caller: the contract is uninitialized and no operator is set. Under EIP-8151 ecrecover returns nothing for an account with real code, so an operator whose account takes real code fails until the owner adds a new key and removes the old one; an EIP-7702 delegation still recovers. The bytecode holds neither ERC-1271 selector and the recovery has no fixed gas operand.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an operator with real code: the bytecode has neither 0x1626ba7e nor 0x20c13b0b, and verifySignatureAndUpdateNonce compares isOperator[signer] (Campaign.sol lines 569-579).
- Ruled out: A fixed gas amount to the precompile: ECDSAUpgradeable.recover calls ecrecover from Solidity with no gas operand, and the dossier lists no replay of a failing transaction.
- Ruled out: A different root issue: the recovered address is compared with a stored operator key, not the caller or the user named in the call; the signature is checked in the same call that uses it, so not PQ-15, PQ-16 or PQ-19.
- Ruled out: Signed path closed for good: no. No operator is set and the owner is zero, but initialize is external initializer with no access check and succeeds from an arbitrary caller; it sets an operator key and makes its caller owner, who can then add or remove operator keys.
- Ruled out: A proxy or other copy in use: the tool read no proxy (EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL or upgrade selector) and the row records one address running this code.
- Ruled out: The idle rule: the row records 0 transactions calling it in the 90 days and no ETH or priced tokens at the block, but the idle rule was withdrawn and the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
