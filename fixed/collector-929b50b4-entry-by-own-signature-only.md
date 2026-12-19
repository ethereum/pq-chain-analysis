---
id: collector-929b50b4-entry-by-own-signature-only
format: 2
title: NFT holders whose accounts take real code can no longer sign the license
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a holder can sign before it does.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  name: Collector
  code: verified
  code_url: https://etherscan.io/address/0x929b50b400ea15b487bd8d797a4af4800376b3b3#code
  copies: 2
  family: 298c4a757741fd919ff517809896b14a
  upgradeable: 'no'
  admin: '0x20c80ba4f722aca36dacdf3b85caa014f0455932'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Ask NFT holders to sign with batchPermit before they move their accounts to real code; claims need the contract
  funded first.
evidence_level: source
checks:
- id: recover
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 790
  has: ).recover(signature),
  says: batchPermit recovers the signer of the license hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 781
  has: sender == _hashTypedDataV4(
  says: the recovered address must equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  lines:
  - 100
  - 101
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts
  for:
  - what
- id: nftowner
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 814
  has: require(IERC721(nftAddress).ownerOf(tokenId) == sender, "not owner");
  says: the caller must own each NFT it permits
  for:
  - evidence-1
  - what
- id: pay
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 820
  has: payable(sender).transfer(totalFee);
  says: the fees are paid to the caller from the contract's balance
  for:
  - action
  - evidence-2
  - what
- id: fee
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 754
  has: require(permissionFee > 0, "zero PF");
  says: every target's fee is above zero, so every claim pays something
  for:
  - what
- id: refund
  source: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  file: collector.sol
  line: 830
  has: function refund(uint amount, address payable recipient) external onlyOwner {
  says: only the owner can take back the contract's balance
  for:
  - whose
- id: owner
  call: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  fn: owner()(address)
  is: '0x20c80ba4f722aca36dacdf3b85caa014f0455932'
  says: the owner, who alone can refund the fee pool
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  is: 0
  says: the contract holds no ETH
  for:
  - action
  - evidence-2
  - what
- id: received
  call: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  fn: getReceivedPermissionNumber()(uint256)
  is: 4
  says: 4 permissions were granted
  for:
  - evidence-2
- id: total
  call: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  fn: TOTAL_PERMISSION_NUMBER()(uint256)
  is: 15
  says: 15 permissions are sought in all
  for:
  - evidence-2
- id: achieved
  call: '0x929b50b400ea15b487bd8d797a4af4800376b3b3'
  fn: getAchieved()(bool)
  is: false
  says: the goal is not reached, so batchPermit is open
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-929b50b4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Collector''s batchPermit pays an NFT holder only if its own ECDSA signature recovers to the caller,
    with no other way in; dormant (0 ETH, 4 of 15 granted) but open: INFORMATIONAL under PQ-21 (was LOW); whose
    operator. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchPermit (collector.sol:769-828) requires msg.sender == ECDSA.recover and NFT ownership, no other path writes _permissionRecords; node shows 0 ETH, 4/15, not achieved"
  claims: "c1a9064f1e0f8d35ef6d3800511f640901661100e4c7ed232f42c6a9549c5084"
related: []
---

## What happens

This contract pays NFT holders a fee to sign an IP license; the caller must own the NFT and be the address its ECDSA signature recovers. A holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds no ETH, so claims revert until someone funds it.

## Evidence

- [batchPermit](https://etherscan.io/address/0x929b50b400ea15b487bd8d797a4af4800376b3b3#code) requires the caller to equal the address recovered from its signature, and to own each NFT.
- [batchPermit](https://etherscan.io/address/0x929b50b400ea15b487bd8d797a4af4800376b3b3#code) pays the fees from the contract's balance, which is empty; 4 of 15 permissions were granted.

## Reviewer notes

### Mechanism

batchPermit (lines 769-828) requires the license not achieved, builds the EIP-712 hash of the fixed message, the stored license link and the NFT list, and requires msg.sender to equal ECDSA.recover of the signature (lines 780-792). OpenZeppelin's recover reverts when ecrecover returns zero (lines 100-101, 243). Each NFT must be a target with room left and be owned by the sender (line 814); the summed fees (each above zero, line 754) are sent to the sender with transfer (line 820). There is no other function that grants a permission. At the block the contract holds 0 ETH, so every batchPermit reverts at the transfer until someone sends ETH through receive (line 835). The owner, an EOA with nonce 8, can refund the balance (lines 830-833) and change the license link; neither grants a permission.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: batchPermit has none; the signer must equal msg.sender (lines 780-792).
- Ruled out: a direct call or owner path that grants a permission without a signature: no function other than batchPermit writes _permissionRecords.
- Ruled out: path closed for good: getAchieved is false and 11 of 15 permissions remain; only the empty balance stops claims, and anyone can fund it through receive.
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery forwards all gas (OpenZeppelin ecrecover); no fixed gas amount.
- Ruled out: the 2,300-gas fee transfer to the sender is a separate limit for a holder with code, moot here since its signature already fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
