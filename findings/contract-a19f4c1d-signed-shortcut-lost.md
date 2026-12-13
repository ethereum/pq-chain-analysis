---
id: contract-a19f4c1d-signed-shortcut-lost
format: 2
title: Relayed withdrawals stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a user's account takes real code, and that user can still withdraw by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  code: bytecode
  code_url: https://etherscan.io/address/0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
value:
  usd: 125
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts will take real code to withdraw by a direct call; relayed withdrawals stop working
  for them.
evidence_level: bytecode
checks:
- id: sel-relayed
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 8063db2c44d61461089e57
  says: the dispatcher routes selector 0xdb2c44d6, the relayed withdrawal, to its body
  for:
  - evidence-1
  - what
- id: relayer-gate
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 33600052602092600b845260ff6040600020541615610b2457
  says: the relayed withdrawal reverts unless the caller is flagged in the relayer mapping (slot 11)
  for:
  - what
- id: set-relayer
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 6105e76136af565b169081156106405760207f4b36b2e66f38ed349bec532105790177f1283bcbc094e6cd48565195d3033c439183600052600b82526106358160406000209060ff801983541691151516179055
  says: setRelayer runs the owner check, refuses the zero address and sets the relayer flag in slot 11
  for:
  - what
- id: only-owner
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b6001600160a01b036000541633036136c35756
  says: the owner check compares the caller with the owner in slot 0
  for:
  - what
- id: owner
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: owner()(address)
  is: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
  says: the owner who can whitelist relayers at the block
  for:
  - what
- id: owner-code
  code: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: typehash
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 7f934031afcdd7e797f16578e74b407c7e673cde24a5f1405cebc74d577f53cbed
  says: the relayed withdrawal hashes an EIP-712 struct with this type hash
  for:
  - what
- id: cmp-user
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b1603610ab25760018401809411610a9c57
  says: the relayed withdrawal reverts unless the recovered address equals the user argument, then raises the user's
    nonce
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b604051638baa579f60e01b8152600490fd
  says: the mismatch target reverts with InvalidSignature (0x8baa579f)
  for:
  - evidence-1
  - what
- id: all-gas
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 60015afa
  says: the recovery calls the precompile at address 1 with all remaining gas
  for:
  - justification
- id: no-1271
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-withdraw
  selector: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: withdraw(bytes32,address,uint256)
  says: the code has the direct withdraw(bytes32,address,uint256)
  for:
  - action
  - evidence-2
  - what
- id: direct-withdraw
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 336000526004602052604060002082600052602052604060002083600052602052604060002061190d8282546135da565b905561191a8133856137f456
  says: withdraw lowers the caller's own balance slot4[caller][key id][token] and transfers the token to the caller,
    with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: paused
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - justification
- id: relayer-owner
  storage: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  slot: '0x15473281784da55cecbe617313937e98ec3fbf178a10d06e2084130234b05fe7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner 0xae2c...9a3e is a whitelisted relayer (slot 11 mapping)
  for:
  - notes
- id: relayer-2
  storage: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  slot: '0xd4e2dc4828d3af548d70bc7062bb6de0c394937e666fa7c016d846bc74fd9035'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x3b51...92ed is a whitelisted relayer (slot 11 mapping)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a19f4c1d-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Row added in review (second issue on this address). Unverified contract read from bytecode: the
    relayed withdrawal (0xdb2c44d6), open only to whitelisted relayers, pays out only when the recovered address
    equals the user named in the call, with no ERC-1271 path; withdraw(bytes32,address,uint256) pays the caller
    the same balance with no signature. A user whose account takes real code loses only the relayed path: PQ-19,
    INFORMATIONAL. The earlier note''s ''after a delay'' was wrong: both paths share the same lock. My correction
    before the refuter: the author left open which relayers are whitelisted; an explorer''s log index shows two
    setRelayer events (the owner and 0x3b51...92ed), and the slot-11 mapping at the block confirms both, so the
    path is live; added those storage checks and removed the question (author''s draft kept as draft-author.json).
    Refuter agreed with the corrected card, no objection. Candidate on bytecode evidence.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp-user requires the relayed withdrawal's signer to be the named user with no ERC-1271; direct-withdraw pays the caller's own slot-4 balance with no signature"
  claims: "b86fd0c14b31b0fb2aaa26ea4847210d44b0625d99ec64d49c51ff3eef63b9fe"
related: []
---

## What happens

Users withdraw their own balance by a direct call, or a relayer the owner whitelists submits a withdrawal the user signed with ECDSA. Once a user's account takes real code, its signed withdrawals revert; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- The [code](https://etherscan.io/address/0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733#code) reverts a relayed withdrawal unless the recovered signer is the user named in the call, and has no ERC-1271 path.
- The [code](https://etherscan.io/address/0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733#code) also pays the caller its own balance through withdraw(bytes32,address,uint256), with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0xdb2c44d6 takes (user, key id, token, amount, recipient, deadline, signature). It reverts unless the caller is whitelisted in slot 11 (setRelayer, owner-only), the deadline has not passed and the amount is at most the user's available balance (slot4[user][key id][token] minus slot6, the part locked in positions). It hashes an EIP-712 struct (typehash 0x934031af...) with the user's nonce from slot 9, recovers it with ECDSA (all gas forwarded to the precompile) and reverts with InvalidSignature (0x8baa579f) unless the recovered address equals the user argument. It then increments the nonce, lowers slot4[user][key id][token] and transfers the token to the recipient. Selector 0xa6fb97d1, withdraw(bytes32,address,uint256), runs the same available-balance check for msg.sender, lowers slot4[msg.sender][key id][token] and transfers the token to msg.sender, with no signature, no relayer check, no time check and no pause check. Neither path reads the pause flag; the contract is not paused at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the user's own signature as the only way out: withdraw(bytes32,address,uint256) pays the caller the same available balance without a signature; it reads no timestamp, so the earlier note's 'direct exit after a delay' has no delay in the code.
- Ruled out: an ERC-1271 path for a user with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a break with nobody migrating: the recovery forwards all gas to the precompile (PUSH1 1, GAS, STATICCALL).
- Ruled out: a pause blocking the direct exit: neither withdrawal path reads the pause flag, and paused() is false at the block.
- Ruled out: the stored-signer paths (signed position actions, the admin signer for registration) are the separate card contract-a19f4c1d-rotate-signer-before-migrating; balances locked in positions (slot 6) are outside both withdrawal paths alike.
- Ruled out: a dormant relayed path: two relayers are whitelisted at the block (the owner and 0x3b51...92ed), the only two setRelayer events an explorer's log index shows for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
