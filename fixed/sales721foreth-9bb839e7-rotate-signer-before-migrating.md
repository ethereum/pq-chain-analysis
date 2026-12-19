---
id: sales721foreth-9bb839e7-rotate-signer-before-migrating
format: 2
title: NFT sale signatures fail once a server key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a server key's account takes real code; the owner can set and replace both
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  name: Sales721ForEth
  code: verified
  code_url: https://etherscan.io/address/0x9bb839e722c71c92c279b87dd1167f519d6e7abc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2043c22055991f17518fe50590db0804fefcd939'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set both server keys before any sale opens, and replace a key with its setter before its account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 617
  - 621
  has: require(ecrecover(hash, v, r, s) == serverAddress, "verify prod server sign failed");
  says: purchase requires the ECDSA signer of the hash to equal the stored prod or test server key
  for:
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 572
  - 578
  has: function setTestServerAddress(address targetAddress) public onlyOwner {
  says: the owner replaces either server key
  for:
  - action
  - justification
  - what
- id: counterinc
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 489
  - 492
  has: saleIDCounter = saleIDCounter.add(1);
  says: creating a flash sale advances the sale counter
  for:
  - notes
- id: counterauc
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 254
  - 255
  has: saleIDCounter = saleIDCounter.add(1);
  says: creating an auction advances the same sale counter
  for:
  - notes
- id: withdraw
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 821
  - 832
  has: IERC20(token).safeTransfer(to, amount);
  says: the owner can move ETH or tokens out with withdraw
  for:
  - notes
- id: owner
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: owner()(address)
  is: '0x2043c22055991f17518fe50590db0804fefcd939'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: ownernonce
  nonce: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: 2034
  says: the owner has sent 2,034 transactions
  for:
  - what
- id: ownerset
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  data: '0x47b64eb0000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: ''
  says: a setServerAddress call from the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: notowner
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: setServerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot set the key
  for:
  - what
- id: server0
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: serverAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the prod server key is unset
  for:
  - evidence-2
- id: test0
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: testServerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the test server key is unset
  for:
  - evidence-2
- id: counter
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: getCurrentSaleID()(uint256)
  is: 1
  says: 'the sale counter is still at its start: no sale or auction was ever set'
  for:
  - evidence-2
  - what
- id: nosale
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: getFlashSaleTokenRemaining(uint256)(uint256)
  args:
  - 1
  reverts_with: the target flash sale doesn't exist
  says: flash sale 1 does not exist
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: ecdsa-src
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 617
  - 621
  has: require(ecrecover(hash, v, r, s) == testServerAddress, "verify test server sign failed");
  says: purchase compares the ECDSA signer with the prod or the test server key, by the sale's mode
  for:
  - what
- id: no-1271
  bytecode: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: purchase-sel
  selector: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: purchase(uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the runtime code has purchase
  for:
  - what
- id: setflash-src
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  line: 464
  has: ) external nonReentrant onlyWhitelist {
  says: setFlashSale is open only to whitelisted addresses
  for:
  - what
- id: setwl-src
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  line: 208
  has: function setWhitelist(address _member, bool _status) external onlyOwner {
  says: the owner sets the whitelist
  for:
  - what
- id: owner-not-wl
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: whitelist(address)(bool)
  args:
  - '0x2043c22055991f17518fe50590db0804fefcd939'
  is: false
  says: the owner is not whitelisted
  for:
  - what
- id: owner-setflash-fails
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  data: '0x24ef85e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002043c22055991f17518fe50590db0804fefcd939000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2043c22055991f17518fe50590db0804fefcd939'
  reverts_with: the caller isn't in the whitelist
  says: the owner cannot open a sale itself until it whitelists an address
  for:
  - what
- id: owner-wl
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  data: '0x53d6fd59000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: ''
  says: the owner can whitelist a seller at the block
  for:
  - what
- id: notowner-wl
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  data: '0x53d6fd59000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot whitelist
  for:
  - what
- id: setters-src
  source: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  file: contracts/Sales721ForEth.sol
  lines:
  - 572
  - 578
  has: serverAddress = targetAddress;
  says: the owner-only setters write the server keys
  for:
  - action
  - justification
  - what
- id: notowner-key
  call: '0x9bb839e722c71c92c279b87dd1167f519d6e7abc'
  fn: setServerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot set the key
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9bb839e7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the unset keys do not make purchases dormant (a zero key accepts a v=0 null signature);
    dormancy rests only on no sale existing, and the card should say a sale is opened by setFlashSale from a seller
    the owner whitelists with setWhitelist (the owner is not whitelisted).; justification/action: no server key
    is set, so there is nothing to replace; the action should be to set both server keys before any sale opens and
    rotate a key before its account takes code. (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; refuter''s objections applied (dormant only because no sale exists; how a sale opens;
    action sets keys first)'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase checks ecrecover against owner-set serverAddress/testServerAddress (lines 617-621, 572-578); counter 1 and no sale 1 show the path dormant, owner calls succeed"
  claims: "69210e4990636c2bb22b20e35385b7fd73b91a954886b1b6d17ef1d1a4c5e5a7"
related: []
---

## What happens

Buyers purchase from a flash sale with a server signature checked by ECDSA against a stored key. No sale exists, so purchases are dormant; the live owner can whitelist a seller to open one and set the keys. A key whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [purchase](https://etherscan.io/address/0x9bb839e722c71c92c279b87dd1167f519d6e7abc#code) requires the ECDSA signer of the given hash to equal serverAddress or testServerAddress, by the sale's mode.
- [serverAddress and testServerAddress](https://etherscan.io/address/0x9bb839e722c71c92c279b87dd1167f519d6e7abc#readContract) are both the zero address, and the sale counter is still at 1.

## Reviewer notes

### Mechanism

purchase (lines 609-708) recovers hash, v, r, s with ecrecover and requires the result to equal serverAddress for a sale marked prod, else testServerAddress (lines 617-621). Both keys are stored and replaced by owner-only setters (lines 572-578). setFlashSale and setAuction take their sale id from saleIDCounter and add one (lines 254-255, 490-491); the counter reads 1, and getFlashSaleTokenRemaining(1) reverts because no flash sale 1 exists. The owner is an account with no code and 2,034 transactions; a call of setServerAddress from it succeeds, from another address it reverts. setFlashSale is open only to addresses the owner whitelists with setWhitelist; the owner is not whitelisted, so its own setFlashSale call reverts, and its setWhitelist call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: purchase compares the ecrecover result only (lines 617-621).
- Ruled out: a closed path: both keys are unset, but the owner can set them (lines 572-578), and the owner's call succeeds at the block.
- Ruled out: an owner sweep: withdraw (lines 821-832) lets the owner move ETH or tokens out; the address holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
