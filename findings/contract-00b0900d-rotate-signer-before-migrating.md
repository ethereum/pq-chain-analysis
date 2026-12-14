---
id: contract-00b0900d-rotate-signer-before-migrating
format: 2
title: Rotate the signer key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed path stops once the signer's account takes real code; the owner can install another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  code: bytecode
  code_url: https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0bd668f035fc723e506882fd177d19c02744a808'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Call setSigner with a new key before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: signer()(address)
  is: '0xA10e561A9679ecf68CEf0260a8F95A6117876F1d'
  says: the key signer() returns at the block
  for:
  - evidence-1
  - what
- id: slot2
  storage: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  slot: 2
  is: '0x000000000000000000000000a10e561a9679ecf68cef0260a8f95a6117876f1d'
  says: the key signer() returns sits in storage slot 2, where a setter can replace it
  for:
  - evidence-1
  - what
- id: owner
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: owner()(address)
  is: '0x0bd668F035Fc723e506882FD177D19C02744a808'
  says: the owner at the block
  for:
  - what
- id: slot0
  storage: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  slot: 0
  is: '0x0000000000000000000000000bd668f035fc723e506882fd177d19c02744a808'
  says: the owner is the address in storage slot 0
  for:
  - what
- id: ownercode
  code: '0x0bd668f035fc723e506882fd177d19c02744a808'
  is: empty
  says: the owner is an account with no code, so a key
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x0bd668f035fc723e506882fd177d19c02744a808'
  min: 1
  says: the owner key has sent transactions, so it is in use
  for:
  - evidence-3
- id: signercode
  code: '0xa10e561a9679ecf68cef0260a8f95a6117876f1d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signernonce
  nonce: '0xa10e561a9679ecf68cef0260a8f95a6117876f1d'
  is: 0
  says: the signer key has never sent a transaction; such a key is presumed live
  for:
  - what
- id: setsel
  selector: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: setSigner(address)
  says: the code has a setSigner(address) entry point
  for:
  - action
  - what
- id: no1271a
  selector: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 entry point, so a signer with code is never asked
  for:
  - notes
- id: no1271b
  selector: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 entry point either
  for:
  - notes
- id: setowner
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0bd668F035Fc723e506882FD177D19C02744a808'
  is: []
  says: the owner can install another key with setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setstranger
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x30cd7471'
  says: 'another account cannot: setSigner reverts NotOwner'
  for:
  - action
  - evidence-3
  - what
- id: sigrevert
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  data: '0x9e84d86b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  says: a call whose recovered address is not the stored key reverts with the code's own error
  for:
  - evidence-2
  - justification
  - what
- id: sigpass
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  data: '0x9e84d86b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00b0900d54febc26ed7ebda99096b5fe03590afb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with slot 2 set to the address that signature recovers, the same call passes
  for:
  - what
- id: ecgas
  bytecode: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  has: 5f808052909160809060015afa
  says: the recovery is a staticcall to the ecrecover precompile that forwards all gas
  for:
  - evidence-2
  - justification
  - what
- id: cmp
  bytecode: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  has: 5b6145f46145ef60025461044f565b61044f565b6001600160a01b03909116036146e257
  says: the recovered address is compared with the address in slot 2, and a mismatch jumps to a revert
  for:
  - evidence-2
  - justification
  - what
- id: setstore
  bytecode: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  has: 600280546001600160a01b0319166001600160a01b039092169182179055
  says: setSigner overwrites the address in slot 2 with the new key
  for:
  - what
- id: queued
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: queueLen()(uint256)
  is: 0
  says: no deposits are queued at the block
  for:
  - what
- id: trades
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: trades()(uint256)
  is: 0
  says: the trade counter reads zero at the block
  for:
  - what
- id: volume
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: volume()(uint256)
  is: 0
  says: the volume counter reads zero at the block
  for:
  - what
- id: paused
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so its owner can use it
  for:
  - notes
- id: ownertx
  tx: '0xbbe0123749d198c1c243045956509d7effb96e344dedaa77cfceb739a77dec78'
  to: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  ok: true
  says: the owner's last call to the contract succeeded
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  is: 0
  says: the address holds no USDC at the block
  for:
  - notes
- id: wethbal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  is: 0
  says: the address holds no WETH at the block
  for:
  - notes
