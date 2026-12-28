---
id: contract-09c6b377-signer-upgrade-only
format: 2
title: Dormant USDT pool trusts one approval key that only an upgrade can replace
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  code: bytecode
  code_url: https://etherscan.io/address/0x09c6b377861b78ffd473ec320402e52eb9d16627#code
  proxy_of: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  copies: 5
  family: b4f77b9d55d3c8bcc1acf85f855eb8a8
  upgradeable: 'yes'
  admin: '0x91cf6bf1946269ba9023c8e922b5053923e094d5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade this pool through its factory to a new signer before the deposit signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: slot11
  storage: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  slot: '0xb'
  is: '0x000000000000000000000000195d3faab51c8944affa471d353240fa7f914b81'
  says: the stored signer key is 0x195d3faab51c8944affa471d353240fa7f914b81
  for:
  - what
- id: cmp
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 6119bc8286611d5a565b600b546001600160a01b03908116911614
  says: the recovered address is compared with storage slot 11
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: init-signer
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 61014090940151600a9093018054851693821693909317909255
  says: the initializer writes the signer into slot 1 + 10 = 11
  for:
  - action
  - justification
  - what
- id: deposit-sig
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 5b6112573386868686866118b2565b61129757
  says: deposit passes the caller and its arguments to the signature check and reverts when it fails
  for:
  - what
  - whose
- id: contrib
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 5b33600090815260456020526040812080548892
  says: deposit records the amount under the caller's address
  for:
  - whose
- id: token
  call: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  fn: depositToken()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool takes USDT
  for:
  - what
  - whose
- id: signer-code
  code: '0x195d3faab51c8944affa471d353240fa7f914b81'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: end
  storage: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000068b49abb'
  says: the deposit window's end time is 1,756,666,555, before the block
  for:
  - what
- id: in-progress
  call: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  fn: isInProgress()(bool)
  is: 'false'
  says: the deposit window is not open at the block
  for:
  - what
- id: chg-guard
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 5b600e546001600160a01b031633146105d85760405163379d745160e11b
  says: changeEndTime requires the caller to be the initiator stored in slot 14
  for:
  - what
- id: chg-write
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: '6003805490829055'
  says: changeEndTime writes the new end time into slot 3
  for:
  - what
- id: initiator
  call: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  fn: initiator()(address)
  is: '0xa9469206473c41646c42a2433437ceAa992c4d54'
  says: the initiator is 0xa9469206473c41646c42a2433437ceaa992c4d54
  for:
  - what
- id: initiator-nonce
  nonce: '0xa9469206473c41646c42a2433437ceaa992c4d54'
  is: 355
  says: the initiator account has a nonce of 355
  for:
  - what
- id: released
  call: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  fn: isReleased()(bool)
  is: 'false'
  says: the pool is not released, so changeEndTime is still open
  for:
  - what
- id: pool-owner
  call: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  fn: owner()(address)
  is: '0x91CF6BF1946269bA9023C8E922b5053923e094d5'
  says: the pool's owner is the factory contract
  for:
  - action
  - justification
- id: pool-auth
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 5b336114877f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054
  says: the owner check used by the pool's upgrade compares the caller with the Ownable owner
  for:
  - action
  - justification
  - what
- id: factory-upgrade
  bytecode: '0x44eeb71c40d824b6bf492db8f7d3e4fbd73d29a6'
  has: 63278f794360e11b9091526001600160a01b03821690634f1ef286
  says: the factory has a function that calls a pool's upgradeToAndCall
  for:
  - action
  - justification
- id: factory-owner-check
  bytecode: '0x44eeb71c40d824b6bf492db8f7d3e4fbd73d29a6'
  has: 5b62000a8f620011c7565b
  says: that factory function first runs the owner check
  for:
  - justification
- id: factory-map
  storage: '0x91cf6bf1946269ba9023c8e922b5053923e094d5'
  slot: '0x645d14d695b1dd2c5b15b5bacdf18232c9761fb6c0a113a1db03482d70c99828'
  is: '0x00000000000000000000000009c6b377861b78ffd473ec320402e52eb9d16627'
  says: the factory maps this pool's id to this address
  for:
  - action
- id: factory-owner
  call: '0x91cf6bf1946269ba9023c8e922b5053923e094d5'
  fn: owner()(address)
  is: '0x19d9ed98093d2e76b911d867BBd203d40E327EF0'
  says: the factory's owner is 0x19d9ed98093d2e76b911d867bbd203d40e327ef0
  for:
  - justification
- id: factory-owner-nonce
  nonce: '0x19d9ed98093d2e76b911d867bbd203d40e327ef0'
  is: 4
  says: the factory's owner has a nonce of 4
  for:
  - justification
- id: factory-signer
  call: '0x91cf6bf1946269ba9023c8e922b5053923e094d5'
  fn: signerAddress()(address)
  is: '0x195D3fAAb51C8944AFfa471D353240fa7f914B81'
  says: the factory names the same key its signerAddress
  for:
  - action
