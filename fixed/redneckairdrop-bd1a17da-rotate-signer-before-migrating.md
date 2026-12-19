---
id: redneckairdrop-bd1a17da-rotate-signer-before-migrating
format: 2
title: Airdrop signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer's signatures stop recovering once its account takes real code; the owner can set a new
  Signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  name: RedneckAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xbd1a17da323c17d427a22bb5ab3de9692a055d83#code
  copies: 1
  upgradeable: 'no'
  admin: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new Signer with setSigner before the current Signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2570
  has: contract RedneckAirdrop is
  says: the contract's name
  for:
  - name
- id: claim
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2599
  has: require(getSigner(redneck) == Signer, "!Signer");
  says: claimAirdrop requires the recovered signer to equal Signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  lines:
  - 2562
  - 2565
  has: ECDSAUpgradeable.recover(digest, redneck.signature)
  says: the signed path recovers the signer with ECDSA from the signature
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2606
  has: DewToken.transfer(msg.sender,redneck.amount);
  says: claimAirdrop transfers the token to the caller
  for:
  - evidence-1
  - what
- id: signer
  call: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  fn: Signer()(address)
  is: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  says: the stored Signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  is: empty
  says: the Signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  min: 1
  says: the Signer account has sent transactions
  for:
  - what
- id: set
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2617
  has: Signer=_newSigner;
  says: setSigner assigns Signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-guard
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2616
  has: function setSigner(address _newSigner)external onlyOwner{
  says: setSigner carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-fail
  call: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setSigner from a non-owner reverts OwnableUnauthorizedAccount
  for:
  - action
- id: set-ok
  call: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  from: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  reverts: false
  says: the same call from the owner address passes
  data: '0x6c19e783000000000000000000000000903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  for:
  - action
- id: owner
  call: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  fn: owner()(address)
  is: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  says: the owner reads as the same address as the Signer
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x903e8c6e30361a7fc7cd0a4e4880b9c2e2f4cd40'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
- id: erc1271
  bytecode: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: guard-bal
  source: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  file: RedneckAirdrop.sol
  line: 2602
  has: require(DewToken.balanceOf(address(this)) >= redneck.amount,"No Enough Balance");
  says: claimAirdrop requires the contract's token balance to be at least the amount
  for:
  - what
- id: bal
  call: '0x44dd68eb089c304624f4315fed4770d7b5eaace5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  is: '20023479155016214'
  says: the token balance the contract holds at the block
  for:
  - what
- id: token
  call: '0xbd1a17da323c17d427a22bb5ab3de9692a055d83'
  fn: DewToken()(address)
  is: '0x44dd68eb089c304624f4315fed4770d7b5eaace5'
  says: the token the guard reads is the one balanceOf was read on
  for:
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
- who: r-0xbd1a17da, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer''s signatures stop recovering once its account takes real code;
    the owner can set a new Signer first.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirdrop (RedneckAirdrop.sol:2598-2608) compares ECDSA recover to Signer and requires balance >= amount (read 20023479155016214); setSigner is onlyOwner (2616); every sentence is backed."
  claims: "174dea0d2d435d2b23766d9cda0ca39c3b7251da2a66a4178c9073b0771cc17f"
related: []
---

## What happens

claimAirdrop transfers tokens to a caller whose ECDSA signature recovers to the stored Signer. It also needs the token balance to cover the amount; that balance reads 20023479155016214. The Signer has no code and has sent transactions; setSigner, guarded by onlyOwner, replaces it.

## Evidence

- [claimAirdrop](https://etherscan.io/address/0xbd1a17da323c17d427a22bb5ab3de9692a055d83#code) requires the recovered signer to equal Signer, then transfers tokens to the caller.
- [setSigner](https://etherscan.io/address/0xbd1a17da323c17d427a22bb5ab3de9692a055d83#code) sets Signer and carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

claim: claimAirdrop compares the recovered address with Signer; recover: the recovery is ECDSAUpgradeable.recover; pay: the transfer line; signer, signer-eoa, signer-nonce: the stored Signer, its empty code and its nonce at the block; set, set-guard, set-fail, set-ok: setSigner assigns Signer under onlyOwner, a non-owner call reverts and the owner address call passes; owner, owner-eoa: owner() reads the same address as Signer and that account has no code; erc1271: the runtime code holds no 0x1626ba7e. guard-bal, bal, token: claimAirdrop also requires the token balance to cover the amount; the balance reads 20023479155016214 on the token DewToken() returns.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the runtime code holds no 0x1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
