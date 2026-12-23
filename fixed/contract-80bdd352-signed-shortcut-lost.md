---
id: contract-80bdd352-signed-shortcut-lost
format: 2
title: Signed After Patmos claims stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; it can still give tokens directly, and the owner can
  set a new key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  code: bytecode
  code_url: https://etherscan.io/address/0x80bdd352510dc5f180fa5c6fa3477b19feb1a807#code
  copies: 1
  upgradeable: 'no'
  admin: '0x764d2f2e65153a08c5509235334b08be2ae02915'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer before the signer's account takes real code; until it is set, give tokens with relayClaimNFT.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  fn: claimNFT(uint256,string,bytes)
  says: the signed claim function is in the code
  for:
  - evidence-1
- id: signed-ok
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0xc845cb810000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e22483d8ba22d48b22b1fd1de468bde9dc443dc310a727c82fae09c818a6d231f18121e590dbeab0bbc6cfbcb7cfa3f863ba9e3d240cc84657ddbe5c7a418e61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with the signer slot set to a test key, a claim of token 3 signed by that key over the caller, token, observation
    and nonce succeeds
  for:
  - evidence-1
  - what
- id: signed-wrong
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0xc845cb810000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e22483d8ba22d48b22b1fd1de468bde9dc443dc310a727c82fae09c818a6d231f18121e590dbeab0bbc6cfbcb7cfa3f863ba9e3d240cc84657ddbe5c7a418e61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: 'the same claim against the stored signer reverts InvalidSignature(): the recovered address must equal the
    signer'
  for:
  - evidence-1
  - what
- id: zero-rec
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0xc845cb810000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf645eedf'
  says: a signature whose recovery returns nothing reverts ECDSAInvalidSignature() before the signer comparison
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-bc
  bytecode: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  has: 6020604051602081039080840390855afa
  says: the call to the recovery precompile forwards all remaining gas
  for:
  - evidence-1
- id: no1271
  bytecode: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: signer
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  fn: signer()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  fn: owner()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the owner at the block is the same account
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: signer-nonce
  nonce: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 1718
  says: the owner and signer account has sent 1,718 transactions
  for:
  - notes
- id: setsigner-owner
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-other
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setSigner from any other account reverts OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: setsigner-zero
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000000'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  reverts_with: '0xd92e233d'
  says: setSigner refuses the zero address (ZeroAddress())
  for:
  - action
- id: relay-signer
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0x71c06d1100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 0x
  says: relayClaimNFT called by the signer gives token 3 with no signature
  for:
  - evidence-2
  - what
- id: relay-other
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0x71c06d1100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30c1519a'
  says: relayClaimNFT from any other account reverts OnlySignerAllowed()
  for:
  - evidence-2
- id: withdraw-owner
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0xc1c2c20c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000764d2f2e65153a08c5509235334b08be2ae0291500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 0x
  says: withdrawNFTs called by the owner succeeds
  for:
  - whose
- id: withdraw-other
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  data: '0xc1c2c20c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: withdrawNFTs from any other account reverts OwnableUnauthorizedAccount
  for:
  - whose
- id: nft
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  fn: nftContract()(address)
  is: '0x83e2654994264333e6fdfe2e43eb862866746041'
  says: the collection this claimer serves
  for:
  - what
- id: nft-name
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: name()(string)
  is: Ikonberg - After Patmos
  says: the collection's name
  for:
  - what
- id: nft-bal
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  is: 63
  says: this address holds 63 After Patmos NFTs
  for:
  - what
- id: avail
  call: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  fn: availableCount()(uint256)
  is: 63
  says: 63 tokens are claimable at the block
  for:
  - what
- id: tok3
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: ownerOf(uint256)(address)
  args:
  - '3'
  is: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  says: token 3 is held here
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  is: 0
  says: this address holds 0 wei
  for:
  - notes
- id: born-before
  code: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  at: 23898180
  is: empty
  says: no code before block 23,898,181
  for:
  - notes
- id: born
  code: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  at: 23898181
  is: contract
  says: deployed at block 23,898,181
  for:
  - notes
- id: born-owner
  logs: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 23898181
  to: 23898181
  count: 1
  has: 764d2f2e65153a08c5509235334b08be2ae02915
  says: ownership went to 0x764d...2915 at deployment
  for:
  - notes
- id: deposit-tx
  tx: '0x6a8a4f0eab95479cc33da6c5e5a657cb01f3eb95492f2cd859c3cb3518bf60b4'
  to: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  ok: true
  says: the owner's depositNFTs transaction succeeded
  for:
  - evidence-3
  - whose
- id: deposit-logs
  logs: '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807'
  topic: '0x8d66bac62beb4b8362a44ffe462d923e3237556ade9a8a2508df6097004847da'
  from: 23898181
  to: 23898181
  count: 63
  says: 63 NFTDeposited events at block 23,898,181
  for:
  - evidence-3
- id: deposit-transfers
  logs: '0x83e2654994264333e6fdfe2e43eb862866746041'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000764d2f2e65153a08c5509235334b08be2ae02915'
  - '0x00000000000000000000000080bdd352510dc5f180fa5c6fa3477b19feb1a807'
  from: 23898181
  to: 23898181
  count: 63
  says: 63 After Patmos tokens moved from the owner to this address at block 23,898,181
  for:
  - evidence-3
  - whose
