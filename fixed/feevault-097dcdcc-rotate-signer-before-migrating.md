---
id: feevault-097dcdcc-rotate-signer-before-migrating
format: 2
title: ROUTΞD fee-vault signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims need an ECDSA signature from the router's stored signer; it stops counting once its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  name: FeeVault
  project: routed
  code: bytecode
  code_url: https://etherscan.io/address/0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d#code
  proxy_of: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  copies: 34
  family: b6a2c9796a0034889913a8b66fe3dcbe
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Replace the router's signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of its own runtime code
  for:
  - evidence-3
- id: clone-code
  bytecode: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  has: 363d3d373d3d3d363d737604efc5f8ac8c0ea02cba1de485ef8581dff343
  says: the code is an EIP-1167 minimal proxy whose target, fixed in the code, is 0x7604efc5f8ac8c0ea02cba1de485ef8581dff343
  for:
  - evidence-3
- id: impl-slot
  storage: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so no admin can point the address at other code
  for:
  - notes
- id: router
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: router()(address)
  args: []
  is: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  says: the vault names the router at 0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2
  for:
  - notes
- id: vaultimpl
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: vaultImpl()(address)
  args: []
  is: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  says: the router deploys 0x7604efc5f8ac8c0ea02cba1de485ef8581dff343 as its vault implementation
  for:
  - evidence-3
  - name
- id: signer
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: signer()(address)
  args: []
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the router's stored signer is 0x31766388dbf990d4b277841409a75f4b8506c6fc
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: owner()(address)
  args: []
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the router's owner is the same account as its signer
  for:
  - action
  - evidence-2
  - what
- id: set-signer
  selector: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: setSigner(address)
  says: the router has a function that replaces the stored signer
  for:
  - action
  - evidence-2
  - what
