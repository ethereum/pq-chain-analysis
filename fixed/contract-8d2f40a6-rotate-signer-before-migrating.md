---
id: contract-8d2f40a6-rotate-signer-before-migrating
format: 2
title: Bag assets lock if a bag's signing key moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a bag's key account takes real code, and the holder can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d2f40a6170295a6d1333db73a52ec8ee04eae12#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace a bag's signing key with the key-rotation function, signed by the current key, before that key's
  account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: recover
  bytecode: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  has: 606082015282805260015afa15
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  has: 5b51902080604435036104f95761046c926104646001600160a01b039384936148d9565b94909461490e565b169116036104d157
  says: the signed hash must equal the one passed in, and the recovered signer must equal the bag's stored key,
    else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: keyslot
  bytecode: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  has: 600d8252604086209160018301948554
  says: the signed function reads the bag record at keccak(tokenId, 13) and its key in the next word
  for:
  - evidence-1
- id: rotate
  bytecode: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  has: 61047d90613912565b9055806104ae575b50507f29b3755a96b5442982657a1a4bbcca2b92c4ff369c17aae3044548d5721969fc8280a280f35b73ffffffffffffffffffffffffffffffffffffffff19825416179055
  says: after the check, function 0xd7c59cc1 increments the nonce and writes a non-zero new key into the bag record
  for:
  - action
  - justification
- id: rotate-holder
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  data: '0xd7c59cc100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x30cd7471'
  says: the rotation reverts with NotOwner when the caller is not the bag's holder
  for:
  - action
- id: no-transfer
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  reverts_with: Transfers are not allowed
  says: bag tokens cannot be transferred, even by their holder
  for:
  - what
- id: key0
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0xc737281c3247df86e8a6f40d31a0ca4e826b357a'
  says: bag 0's key is 0xc737...357a, the signer recovered in the withdrawal
  for:
  - evidence-2
- id: keys
  code: '0xc737281c3247df86e8a6f40d31a0ca4e826b357a'
  is: empty
  says: bag 0's key account has no code at the block
  for:
  - justification
- id: keynonce
  nonce: '0xc737281c3247df86e8a6f40d31a0ca4e826b357a'
  is: 0
  says: bag 0's key has never sent a transaction
  for:
  - notes
- id: holder0
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: bag 0 belongs to a user account
  for:
  - evidence-2
  - whose
- id: holder1
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: bag 1 belongs to the same user account
  for:
  - whose
- id: supply
  call: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  fn: totalSupply()(uint256)
  is: 5
  says: five bags exist
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  is: 749874506457146
  says: the contract holds 0.00075 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  is: 0
  says: the USDT once held in bag 0 has been withdrawn
  for:
  - notes
- id: withdrawal
  tx: '0xdd6e5bc825c420de17e61c32c76a168043a47cbc60354d5d004a463cb5257637'
  to: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  ok: true
  says: the holder withdrew USDT from bag 0 with the key's signature, and it succeeded
  for:
  - evidence-2
  - what
  - whose
- id: payout
  bytecode: '0x8d2f40a6170295a6d1333db73a52ec8ee04eae12'
  has: 6001600160a01b038d165af1
  says: 'the ETH withdrawal''s payout CALL forwards all remaining gas (GAS before the CALL) to the recipient the
    call names, no fixed stipend'
  for:
  - what