- id: real-sig
  call: '0x00b0900d54febc26ed7ebda99096b5fe03590afb'
  data: '0x9e84d86b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a0b37f8fba683cc68f6574cd43b39f0343a50008bf6ccea9d13231d9e7e2e1e411edc8d307254296264aebfc3dc76cd8b668373a072fd64665b50000e9fcce521c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00b0900d54febc26ed7ebda99096b5fe03590afb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  says: a well-formed signature that recovers another address is refused with BadSig while slot 2 holds zero
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00b0900d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the call it cites carries an all-zero (empty) signature that recovers no address,
    so ''a call whose signature recovers another address'' is not what was run and ''slot 2 holds the recovered
    address'' is slot 2 set to zero; the bullet should say that a well-formed signature that does recover another
    address still reverts 0x05312688 with slot 2 zeroed, or that a zero signature recovers nothing and matches only
    a zero slot. (the card was edited after this answer)'
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a 24,365-byte unverified contract. Its runtime code recovers an ECDSA signer and accepts
    it only when it equals the key in storage slot 2 (signer() returns 0xA10e561A..., an account with no code and
    nonce 0); setSigner, owner-only (owner 0x0bd668F0..., no code, nonce 5), replaces it. INFORMATIONAL, PQ-17:
    nothing fails unless that signer''s account takes real code, and the owner can replace it first. The queue,
    trades and volume read zero at the block, so the contract is dormant. Candidate: the code is unverified everywhere
    and the card rests on runtime code and calls. Reader correction after the refuter disagreed: the second evidence
    bullet cited a call with an all-zero signature as one that recovers another address; it now cites the refuter''s
    well-formed signature that recovers another address and is refused with BadSig, and the zero-signature call
    stands as the no-valid-signature case. The rest of the refuter''s reading held.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the runtime code recovers an ECDSA signer and requires it to equal the key in storage slot 2 (0xA10e561A..., no code), setSigner is owner-only (owner 0x0bd668F0..., no code, nonce 5) and writes that slot, no ERC-1271 selector exists, and the queue, trades and volume read zero. PQ-17 fits a stored key a function replaces; INFORMATIONAL fits a notice that breaks only if the signer moves its own account to real code."
  claims: "c50e07ce84c6ca095d93aaf9d7aed8c1b2e2c85e9f59395a580e1e60b683f7d9"
related: []
---

## What happens

A signed call passes only when the recovered address equals the key in storage that signer() returns. The owner replaces it with setSigner; queue, trades and volume read zero. Once the signer's account takes real code, recovery returns nothing and signed calls revert until a new key is set.

## Evidence

- [signer()](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) returns 0xA10e561A9679ecf68CEf0260a8F95A6117876F1d, the address in storage slot 2; that account has no code.
- [The code](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) compares the recovered address with slot 2 and reverts 0x05312688 when they differ: a call with no valid signature is refused, and so is a well-formed signature that recovers another address.
- [The owner](https://etherscan.io/address/0x0bd668F035Fc723e506882FD177D19C02744a808) is a key with no code that has sent 5 transactions; setSigner from it does not revert, from another account it reverts NotOwner.

## Reviewer notes

### Mechanism

The runtime code has one recovery: a STATICCALL to precompile 0x01 that forwards all gas (bytes 0x5b5f-0x5b6b), inside an ECDSA helper that also enforces the low-s bound (0x5b1a-0x5b40) and rebuilds an eth-signed digest over abi.encode(address(this), chainid, ...) (0x4571-0x45dd). It then loads storage slot 2, masks it to an address and subtracts the recovered address; a nonzero result jumps to a revert at 0x46e2 carrying error 0x05312688 (bytes 0x45e1-0x4604, no branch before the comparison). Seven external functions jump into that helper (call sites 0x12c7, 0x1a34, 0x1d57, 0x209c, 0x21d6, 0x273c, 0x278f). signer() masks slot 2 (0x0f94-0x0fbb). setSigner (0x1989-0x19fe) requires caller == address(slot 0), rewrites the low 160 bits of slot 2 and emits SignerSet. Slot 2's other fields are the paused byte at bits 160-167 (setPaused) and a uint64 at bits 176-239 that processQueue adds to; no other SSTORE writes bits 0-159. No ERC-1271 entry point exists. Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison fails and the signed entry points revert until setSigner installs another key; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed or capped gas amount on the way to ecrecover: the call forwards all gas (ecgas), so the higher price per recovery does not fail it.
- Ruled out: an ERC-1271 path for a signer whose account has code: neither isValidSignature selector is in the code (no1271a, no1271b).
- Ruled out: the key being unset or dead: signer() is a non-zero account with no code and no transactions, and a key that has never sent one is presumed live (signer, signercode, signernonce).
- Ruled out: the path being closed: the contract is not paused, and the signed entry point I called runs to the comparison and reverts there (paused, sigrevert); the owner still calls the contract (ownertx).
- Ruled out: the signature being re-checked after another party relied on it: the signature is supplied in the same call that uses it, so this is not that shape.
- Ruled out: a real transaction or replay of a signed path: none exists; the calls traced in the 90 days before the block are the owner's (ownertx), and the queue, trades and volume read zero (queued, trades, volume).
- Ruled out: the address holding value: it holds no ETH, USDC or WETH at the block (ethbal, usdcbal, wethbal), and the card claims nothing about other tokens.
- Ruled out: the signer's holder fixing it alone: only the owner can call setSigner (setstranger), so the action is addressed to the owner.

### Questions

- What the seven signed entry points do for users, and who holds the signer key, is not established from the unverified code; the card reads only the recovery, the comparison with slot 2 and the setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