- id: min-check
  bytecode: '0xa3da6a9c55244fb092e1693c57ded9591b692b91'
  has: 5b600554811015611ab15760405162461bcd60e51b815260206004820152601060248201526f105b5bdd5b9d081d1bdbc81cdb585b1b
  says: deposit reverts 'Amount too small' when the amount is below storage slot 5
  for:
  - what
- id: min-slot
  storage: '0x09c6b377861b78ffd473ec320402e52eb9d16627'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000008ac7230489e80000'
  says: the minimum deposit amount is 10e18 raw units
  for:
  - what
- id: usdt-supply
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: totalSupply()(uint256)
  is: '84296691994493958'
  says: USDT's whole supply is 8.43e16 raw units, below the pool's minimum deposit
  for:
  - what
- id: "who-sends"
  call: "0x09c6b377861b78ffd473ec320402e52eb9d16627"
  data: "0xd9c26b8500000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0xf645eedf"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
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
- who: r-09c6b377, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: extending the window reopens nothing; the minimum deposit (10e18 raw USDT units, 10 trillion
    USDT) exceeds USDT''s total supply, so the card should say deposits are impossible at current settings and only
    an upgrade by the factory owner can make them possible; title: ''deposits stop'' implies deposits work today;
    the card should present the signer issue as a notice on a pool whose deposits are already dormant (the card
    was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: USDT deposit pool proxy, unverified: deposits need an OpenZeppelin 5.x ECDSA approval from the signer
    in slot 11, no ERC-1271; only the initializer writes that slot, so only an upgrade ordered by the factory''s
    owner replaces it. Moved from PQ-17 rotate-signer to signer-upgrade-only, INFORMATIONAL, candidate (bytecode).
    Correction on the refuter''s objection: deposits are impossible at current settings (minimum 10e18 raw units
    exceeds USDT''s whole supply); the card now says so.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit compares the recovered signer with slot 11, no ERC-1271 (cmp, recover, no1271); only the initializer writes it and only a factory-ordered upgrade replaces it (init-signer, factory-upgrade)"
  claims: "079d190025c216fd384e26e853fc5db1cdc4fb4963e820526d5a0df0924cc319"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks re-ran ok; deposits need the stored signer's approval, the window is closed and the pool holds nothing; its factory owner can upgrade it, so only a refused act is lost."
  claims: "397f7d16d9934a4b7e90975913b6bef5133653c6bd6f4741f7e34a27fac66f53"
related: []
---

## What happens

This USDT pool takes deposits only with an ECDSA approval from one signer key set at creation. If that key takes real code, deposits stop until an upgrade and depositors can't make it vouch. None can be made now: the minimum exceeds all USDT that exists.

## Evidence

- The pool's [code](https://etherscan.io/address/0xa3da6a9c55244fb092e1693c57ded9591b692b91#code) compares the recovered address with one stored key and has no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code, read from bytecode. deposit(uint256,uint256,uint256,uint256,bytes) runs nonReentrant and whenNotPaused, then a check (0x18b2) that rejects an expired or future timestamp, builds an EIP-712 digest over the caller and the arguments, recovers it with OpenZeppelin 5.x ECDSA.recover (custom errors ECDSAInvalidSignature, ...Length, ...S; UPGRADE_INTERFACE_VERSION 5.0.0), which calls precompile 1 with all gas, and compares the result with storage slot 11; a mismatch reverts 'Invalid signature'. Slot 11 is written only by the initializer (struct field at base slot 1 plus 10, after 'Invalid signer address'); Initializable's version is 1. The pool's upgradeToAndCall is onlyOwner; its owner is the factory proxy 0x91cf6bf1946269ba9023c8e922b5053923e094d5, whose function 0x7d551dac is onlyOwner, looks up a pool by its id (mapping at slot 13, which maps this pool's id to this address) and calls the pool's upgradeToAndCall. The factory's owner is the account 0x19d9ed98093d2e76b911d867bbd203d40e327ef0 with a nonce of 4. The factory's setSignerAddress changes only its own signerAddress, which this pool does not read. release() and close() need only the initiator, no signature, so nothing is locked if the signer migrates; deposits stop. The deposit window (slot 3) ended; changeEndTime, by the initiator while not released, sets slot 3 again. Amended text: depositors need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the implementation has no isValidSignature selector and compares the recovered address directly with slot 11.
- Ruled out: a setter for the signer: of every SSTORE in the implementation, only the initializer's struct write reaches slot 11, and the code reads slot 11 in one place; the factory's setSignerAddress is not read by the pool.
- Ruled out: a closed path: the deposit window ended, but the initiator, an account with a nonce of 355, can extend it while the pool is not released (it is not), so the path is dormant, not closed.
- Ruled out: a signature held and acted on by another party: each approval is checked in the same deposit call that uses it.
- Ruled out: an unused implementation: this address is an initialized proxy (Initializable version 1) and the factory maps its pool id to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