- id: mint-key
  tx: '0xbf55909f5817808ff46800f8e60e04c19227ca759c6ced7ae9d9ac42572e595b'
  ok: true
  says: 'bag 0''s mint was sent by the holder 0xa7a4…ed64, whose calldata names 0xc737…357a, the key that bag
    still stores'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d2f40a6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): each of the five non-transferable
    bvgs.net bag tokens releases its assets only on an ECDSA signature from that bag''s stored key, and function
    0xd7c59cc1 replaces the key with a signature from the current one; the contract owner cannot move bag assets.
    A notice to whoever holds each bag key: rotate before the key''s account takes real code, or the bag locks.
    Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: each bag's signed functions require the recovered signer to equal the bag's stored key, a real withdrawal shows the holder's path, and the key-rotation function lets the current key name a new one. The issue needs a key holder to move its account to code, so it is a migration notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "9f7906ef2363565faf60a5548d5a6ec8af79be7dcd404c9788970c7fc2036187"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the move's three elements. Who submits: the bag's holder - all seven signed functions require ownerOf(tokenId), the rotation reverts NotOwner for a non-holder (rotate-holder), and the cited USDT withdrawal was sent by the holder and signed by the bag's key. Whose account vouches: the bag key's account, called first in the holder's transaction; the key is also holder-replaceable by the signed rotation (rotate) before the migration, and with the vouch after it. Nothing else locks: the recovery forwards all gas (recover) and the ETH payout CALL forwards all remaining gas to a holder-named recipient with no fixed stipend (payout). All five bag keys are codeless, nonce 0."
  claims: "9fac0890c1cf92f30710a0a28d424005a5af9343794a9ce377abb4e622b701f4"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node re-read confirms the new own mint-key check: 0xbf55909f\u2026 was sent by the holder 0xa7a4\u2026ed64 with 0xc737\u2026357a in its calldata and its receipt mints bag 0, whose stored key key0 still reads 0xc737\u2026357a."
  claims: "242de7db8b36cbe4d2606dd5d6a448a672d5d0b725e12b538134a5655e99664e"
related: []
---

## What happens

Each bag token holds assets and cannot be transferred; its holder withdraws with a signature from the bag's key, checked with ECDSA. If that key's account takes real code, its signatures stop counting and the bag stays shut; an EIP-7702 delegation keeps working. The contract holds 0.00075 ETH.

## Evidence

- [The contract's code](https://etherscan.io/address/0x8d2f40a6170295a6d1333db73a52ec8ee04eae12#code) recovers the signer with ECDSA and requires it to equal the key stored for the bag.
- [A USDT withdrawal from bag 0](https://etherscan.io/tx/0xdd6e5bc825c420de17e61c32c76a168043a47cbc60354d5d004a463cb5257637), sent by its holder and signed by the bag's key.

## Reviewer notes

### Mechanism

Seven signed functions (selectors 0xd7c59cc1, 0xb9b7e91d, 0xa327637d, 0x7efa05c8, 0x4f923e78, 0x4effa543, 0x0be7b6bf) first require the caller to be ownerOf(tokenId) (else NotOwner 0x30cd7471), read the bag record at keccak(tokenId, slot 13): word 0 is the nonce, word 1 the bag's key. They hash the nonce, the contract address and the arguments with the EIP-191 prefix, require the result to equal the hash passed in (else 0x8b56642d), recover the signer with OpenZeppelin ECDSA (a staticcall to precompile 1 with all gas, pc 0x4aef) and require it to equal the stored key (else 0x8baa579f). 0xd7c59cc1 (tokenId, nonce, hash, signature, newKey) then increments the nonce and, when newKey is not zero, writes it as the bag's key: this is the rotation. getActiveBvgsPublicKeyForToken returns word 1 of the record to the holder. Under EIP-8151 a key account with real code recovers to nothing, so every signed function, rotation included, reverts for that bag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a key with code: the bytecode has no isValidSignature selector and the only recovery site is the ECDSA staticcall at pc 0x4aef.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: An owner sweep: the onlyOwner check (pc 0x4620) is reached only from transferOwnership, renounceOwnership and setDefaultMetadataURI; the owner 0x3e49...5a53 cannot move bag assets.
- Ruled out: Another exit: transfers revert ('Transfers are not allowed'); burn(uint256) runs the standard ERC-721 burn and moves no bag asset.
- Ruled out: Key state: all five bag keys are accounts with no code and nonce 0 at the block; bag 0's key 0xc737...357a is the address recovered in the withdrawal of block 21,835,417 and still the active key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's question: bag 0's own mint transaction (the holder's, with the key in the calldata) carries the key provenance; the move stands on that check.
