---
id: contract-346d03be-fixed-signer
format: 2
title: 'MUMUNodeStake stakers'' MCTP locks if its fixed signer key takes code'
status: candidate
severity: CRITICAL
justification: "If the signing key's account takes real code, stakers' MCTP locks for good: nothing can replace the key."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  code: bytecode
  code_url: https://etherscan.io/address/0x346d03bef8de1a2503ae42877514fe8eecb58272#code
  copies: 1
  upgradeable: "no"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: funds-locked
unfixed: third-party
action: Keep the signer key's account free of real code while stakes remain; this contract cannot replace that key.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes the message with the Ethereum signed-message prefix before recovery
  for:
  - what
- id: cmp
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 5b7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c839052603c81205f612717828561368b565b6001600160a01b0390811690871614
  says: the verify helper recovers the signer of the prefixed hash and returns whether it equals the expected address
    (EQ)
  for:
  - evidence-1
  - justification
  - what
- id: slotread
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 601254604080516020601f
  says: the signed functions load the expected signer from storage slot 18 (PUSH1 0x12 SLOAD)
  for:
  - evidence-1
  - justification
  - what
- id: nosstore
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: '601255'
  absent: true
  says: 'no PUSH1 0x12 SSTORE: no function writes slot 18 with a constant slot'
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  slot: 18
  is: '0x000000000000000000000000ee8b45a0c599e8e6512297f99687bf5fe3359147'
  says: slot 18 holds the signer key 0xee8b45a0c599e8e6512297f99687bf5fe3359147
  for:
  - action
  - evidence-1
  - what
- id: signercode
  code: '0xee8b45a0c599e8e6512297f99687bf5fe3359147'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: no1271
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: no1271oz
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector of OpenZeppelin 5.6 is not in the code
  for:
  - evidence-1
- id: unstakesel
  bytecode: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  has: 63adeccf3c
  says: the unstaking function's selector is in the code
  for:
  - what
- id: tx
  tx: '0xcaa7c43d6b221220f56ae2ed5cf742606a519f6c428ea08c47d41f662e4d4218'
  to: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  ok: true
  says: a signed unstaking call to this contract succeeded
  for:
  - evidence-2
- id: xfer
  logs: '0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000346d03bef8de1a2503ae42877514fe8eecb58272'
  - '0x000000000000000000000000d3eafab931231db59562a545b936832720710d7b'
  from: 26385225
  to: 26385225
  count: 1
  has: 21e19e0c9bab2400000
  says: in that block the contract sent 10,000 MCTP to the caller
  for:
  - evidence-2
- id: unstakeev
  logs: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  topic: '0x44b4e7a8906b8a9b411b02a6526c9d0af0b1423767b36fb907b97226514cd1f9'
  from: 26385225
  to: 26385225
  count: 1
  has: 556e5374616b65
  says: the contract logged the transfer as UnStake
  for:
  - evidence-2
- id: bal
  call: '0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  is: '11911239200000000000000000'
  says: the contract holds 11,911,239.2 MCTP
  for:
  - evidence-3
  - what
  - whose
- id: total
  call: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  fn: totalStakeAmount(address)(uint256)
  args:
  - '0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f'
  is: '11911239200000000000000000'
  says: 'the staked total equals the whole MCTP balance: it is the stakers'' tokens'
  for:
  - evidence-3
  - what
  - whose
- id: wcap
  call: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  fn: withdrawFunds(address,uint256)()
  args:
  - '0x98509e66fbf5a68d18ebb01dc4a52ce020fc8d1f'
  - '1'
  from: '0x206757c324981386ae2933dea64103c67a27f1fb'
  reverts_with: Token Balance should Euqal or More than totalStakeAmount!
  says: the withdrawer cannot take even 1 wei of staked MCTP
  for:
  - evidence-3
  - what
