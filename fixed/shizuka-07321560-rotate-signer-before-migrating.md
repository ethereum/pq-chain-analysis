---
id: shizuka-07321560-rotate-signer-before-migrating
format: 2
title: Shizuka allowlist mints fail if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the allowlist sale is closed and ownership can be transferred
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0732156088264b59ee9287851c4457326127ec3e'
  name: Shizuka
  code: verified
  code_url: https://etherscan.io/address/0x0732156088264b59ee9287851c4457326127ec3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e3889f0c0223dfe82b6a720e7b12e3e8aae699a'
value:
  usd: 6063
  whose: operator
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Transfer ownership to another key, or keep the allowlist sale closed, before moving the owner account to
  real code.
evidence_level: source
checks:
- id: verify
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  line: 1721
  has: return (_recover(hash, signature) == owner());
  says: the recovered signer must be the contract's owner
  for:
  - evidence-1
  - justification
  - what
- id: mintverify
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  lines:
  - 1695
  - 1701
  has: require(_verify(hash, signature), "InvalidSignature");
  says: allowlistMint requires the owner's signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  line: 306
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: transfer
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  lines:
  - 458
  - 461
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing role, to another address
  for:
  - action
  - justification
- id: setend
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  lines:
  - 1789
  - 1791
  has: function setMintEndTime(uint32 timestamp) external onlyOwner { saleConfig.mintEndTime = timestamp;
  says: the owner can move the end of the sale
  for:
  - action
  - evidence-2
  - what
- id: withdraw
  source: '0x0732156088264b59ee9287851c4457326127ec3e'
  file: Shizuka.sol
  lines:
  - 1817
  - 1820
  has: '(bool success, ) = msg.sender.call{value: address(this).balance}("");'
  says: the owner withdraws the whole ETH balance, the mint proceeds
  for:
  - whose
- id: owner
  call: '0x0732156088264b59ee9287851c4457326127ec3e'
  fn: owner()(address)
  is: '0x2e3889f0c0223dfe82b6a720e7b12e3e8aae699a'
  says: the owner whose signature the allowlist needs
  for:
  - action
  - what
- id: ownercode
  code: '0x2e3889f0c0223dfe82b6a720e7b12e3e8aae699a'
  is: empty
  says: the owner has no code at the block, so its signatures recover today
  for:
  - what
- id: ownernonce
  nonce: '0x2e3889f0c0223dfe82b6a720e7b12e3e8aae699a'
  is: 200
  says: the owner account has sent 200 transactions
  for:
  - what
- id: config
  call: '0x0732156088264b59ee9287851c4457326127ec3e'
  fn: saleConfig()(uint32,uint32,uint32,uint64,uint32)
  is:
  - 1646082000
  - 1646168400
  - 1647031800
  - 120000000000000000
  - 13122
  says: the allowlist sale opened 1646082000 and the mint ended 1647031800 (2022-03-11)
  for:
  - evidence-2
  - what
- id: ended
  call: '0x0732156088264b59ee9287851c4457326127ec3e'
  fn: isAllowlistSaleOn(uint256,uint256)(bool)
  args:
  - 1646082000
  - 1647031800
  is: false
  says: the allowlist sale is off at the block
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0732156088264b59ee9287851c4457326127ec3e'
  is: 3360000000000000000
  says: the contract holds 3.36 ETH of mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07321560, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). Shizuka''s allowlist mint accepts only an ECDSA
    signature that recovers to owner(), with no ERC-1271 path; the owner (no code, 200 transactions) can transferOwnership
    first. The allowlist sale ended in 2022 but setMintEndTime can reopen it (1,555 of 8,888 minted), so it is dormant,
    not closed. The 3.36 ETH is mint proceeds that withdrawMoney sends to the owner by a full-gas call. The refuter
    agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify requires ECDSA recover == owner() (Shizuka.sol:1721); sale ended but setMintEndTime reopens it, 1555 of 8888 minted; codeless owner can transferOwnership"
  claims: "1c5f56169b399d11b96c9cf7f382302e472c1c260fa8486dd8d721fb4045cd77"
related: []
---

## What happens

Shizuka's NFT allowlist mint accepts a buyer only with an ECDSA signature that recovers to the owner. If the owner account moves to real code, those signatures stop matching; an EIP-7702 delegation keeps working. The sale ended in March 2022, but the owner can reopen it.

## Evidence

- [_verify](https://etherscan.io/address/0x0732156088264b59ee9287851c4457326127ec3e#code) compares the address recovered from the allowlist signature with owner().
- [saleConfig](https://etherscan.io/address/0x0732156088264b59ee9287851c4457326127ec3e#readContract) sets the mint end to 1647031800 (11 March 2022); the owner can change it with setMintEndTime.

## Reviewer notes

### Mechanism

allowlistMint (Shizuka.sol lines 1695-1713) requires _verify(hash, signature), which (line 1721) recovers the signer of the eth-signed hash with OpenZeppelin ECDSA (ecrecover, line 306) and compares it with owner(). The hash must equal keccak256(whitelistLimit, msg.sender). The sale window is saleConfig.allowlistSaleStartTime to mintEndTime; mintEndTime is 1647031800 (2022-03-11), so isAllowlistSaleOn is false at the block. The owner (an account without code, nonce 200 at the block) can reopen it with setMintEndTime (line 1789) and can hand the signing role to another key with transferOwnership (line 458), since the signer is the owner itself. withdrawMoney sends the balance to the owner with a call that forwards all gas, so an owner with real code can still withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: _verify only compares the recovered address with owner() (line 1721).
- Ruled out: path closed for good: the owner is a live account (nonce 200) and setMintEndTime can reopen the sale.
- Ruled out: funds locked: withdrawMoney (lines 1817-1820) uses a call forwarding all gas to the owner, so the 3.36 ETH stays withdrawable by an owner with real code.
- Ruled out: a rated issue under EIP-8151 alone: no fixed gas is given to the recovery (OpenZeppelin ECDSA uses the ecrecover builtin), and no replays are listed.
- Ruled out: the public sale (publicSaleMint) mints without a signature, using a stored key and window; it is a second path that is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
