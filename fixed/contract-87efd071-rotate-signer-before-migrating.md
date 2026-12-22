---
id: contract-87efd071-rotate-signer-before-migrating
format: 2
title: Vault contents lock if a vault's signing key account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a vault key's account takes real code; the key holder can replace the key first by a
  signed key change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87efd071681fd33710d459cb4da2dfd236619801'
  code: bytecode
  code_url: https://etherscan.io/address/0x87efd071681fd33710d459cb4da2dfd236619801#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace a vault's signing key through the signed key change before that key's account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - what
- id: slot
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 5b5f878152600d602090815260408083206001810154
  says: the signature check loads the vault record at mapping slot 13 keyed by token id, including the key at offset
    1
  for:
  - what
- id: cmp
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 5b60018501549091506001600160a01b03808316911614612f26576040517f8baa579f00000000000000000000000000000000000000000000000000000000815260040160405180910390fd
  says: the recovered signer must equal the vault's stored key, else the call reverts with 0x8baa579f
  for:
  - evidence-1
  - justification
  - what
- id: rot
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 866006811115612f4c57612f4c614b55565b148015612f6157506001600160a01b03871615155b15612f915760018401805473ffffffffffffffffffffffffffffffffffffffff19166001600160a01b038916179055
  says: after a valid signature for operation 0 with a non-zero new key, the vault's stored key is overwritten
  for:
  - action
  - evidence-1
  - justification
- id: rotfn
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 5f87612de8565b6040516001600160a01b038316815286907fc58f187461d8fe0baa4f6561df3f4bdf3df79e1876f863105bb80b344bdd413a
  says: the key-change function calls the signature check with operation 0 and emits the key-change event
  for:
  - action
  - evidence-1
  - justification
- id: owner-check
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 9
  reverts_with: '0x30cd7471'
  says: per-vault calls revert with 0x30cd7471 when the caller is not the token holder
  for:
  - what
- id: key9
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 9
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x23a774fd20274a1dbd7fff72be8a59a29a7c87df'
  says: vault 9 has its own stored key
  for:
  - what
- id: key9-slot
  storage: '0x87efd071681fd33710d459cb4da2dfd236619801'
  slot: '0x7b6f1ece0cbe5122a575776770f0494c2d57ed2a50e36c2ba0d811d70ee03b65'
  is: '0x00000000000000000000000023a774fd20274a1dbd7fff72be8a59a29a7c87df'
  says: the key the signature check reads for vault 9 (slot 13 record, offset 1) is that key
  for:
  - what
- id: key9-code
  code: '0x23a774fd20274a1dbd7fff72be8a59a29a7c87df'
  is: empty
  says: vault 9's key has no code today
  for:
  - justification
- id: key9-nonce
  nonce: '0x23a774fd20274a1dbd7fff72be8a59a29a7c87df'
  is: 0
  says: vault 9's key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  fn: owner()(address)
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: the contract's owner
  for:
  - whose
- id: owner-tokens
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: 10
  says: the owner holds 10 vault tokens
  for:
  - whose
- id: supply
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  fn: totalSupply()(uint256)
  is: 11
  says: 11 vault tokens exist
  for:
  - whose
- id: bag10
  call: '0x87efd071681fd33710d459cb4da2dfd236619801'
  data: '0x34b25029000000000000000000000000000000000000000000000000000000000000000a'
  from: '0xb6f6ac47ad5778ec7f329ecadfd7fbbb1b77dddb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the one vault not held by the owner lists only a USDC entry of zero
  for:
  - whose
- id: tx
  tx: '0x5a5af01a4f83a2a669a85db998717d3bb302fdbead145226fdee82fdd2f7bfb0'
  to: '0x87efd071681fd33710d459cb4da2dfd236619801'
  ok: true
  says: a signed ERC-20 withdrawal (selector 0x7efa05c8) from vault 1 succeeded
  for:
  - evidence-2
- id: sel-wd
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 637efa05c8
  says: the dispatcher routes selector 0x7efa05c8, the signed ERC-20 withdrawal
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: rot-caller
  bytecode: '0x87efd071681fd33710d459cb4da2dfd236619801'
  has: 5b33612b4d86611c83565b6001600160a01b031614612b74576040516330cd747160e01b815260040160405180910390fd
  says: the key-change function first requires the caller to be ownerOf(tokenId), else it reverts with 0x30cd7471
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87efd071, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): each of the 11 BVGS vault NFTs
    releases its contents only on a signature from that vault''s stored key (no ERC-1271 path), and the holder can
    rotate the key with a signed key change; unrotated, the contents lock (funds-locked). The old note''s ''signer
    is the owner'' was wrong: each vault has its own key. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: each vault's withdrawals and key changes need its stored key's ECDSA signature with no ERC-1271 path, and the signed key change rotates it; unrotated, the contents lock. A migration notice at INFORMATIONAL with funds-locked impact, candidate on bytecode evidence."
  claims: "b4dc1be42fbfbf811e0c60559eb2e0cecd1193b822d9b5508f044058bc5c5fc7"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
related: []
---

## What happens

Each vault token here has its own stored signing key; withdrawals and key changes need the token holder to call and that key to sign with ECDSA. If a key's account takes real code, its signatures stop counting and that vault's contents stay locked; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x87efd071681fd33710d459cb4da2dfd236619801#code) compares the recovered signer with the vault's stored key and reverts on a mismatch; a signed key change replaces it.
- [A withdrawal](https://etherscan.io/tx/0x5a5af01a4f83a2a669a85db998717d3bb302fdbead145226fdee82fdd2f7bfb0) released tokens from a vault through this signed path.

## Reviewer notes

### Mechanism

Seven signed functions (withdrawals of ETH, ERC-20 and NFTs, batch withdrawal, key change and others) first require msg.sender == ownerOf(tokenId), then call one internal check (0x2de8). It loads the vault record at mapping slot 13 keyed by token id (nonce, then key at +1), rebuilds the message hash (it must equal the supplied hash), recovers the signer through OpenZeppelin ECDSA (precompile call with all remaining gas, 0x3bf1) and reverts with 0x8baa579f unless it equals the stored key (0x2eda-0x2f25). It then increments the nonce; when the operation is 0 (the key change, selector 0xd7c59cc1) and the new key is non-zero, it writes the new key (0x2f3b-0x2f90) and emits an event. So a key whose account takes real code can neither withdraw nor rotate; the holder must rotate first. At the block 11 vault tokens exist; 10 belong to the contract owner 0xa7a4...ed64 (an EIP-7702 delegated EOA), token 10 to another address with an empty USDC entry. Vault keys hold no code and have sent no transactions (token 9 key 0x23a7...87df, nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct exit: every outgoing transfer (CALL at 0x1997, 0x20ef, 0x23ea, 0x294b) sits in a function that calls the signature check; the other CALLs pull deposits from the caller (0x11b9, 0x14d9, 0x1e32, 0x24e4) or are the ERC-721 receiver hook (0x3652).
- Ruled out: an owner sweep or key reset: the onlyOwner check (0x3211) is used only by renounceOwnership, transferOwnership and a string setter (selector 0x95480879).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0x3bf0), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the bytecode has no isValidSignature call; the recovered address is compared with the stored key only.
- Ruled out: ETH withdrawal uses a 2,300-gas transfer, but to a recipient the caller names, not to the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