- id: set-signer-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/LaunchRouter.sol
  line: 201
  has: function setSigner(address s) external onlyOwner {
  says: setSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/LaunchRouter.sol
  line: 27
  has: address public signer;
  says: the signer is a stored value, not a constant
  for:
  - evidence-2
- id: claim-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/FeeVault.sol
  line: 137
  has: if (ECDSA.recover(digest, signature) != router.signer()) revert BadSignature();
  says: claim recovers the signature with ECDSA and requires the router's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim-sel
  selector: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  fn: claim(address,uint256,uint256,bytes)
  says: the code that runs has the claim entry
  for:
  - what
- id: pull-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/FeeVault.sol
  lines:
  - 96
  - 118
  has: creatorBalance[asset] += toCreator;
  says: pull can be called by anyone but only adds fees to the creator's balance
  for:
  - what
  - whose
- id: payout-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/FeeVault.sol
  lines:
  - 148
  - 152
  has: creatorBalance[asset] = 0;
  says: the creator's balance is paid out only from claim
  for:
  - what
- id: no-1271
  bytecode: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ec-gas
  bytecode: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to address 1 is given all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - what
- id: ecdsa-lib
  bytecode: '0x7604efc5f8ac8c0ea02cba1de485ef8581dff343'
  has: f645eedf
  says: the code carries the ECDSA library's invalid-signature error
  for:
  - what
- id: ecdsa-zero
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is an error, so the claim reverts
  for:
  - justification
  - what
- id: claims-paused
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: claimsPaused()(bool)
  args: []
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: signer-code
  code: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  min: 1
  says: the signer has sent 76 transactions, so it is a live key
  for:
  - what
- id: unpulled
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: unpulled(address)(uint256)
  args:
  - '0x9ac9468e7e3e1d194080827226b45d0b892c77fd'
  is: '1574353855145'
  says: the escrow holds unpulled fees in the quote token for this vault
  for:
  - what
  - whose
- id: cb-quote
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: creatorBalance(address)(uint256)
  args:
  - '0x9ac9468e7e3e1d194080827226b45d0b892c77fd'
  is: '0'
  says: the vault's creator balance for the quote token is zero at the block
  for:
  - what
- id: cb-token
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: creatorBalance(address)(uint256)
  args:
  - '0x68b78a565f2d862207226206da0202aa4a3b089e'
  is: '0'
  says: the vault's creator balance for the launched token is zero at the block
  for:
  - what
- id: quote
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: quote()(address)
  args: []
  is: '0x9ac9468e7e3e1d194080827226b45d0b892c77fd'
  says: fees accrue in the Yee Token
  for:
  - what
- id: token
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: token()(address)
  args: []
  is: '0x68b78a565f2d862207226206da0202aa4a3b089e'
  says: the vault's launched token is PEPE
  for:
  - evidence-3
- id: handle
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: handle()(string)
  args: []
  is: pepecoineth
  says: the vault belongs to the pepecoineth identity
  for:
  - notes
- id: idtype
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: identityType()(uint8)
  args: []
  is: 1
  says: the identity is an X account
  for:
  - notes
- id: hashclaim
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: hashClaim(address,uint8,bytes32,address,uint256,uint256)(bytes32)
  args:
  - '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  - 1
  - '0x9725c7c186e4f4f250be6ebce1ea6a2b12868181b395f28d72528a8e95ff76a9'
  - '0x000000000000000000000000000000000000dead'
  - 987654321
  - 1900000000
  is: '0xe82bf1677a93dc73d07ed88cbcfbdfcdd696e656a23eb511247e87a827b1a7a3'
  says: the router's digest for this claim binds the vault, identity, recipient, nonce and deadline
  for:
  - evidence-1
  - what
- id: claim-ok
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: claim(address,uint256,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1900000000
  - 987654321
  - '0xfb0ba2cb29af4e382e2c65e0721d04c5956c009d387143dfdeb32cdff452fed87937204adf3e2e9f71e860fe89eb1745cf9eddca0920bcf9cc963de89c89e0a31b'
  override:
    '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000bb819e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: with the router's signer slot set to a test key, that key's signature for the claim is accepted
  for:
  - evidence-1
  - what
- id: claim-bad
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: claim(address,uint256,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1900000000
  - 987654321
  - '0xfb0ba2cb29af4e382e2c65e0721d04c5956c009d387143dfdeb32cdff452fed87937204adf3e2e9f71e860fe89eb1745cf9eddca0920bcf9cc963de89c89e0a31b'
  reverts_with: '0x5cd5d233'
  says: the same signature is refused while the router's stored signer is the real one
  for:
  - evidence-1
  - what
- id: claim-recipient
  call: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  fn: claim(address,uint256,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1900000000
  - 987654321
  - '0xfb0ba2cb29af4e382e2c65e0721d04c5956c009d387143dfdeb32cdff452fed87937204adf3e2e9f71e860fe89eb1745cf9eddca0920bcf9cc963de89c89e0a31b'
  override:
    '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000bb819e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x5cd5d233'
  says: 'the signature binds the recipient: another recipient is refused'
  for:
  - evidence-1
- id: launch-log
  logs: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  topic: '0xe68778b9a3ded0685c760d3aeacc67f23f6750d3a871e4661e216ce8c24c7c70'
  topics:
  - '0x00000000000000000000000068b78a565f2d862207226206da0202aa4a3b089e'
  - '0x000000000000000000000000097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  from: 26133978
  to: 26133978
  count: 1
  says: the router recorded this vault as the PEPE launch's vault in the launch block
  for:
  - evidence-3
- id: creation-tx
  tx: '0x06659058bf617e544a91309e22b9e63d2d04a2d41207cdbc024cf3b94c06b406'
  to: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  ok: true
  says: the launch transaction succeeded
  for:
  - evidence-3
- id: token-vault
  call: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  fn: tokenToVault(address)(address)
  args:
  - '0x68b78a565f2d862207226206da0202aa4a3b089e'
  is: '0x097dcdccfff4d11d4598b40c9aa7bfcfe5c6ac8d'
  says: the router maps the PEPE token to this vault
  for:
  - evidence-3
- id: name-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/FeeVault.sol
  line: 18
  has: contract FeeVault is ReentrancyGuard {
  says: the verified source names the contract FeeVault
  for:
  - name
- id: team-src
  source: '0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2'
  file: src/LaunchRouter.sol
  line: 12
  has: Entry point for every ROUTΞD launch.
  says: the router's verified source names the ROUTΞD launches
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-097dcdcc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ROUTΞD FeeVault: a 45-byte EIP-1167 clone of 0x7604efc5, the router''s fee vault (34 addresses share
    the code). The row was queued as PQ-19, but the only signature check is claim(recipient, deadline, nonce, signature):
    ECDSA.recover against router.signer(), a stored operator key with an onlyOwner setter (LaunchRouter.setSigner),
    not a user signing for itself next to a direct call, so PQ-19''s detection is not met. It is PQ-17 rotate-signer-before-migrating:
    the signer and the owner are the same code-less account (0x31766388, nonce 76) at the block, and if it takes
    real code, every claim reverts with ECDSAInvalidSignature and the same key can no longer send setSigner, so
    the creator''s fees lock (1,574,353,855,145 Yee units claimable to this vault in the escrow, unpriced; value
    stays $0). INFORMATIONAL: the loss needs the signer''s own migration, and the fix is to call setSigner before
    moving the account to real code. Corrections: none to the author''s card; the refuter''s independent read of
    the payout path (pull, _payout, escrow.claim) and of the compiled source against the on-chain runtime agreed
    with it.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's facts re-run: the 45-byte clone and constant target, the router's vaultImpl, signer and owner, setSigner at LaunchRouter.sol:201, the claim line at FeeVault.sol:137, pull and payout lines, both ERC-1271 selectors absent, the all-gas ecrecover, the signer's empty code and nonce, the escrow's unpulled balance, the zero creator balances, the claim digest, an accepted and two refused claims, the launch log and transaction. The pattern and rating follow: a stored signer with an owner-only setter, whose own migration locks the creator's fees, so a migration notice at INFORMATIONAL."
  claims: "a0363d99c22e8eec92d5e3ef032ca85af4d39b0789d40e3c1cb93c8dfe63a8c2"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: creators lose and the claimant sends claim (src/FeeVault.sol:127-137); the router owner, a live key, replaces the signer with setSigner, guarded only by onlyOwner (src/LaunchRouter.sol:201-205), before or after the signer's account takes code."
related: []
---

## What happens

The vault pays a launch's fees only on a claim the router's signer signed with ECDSA. If that signer takes real code, every claim reverts; an EIP-7702 delegation keeps working. The same key owns the router and must rotate before migrating. Its creator balances are zero; fees sit in the escrow.

## Evidence

- [The claim code](https://etherscan.io/address/0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2#code) recovers the signature with ECDSA and requires the router's stored signer; another recipient is refused.
- [The router](https://etherscan.io/address/0x45329a5500a59b0814a7ef9bfb60a1606b98f7f2#code) stores that signer and its owner, and lets the owner replace it with setSigner.
- [The launch transaction](https://etherscan.io/tx/0x06659058bf617e544a91309e22b9e63d2d04a2d41207cdbc024cf3b94c06b406) created this vault as the PEPE launch's fee vault.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone; its target, 0x7604efc5f8ac8c0ea02cba1de485ef8581dff343, is a constant in the code, and the router's vaultImpl() returns the same address. The router's verified source deploys it as a new FeeVault, one per launch. claim(recipient, deadline, nonce, signature) reverts while claimsPaused is set, rejects an expired deadline, pulls the escrow's fees into creatorBalance, and computes router.hashClaim(address(this), identityType, identityId, recipient, nonce, deadline). It then reverts BadSignature unless ECDSA.recover(digest, signature) equals router.signer(), consumes the nonce, and pays creatorBalance[quote] and creatorBalance[token] to the recipient. pull() is open to anyone but only adds to creatorBalance; _payout, the only function that pays it out, is called only from claim. No ERC-1271 selector is in the code. The router stores the signer and its owner; both are 0x31766388dbf990d4b277841409a75f4b8506c6fc at the block, and setSigner is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and the claim compares the recovered address only with router.signer().
- Ruled out: a fixed gas amount on the recovery: the call to address 1 is given all remaining gas (GAS STATICCALL at the only site that pushes 1), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: a direct call for the same act: pull() is open to anyone but only adds to creatorBalance, and _payout is called only from claim.
- Ruled out: a signature another party already acted on and this contract re-checks later: the claim signature is checked in the same call that uses it, so this is a migration notice, not a signature re-check.
- Ruled out: an upgrade path: the clone's target is a constant in its 45-byte code, and the EIP-1967 implementation, admin and beacon slots are zero.
- Ruled out: a dead key: the signer has no code and a nonce of 76 at the block, and claimsPaused is false.
- Ruled out: the vault's own creator balances are zero for both assets at the block; the fees sit in the escrow.
- Ruled out: another copy: 34 addresses run this code; this card is about this address's own state, and the signer is the router's, shared by all of its vaults.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
