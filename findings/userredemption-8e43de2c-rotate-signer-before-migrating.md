---
id: userredemption-8e43de2c-rotate-signer-before-migrating
format: 2
title: Dormant redemption burn trusts a signer key that stops at real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  name: UserRedemption
  code: verified
  code_url: https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x306d96a3d28910693ae9ee8fb41fe660f98ca324'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeSigner from the owner account to replace the signer before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  line: 83
  has: require(signer == recoverSigner(_hash, signature), "invalid signer");
  says: burn compares the recovered signer with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  line: 163
  has: return ecrecover(messageHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile, which forwards all gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  lines:
  - 103
  - 105
  has: function changeSigner(address _signer) external onlyOwner { signer = _signer; }
  says: changeSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: owner()(address)
  is: '0x306d96a3d28910693ae9ee8fb41fe660f98ca324'
  says: the owner at the block is 0x306d…a324
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x306d96a3d28910693ae9ee8fb41fe660f98ca324'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x306d96a3d28910693ae9ee8fb41fe660f98ca324'
  is: 0
  says: the owner account has never sent a transaction, so its key is presumed live
  for:
  - action
  - what
- id: signer
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: signer()(address)
  is: '0x23e37184aba67f7f2865c94985d139f183f40830'
  says: the stored signer at the block is 0x23e3…0830
  for:
  - evidence-1
  - evidence-3
  - what
- id: signer-code
  code: '0x23e37184aba67f7f2865c94985d139f183f40830'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x23e37184aba67f7f2865c94985d139f183f40830'
  is: 0
  says: the signer account has never sent a transaction at the block
  for:
  - notes
- id: token
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: token()(address)
  is: '0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3'
  says: the token it burns at the block is 0x5cb1…17b3
  for:
  - evidence-3
  - what
- id: token-code
  code: '0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3'
  is: empty
  says: the token address has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: token-nonce
  nonce: '0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3'
  is: 0
  says: the token address has never sent a transaction at the block
  for:
  - what
- id: transfer
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  line: 87
  has: token.transferFrom(msg.sender, address(this), amount);
  says: burn calls transferFrom on the token after the signature check
  for:
  - what
- id: immutable-token
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  line: 18
  has: IERC20 public immutable token;
  says: the token address is immutable and cannot be changed
  for:
  - what
- id: reqs-empty
  storage: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000007'
  is: 0
  says: the request list (slot 7) is empty, so no burn has ever completed
  for:
  - what
- id: wrong-signer
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  data: '0x259944d600000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: invalid signer
  says: a burn with a valid signature of another key reverts with invalid signer
  for:
  - what
- id: burn-reverts
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  data: '0x259944d600000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts: true
  says: with the signer slot stubbed to the signing key, burn still reverts at the token call
  for:
  - what
- id: burn-stub
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: burn(uint256,string,bytes)()
  args:
  - 1000
  - ''
  - '0x9386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3':
      code: '0x600160005260206000f3'
  is: ''
  says: with the signer slot stubbed and the token code stubbed, the same burn succeeds
  for:
  - what
- id: no-proxy
  storage: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: owner-only
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  data: '0xaad2b7230000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeSigner from a non-owner reverts with the Ownable error
  for:
  - evidence-2
  - what
- id: fee-guard
  source: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  file: src/contracts/token/UserRedemption.sol
  line: 65
  has: require(amount >= fee, "fee less than minimum");
  says: burn rejects an amount below the fee, which the caller chooses
  for:
  - notes
- id: fee-bps
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: feeBPS()(uint256)
  is: 20
  says: feeBPS is 20 at the block
  for:
  - notes
- id: fee-flat
  call: '0x8e43de2cbbd0624e1177e772d34f6edecdbecfef'
  fn: feeFlat()(uint256)
  is: 100
  says: feeFlat is 100 at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8e43de2c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UserRedemption 0x8e43de2c: burn (UserRedemption.sol lines 58-90) requires signer == recoverSigner(_hash,
    signature) (line 83) with ecrecover (line 163), and the runtime has no ERC-1271 selectors; changeSigner (lines
    103-105) is onlyOwner and the owner 0x306d96a3 is a codeless EOA; the signer 0x23e37184 has no code. PQ-17 INFORMATIONAL
    dormant notice (candidate, source): the token it transfers 0x5cb1c8ef has no code at the block, so burn reverts
    at transferFrom; the owner can rotate the signer. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: burn requires signer == recoverSigner(_hash, signature) with ecrecover, no ERC-1271 selectors; changeSigner is onlyOwner and the owner is a codeless EOA; the signer has no code; the token it transfers has no code at the block so the path is dormant; checks all re-ran green at block 26,438,999. PQ-17 INFORMATIONAL dormant notice."
  claims: "a58eceddc6fd0163e79d503e21074b8e733040bd60e461d015934b209895a9ce"
related: []
---

## What happens

Its burn accepts only an ECDSA signature from the signer in storage; if that account takes real code the signature is refused, while an EIP-7702 delegation still works. The owner can replace the signer with changeSigner. The path is dormant: the token it transfers has no code at the block.

## Evidence

- [burn](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) recovers the signer with ECDSA and requires it to equal the signer kept in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) replaces the signer; only its owner [0x306d…a324](https://etherscan.io/address/0x306d96a3d28910693ae9ee8fb41fe660f98ca324), an account without code, can call it.
- The signer is [0x23e3…0830](https://etherscan.io/address/0x23e37184aba67f7f2865c94985d139f183f40830), an account without code; the token it transfers [0x5cb1…17b3](https://etherscan.io/address/0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3) has none at the block.

## Reviewer notes

### Mechanism

burn (src/contracts/token/UserRedemption.sol, lines 58-90) computes fee = amount * feeBPS / 10000 + feeFlat (feeBPS 20, feeFlat 100, both settable by the owner) and requires amount >= fee (line 65); it adds the fee to feesCollected, builds an EIP-712 digest over msg.sender, amount and user_req_nonce[msg.sender]++ (lines 69-81), and requires signer == recoverSigner(_hash, signature) at line 83. recoverSigner (lines 150-164) reads r, s, v and returns ecrecover(messageHash, v, r, s), which forwards all gas and has no ERC-1271 branch. signer is storage slot 1, set in the constructor (line 49) and written only by changeSigner (lines 103-105, onlyOwner). At the block owner() is 0x306d96a3d28910693ae9ee8fb41fe660f98ca324 and signer() is 0x23e37184aba67f7f2865c94985d139f183f40830; both have no code and nonce 0, so both are presumed live keys. Under EIP-8151 an account with real code recovers nothing, so the require fails for every signature of that signer; an EIP-7702 delegation still recovers. The path is dormant at the block: the immutable token (line 18; token() 0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3) has no code, so token.transferFrom at line 87 reverts; the request list (slot 7) is empty, so no burn has ever completed. The token address has nonce 0, so code could appear there (for example an EIP-7702 delegation by its key holder); the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and recoverSigner has no code-size branch.
- Ruled out: a fixed gas amount: recoverSigner calls the ecrecover builtin, which forwards all gas.
- Ruled out: a dead or unreachable owner: owner() is 0x306d96a3…a324, an account with no code and nonce 0, presumed live; changeSigner from a non-owner reverts.
- Ruled out: a direct call without a signature: burn is the only function that appends to reqs; batchBurn and removeFunds are onlyOwner and move the contract's tokens.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo function.
- Ruled out: closed for good: the immutable token has no code at the block, but its address has nonce 0 and code could appear there (for example an EIP-7702 delegation by its key holder); dormant, not closed.
- Ruled out: a different or unset signer: signer() is 0x23e37184…0830, an account with no code and nonce 0; the constructor set it and changeSigner is its only writer.
- Ruled out: the fee guard closing the path: feeBPS is 20 and feeFlat is 100, so burn needs amount >= 100, which the caller chooses; the owner can change both fees.
- Ruled out: other deployments of the same source have their own immutable token and signer and are their own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
