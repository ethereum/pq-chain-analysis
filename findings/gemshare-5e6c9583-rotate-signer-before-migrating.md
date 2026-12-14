---
id: gemshare-5e6c9583-rotate-signer-before-migrating
format: 2
title: GemShare's backend signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the backend signer's account takes real code; an admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  name: GemShare
  code: verified
  code_url: https://etherscan.io/address/0x5e6c958359868774d86412ff1653f6a1cf419f34#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c8d6b092bf5669b8dd913225c2e99468ab4d5bb'
value:
  usd: 78
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend signer with updateSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa-buy
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Signer.sol
  line: 47
  has: return ECDSA.recover(ethSignedMessageHash, signature) == signer;
  says: a buy is valid only when the recovered address equals the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-sell
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  line: 195
  has: verifySellTransaction(msg.sender, stoneId, size, receiveAmount, currency, nonce, maxBlock, signature, config.signerWalletAddress)
  says: sell checks the signature against the stored signer
  for:
  - what
- id: ecdsa-stake
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  line: 278
  has: verifyStakeUnstakeTransaction(msg.sender, stoneId, size, profitRate, nonce, maxBlock, action, signature,
    config.signerWalletAddress)
  says: unstake checks the signature against the stored signer
  for:
  - what
- id: ecdsa-claim
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  line: 318
  has: verifyClaimTransaction(msg.sender, stoneId, profitRate, currency, maxClaimAmount, minClaimTime, nonce, maxBlock,
    signature, config.signerWalletAddress)
  says: claim checks the signature against the stored signer
  for:
  - what
- id: recover
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: backend
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Models.sol
  lines:
  - 21
  - 22
  has: // Address used for back-end signature verification address signerWalletAddress;
  says: the stored signer is the team's back-end key
  for:
  - action
  - what
- id: signer
  call: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  fn: config()(address)
  is: '0xc6fc29b220cd0ec011da12d4b5e35acd1adfb184'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xc6fc29b220cd0ec011da12d4b5e35acd1adfb184'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: paused
  call: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: pause-setter
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  lines:
  - 83
  - 94
  has: function unpause() public onlyAdmin(config) {
  says: admins pause and unpause
  for:
  - what
- id: rotate
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  lines:
  - 99
  - 102
  has: function updateSigner(address _new) public onlyAdmin(config) { config.signerWalletAddress = _new;
  says: an admin replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-admin
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Modifiers.sol
  line: 10
  has: require(_config.admins[msg.sender], "You're not an admin.");
  says: onlyAdmin admits accounts flagged in config.admins
  for:
  - evidence-2
- id: admin-1
  call: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  fn: isAdmin(address)(bool)
  args:
  - '0xc8890546cbc058e052525a4fb22aa72ad7d6884c'
  is: true
  says: 0xc889...884c is an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-2
  call: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  fn: isAdmin(address)(bool)
  args:
  - '0xf877668bcc87d7e0f91adff05703ff6e0f57afd1'
  is: true
  says: 0xf877...afd1 is an admin
  for:
  - evidence-2
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  is: 59919800
  says: the contract holds 59.9198 USDT, paid in by buyers
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - evidence-3
- id: fraction
  call: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  - 1
  is: 1
  says: the contract holds one fraction of stone 1, staked by a user
  for:
  - evidence-3
  - whose
- id: stake-tx
  tx: '0xf22b5ebe2dc718059033a1cc8c7140c792ab533ab1120f4bb723ca12d65e68ab'
  to: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  ok: true
  says: a user's stake call that put a fraction in the contract
  for:
  - whose
- id: send-erc20
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  lines:
  - 369
  - 370
  has: function sendERC20(address token, address walletAddress, uint amount) external onlyAdmin(config) nonReentrant
    { SafeERC20.safeTransferFrom(IERC20(token), address(this), walletAddress, amount);
  says: admins send the contract's ERC-20 out without a signature
  for:
  - evidence-3
- id: allowance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  - '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  is: 2979919800
  says: the contract's USDT allowance to itself is 2,979.9198 USDT, so sendERC20 can move its balance
  for:
  - evidence-3
- id: approve-1155
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  lines:
  - 387
  - 388
  has: ERC1155Contract(contractAddress).setApprovalForAll(operator, true);
  says: admins approve an operator for the contract's ERC-1155 balance
  for:
  - evidence-3
- id: withdraw-eth
  source: '0x5e6c958359868774d86412ff1653f6a1cf419f34'
  file: Gemshare.sol
  lines:
  - 419
  - 421
  has: function withdrawAll() external onlyAdmin(config) { uint amount = address(this).balance; payable(msg.sender).transfer(amount);
  says: admins withdraw the contract's ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e6c9583, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17; live, two admins can rotate the key; admins can move holdings
    out.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy/sell/stake/unstake/claim compare ECDSA.recover with config.signerWalletAddress (Signer.sol:47,76,105,136); whenNotPaused with paused() false; onlyAdmin updateSigner rotates it"
  claims: "0ebc0899eb4c46e2e9aae7a25fc172ecae98fd2867c3c6852ace2fe6f8f0a88e"
related: []
---

## What happens

Buying, selling, staking and claiming gem fractions each need a backend signature, checked with ECDSA against one stored key. The path is live: it is not paused, and two admins can pause it or replace the key. If that account takes real code, these calls fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifyBuyTransaction](https://etherscan.io/address/0x5e6c958359868774d86412ff1653f6a1cf419f34#code) accepts a call only when the ECDSA-recovered address equals the stored signer.
- [updateSigner](https://etherscan.io/address/0x5e6c958359868774d86412ff1653f6a1cf419f34#code) lets any admin set a new signer key; two accounts hold the admin role.
- The [contract](https://etherscan.io/address/0x5e6c958359868774d86412ff1653f6a1cf419f34) holds 59.9198 USDT, 0.01 ETH and one staked fraction; admins can move them out without a signature.

## Reviewer notes

### Mechanism

buy, sell, stake, unstake and claim (Gemshare.sol 133-346) each call a verify function of Signer.sol that hashes the call's arguments with msg.sender, nonce and maxBlock, prefixes it as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (ecrecover, no ERC-1271) and compares it with config.signerWalletAddress (the back-end signer, 0xc6fc...b184, an account without code). The calls are whenNotPaused; paused() is false. updateSigner (lines 99-102) is onlyAdmin; admins 0xc889...884c and 0xf877...afd1 hold the role (isAdmin true). The owner 0x1c8d...d5bb can add admins with flipAdminStatus (line 74). Admins also pause and unpause (lines 83-94), withdraw ETH (withdrawAll, withdrawCrypto), send ERC-20 the contract has approved to itself (sendERC20, 2,979.9198 USDT allowance) and approve an operator for its ERC-1155 balance (approveERC1155FromContract).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: Signer.sol only compares ECDSA.recover with the stored key (lines 47, 76, 105, 136).
- Ruled out: a closed path: paused() is false at the block, the signer is set, and admins exist who can rotate it.
- Ruled out: a fault breaking by itself under EIP-8151: the recovery forwards all gas through OpenZeppelin ECDSA, and the signer has no code at the block.
- Ruled out: a spoofed 'UЅDТ' token (0x2295574e12e639781397ddb6aba7f7aa803d5eab) that sent the contract a transfer event: its balanceOf for the contract is 0.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