- id: no-upgradeto
  selector: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x346d03bef8de1a2503ae42877514fe8eecb58272'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-346d03be, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MUMUNodeStake (unverified, read from bytecode, stays a candidate): stake and unstake accept only
    an ECDSA signature from the key in slot 18 (no code, never sent a transaction), no ERC-1271 selector in either
    form. The refuter read all 67 SSTOREs: none writes slot 18, the owners'' self-call path accepts only setOwner,
    a slot-5 flag and setFeeAddress, and DELEGATECALL bytes are data only, so nothing can replace the key. Unstake
    is the only exit for staked MCTP (11,911,239.2 held) and withdrawFunds reverts for staked tokens, so funds-locked.
    Moved to fixed-signer, PQ-17, INFORMATIONAL (from the study''s LOW under rotate-signer). The refuter agreed
    on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed functions SLOAD slot 18 and compare the ECDSA result to it; no SSTORE reaches slot 18 (other PUSH1 0x12 are a string length and a panic code); withdrawFunds is capped"
  claims: "88bad44770ef5c1f63a34121ea82e72d91996e77117aaa69428c9e8b71d42578"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "135b52eaa0881ef05549a675dbc121127938c882b47a29f9d6142fd7e2888d4a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: stakers lose, and nothing replaces the key or the code. The checks were re-read at the card's block."
  claims: "c2a365b937da8d0b4baea262e8628a4016eadf1ae6c9a7218d421c368110587b"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: stakers' 11.9M MCTP locks for good; the signer in slot 18 is fixed and no upgrade exists; checks re-ran at the block."
  claims: "c2a365b937da8d0b4baea262e8628a4016eadf1ae6c9a7218d421c368110587b"
related: []
---

## What happens

Staking and unstaking MCTP here each need an ECDSA signature from one key kept in storage, sent by the staker, and no function replaces that key. If its account takes real code, it recovers nothing in the staker's transaction, so unstaking stops and 11.9 million staked MCTP stay locked.

## Evidence

- The [code](https://etherscan.io/address/0x346d03bef8de1a2503ae42877514fe8eecb58272#code) compares the recovered address with the key in storage slot 18 and has no ERC-1271 path.
- An [unstaking](https://etherscan.io/tx/0xcaa7c43d6b221220f56ae2ed5cf742606a519f6c428ea08c47d41f662e4d4218) returned 10,000 MCTP to its caller after the signature check.
- The withdrawer's [withdrawFunds](https://etherscan.io/address/0x346d03bef8de1a2503ae42877514fe8eecb58272#code) refuses to take any of the 11,911,239 staked MCTP.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. Selector 0x2ad57a10 (stake, entry 0x1208) and 0xadeccf3c (unstake, entry 0x221f) each load storage slot 18 (PUSH1 0x12 SLOAD at 0x1248 and 0x2257) and call the helper at 0x26de, which builds the eth_sign hash, recovers the signer with ECDSA (0x368b) and returns whether it equals slot 18; false reverts with 'Verify Error!'. Slot 18 holds 0xee8b45a0c599e8e6512297f99687bf5fe3359147 at the block, an account with no code and nonce 0. The four PUSH1 0x12 sites in the code are two SLOADs of slot 18 and two unrelated constants; no PUSH1 0x12 SSTORE exists, and the multisig's self-call functions (setOwner, setFeeAddress, a83a9a98) write other slots. The contract is not a proxy and has no DELEGATECALL. Unstaking transfers the staked MCTP back to the caller (tx 0xcaa7c4..., UnStake event). withdrawFunds (withdrawAddress 0x206757c3...) requires the balance after withdrawal to stay at or above the staked total, which equals the whole balance at the block. Amended text: unstaking pays the caller (xfer), so the staker sends; the signer's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the shifted 0x0b135d3f is in the code.
- Ruled out: a function that replaces the signer: no SSTORE to slot 18 in the code; the owners' proposals reach only setOwner, setFeeAddress and a83a9a98.
- Ruled out: a failure under EIP-8151 with nobody migrating: the study's dossier lists the unstaking replay as succeeding under EIP-8151 and failing only with code at the signer, but that replay is not in the published replay record, so the card does not cite it and rests on the bytecode.
- Ruled out: an exit for staked tokens through the withdrawer: withdrawFunds reverts for even 1 wei of MCTP because the balance equals the staked total.
- Ruled out: a separate effect on stakers: stake, reStake and unstake refuse a caller whose account has code (extcodesize check), so a staker with an EIP-7702 delegation or real code cannot unstake; this is not a signature recovery and is left to the reader.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): stakers lose, and nothing replaces the key or the code.