- id: old-withdrew
  logs: '0x83fb8ff0eab0f036c4b3dc301483d571c5573a07'
  topic: '0xbcc8fe70ca8bacb5e7c02b4671a4f8d7d3217b6706bc2e6f405c43d8954c055c'
  from: 23898181
  to: 23898181
  count: 63
  has: 764d2f2e65153a08c5509235334b08be2ae02915
  says: the retired claimer emitted 63 NFTWithdrawn events to 0x764d...2915 at block 23,898,181
  for:
  - notes
- id: old-signer
  call: '0x83fb8ff0eab0f036c4b3dc301483d571c5573a07'
  fn: signer()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the retired claimer has the same signer
  for:
  - notes
- id: old-bal
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83fb8ff0eab0f036c4b3dc301483d571c5573a07'
  is: 0
  says: the retired claimer holds no After Patmos token
  for:
  - notes
- id: relay-realcode
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000034000000000000000000000000080bdd352510dc5f180fa5c6fa3477b19feb1a8070000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a471c06d11000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000083e2654994264333e6fdfe2e43eb8628667460410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000246352211e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000080bdd352510dc5f180fa5c6fa3477b19feb1a80700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002473b2e80e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000080bdd352510dc5f180fa5c6fa3477b19feb1a807000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024702cbbae000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000'
  from: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  override:
    '0x80bdd352510dc5f180fa5c6fa3477b19feb1a807':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: with the signer set to Multicall3 (real code), its relay gives token 3 to the recipient, marked claimed,
    with no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-80bdd352, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AfterPatmos claimer 0x80bd (unverified, judged from bytecode): claimNFT recovers the caller''s claim
    with OZ tryRecover against the stored signer (slot 1); a zero recovery reverts ECDSAInvalidSignature; no ERC-1271.
    Live: it holds 63 claimable After Patmos NFTs (deposited by the owner at block 23,898,181). The signer (also
    owner, EIP-7702-delegated account) can give the same token by relayClaimNFT with no signature (a state-override
    call with a real-code signer still succeeds), so PQ-17 -> PQ-19 (signed-shortcut-lost) per step 3. LOW -> INFORMATIONAL,
    liveness. The refuter objected that it is PQ-19 and that claims do not stop for the signer; the author moved
    and reworded it, and the refuter then agreed. Requeued from unreviewed by this reader because it holds NFTs.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block checks establish live signed claims for 63 NFTs, reverting zero recovery, and a surviving relayClaimNFT path from real code, supporting PQ-19; no duplicate is filed."
  claims: "7162e80dcfb8bee4d4e02288b0bd3792fa806299718add070d50373473aad054"
related: []
---

## What happens

Claimants take this claimer's NFTs with a signature from its signer key, or the signer gives them directly. It holds 63 After Patmos NFTs, all claimable. If the signer's account takes real code, signed claims revert; the signer still gives tokens directly. An EIP-7702 delegation still works.

## Evidence

- [claimNFT](https://etherscan.io/address/0x80bdd352510dc5f180fa5c6fa3477b19feb1a807#code) recovers the signature with ecrecover and needs the stored signer; a recovery that returns nothing reverts.
- [relayClaimNFT](https://etherscan.io/address/0x80bdd352510dc5f180fa5c6fa3477b19feb1a807#code) gives tokens with no signature when the signer calls it, even from real code; the owner can set a new key.
- [The owner deposited the 63 NFTs](https://etherscan.io/tx/0x6a8a4f0eab95479cc33da6c5e5a657cb01f3eb95492f2cd859c3cb3518bf60b4) at block 23,898,181.

## Reviewer notes

### Mechanism

No verified source; read from the bytecode and calls at the block. claimNFT (0xc845cb81) is non-reentrant, refuses a caller already marked claimed and an observation shorter than one byte, needs the token marked deposited, not marked claimed and held here, then hashes the caller, token id, observation and the caller's nonce, applies the Ethereum signed-message prefix and recovers with OpenZeppelin ECDSA (ecrecover with all remaining gas). A zero recovery reverts ECDSAInvalidSignature(); a recovered address other than the signer in slot 1 reverts InvalidSignature(). On success it raises the caller's nonce, marks the caller and token claimed and sends the token. A test key placed in slot 1 by a state override makes a claim of token 3 succeed; the same call against the stored signer reverts InvalidSignature(). setSigner (owner only, non-zero) writes slot 1. relayClaimNFT checks only that the caller is the signer in slot 1 and recovers nothing; with slot 1 set to Multicall3 by a state override, a relayClaimNFT call from Multicall3 gives token 3 to the recipient, marks the recipient claimed and leaves the token unavailable, the same act as a signed claim. withdrawNFTs is owner only. Of the 32 selectors, only claimNFT reaches the precompile call. The signed path is live: signer and owner are 0x764d...2915, an account with an EIP-7702 delegation, and 63 tokens are claimable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the code holds no isValidSignature selector and claimNFT has no branch before the recovery that asks the signer.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a retired or unused copy: this address holds 63 After Patmos NFTs, 63 claimable; the earlier claimer 0x83fb8ff0eab0f036c4b3dc301483d571c5573a07, with the same signer, sent 63 tokens to the owner in block 23,898,181, the block this address was deployed and received 63 tokens, and holds none at the block.
- Ruled out: a stored-key notice with no way around it: the signer can do the same act, giving a token to a claimant, directly with relayClaimNFT, which checks the caller and no signature and works from an account with real code; so only the signed shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
