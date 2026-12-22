---
id: contract-a843914a-rotate-signer-before-migrating
format: 2
title: NFT staking deposits stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  code: bytecode
  code_url: https://etherscan.io/address/0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfa08e703dacac2d6a2fd5acc78128d5bd27a799'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignAddress before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  has: 600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610ab58284612552565b73ffffffffffffffffffffffffffffffffffffffff1614610b0b57
  says: deposit loads the stored signer from slot 11, recovers the signer of the signature and continues only if
    the two are equal
  for:
  - evidence-1
  - justification
  - what
- id: set
  bytecode: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  has: 5b80600b60006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSignAddress writes the new signer address into slot 11
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsel
  selector: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: setSignAddress(address)
  says: the code has the setSignAddress function
  for:
  - action
  - evidence-1
- id: onlyowner
  bytecode: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  has: 5b61238d612989565b73ffffffffffffffffffffffffffffffffffffffff166123ab61195d565b73ffffffffffffffffffffffffffffffffffffffff161461240157
  says: the modifier setSignAddress runs first requires the caller to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: owner()(address)
  is: '0xdfa08e703dacac2d6a2fd5acc78128d5bd27a799'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xdfa08e703dacac2d6a2fd5acc78128d5bd27a799'
  min: 101
  says: the owner account has sent transactions, so it is a live key
  for:
  - notes
- id: signer
  call: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: signAddress()(address)
  is: '0x0c665a549c2484fa922b603311513a3572b382b0'
  says: the stored signer key at the block
  for:
  - notes
- id: signer-code
  code: '0x0c665a549c2484fa922b603311513a3572b382b0'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: nft
  call: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: nft()(address)
  is: '0x66d3993147df09d070cb35758892aeba53a11eb6'
  says: the NFT collection the contract stakes
  for:
  - what
- id: deposit-ok
  tx: '0x60407ec5260c8f1f9f91035e817f289b4c1a319668b7fe2b62ec6ca2deb5fb02'
  to: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  ok: true
  says: a signed deposit to this contract succeeded
  for:
  - evidence-2
  - what
- id: endblock
  call: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: endBlock()(uint256)
  is: '16154465'
  says: the reward period ends at block 16,154,465
  for:
  - what
- id: paused
  call: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: no1271
  bytecode: '0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a843914a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT staking: deposit needs an ECDSA signature from the key in slot 11; the live owner
    replaces it with setSignAddress; withdrawals need none. Deposits still open after the reward period. PQ-17,
    INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agrees; evidence-2 reworded after the card
    check (no claim about which key signed the 2022 deposit).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with slot 11, which setSignAddress (onlyOwner, live EOA owner) rewrites; the cited tx calls deposit 0x2bf25630 and succeeded; no ERC-1271."
  claims: "0470ed0a31457c383034d08e1f392fa9c26bdfd5195312276b2988141f404813"
related: []
---

## What happens

This contract stakes NFTs, and each deposit needs an ECDSA signature from one stored signer key. If that key's account takes real code, deposits fail; an EIP-7702 delegation keeps working. The owner can replace the key. Its reward period ended at block 16,154,465, but deposits are not paused.

## Evidence

- The [contract code](https://etherscan.io/address/0xa843914a5e0fc97e4956ffb0d5343b4bdfa23439#code) compares the recovered signer with the stored key; only the owner can change it with setSignAddress.
- A [deposit](https://etherscan.io/tx/0x60407ec5260c8f1f9f91035e817f289b4c1a319668b7fe2b62ec6ca2deb5fb02) that carried a signature succeeded.

## Reviewer notes

### Mechanism

Code is unverified; read from bytecode. deposit(uint256[],uint256[],uint256,bytes) (selector 0x2bf25630, body at 0x0952) checks the deadline against block.timestamp and the array lengths, hashes the caller, token ids, levels, the caller's nonce, the deadline and the contract address, applies the eth-signed-message prefix, recovers the signer (0x2552, which reaches the only precompile STATICCALL at 0x2ce1 with all gas) and requires it to equal storage slot 11 (signAddress()) at 0x0a73-0x0ad0, then increments the nonce, updates the pool and pulls the NFTs with safeTransferFrom. updatePool (0x1616) caps the reward block at endBlock and does not revert after it. setSignAddress(address) (0x075f) runs the onlyOwner modifier (0x2385: msg.sender == owner()), rejects the zero address and writes slot 11. owner() is slot 0, an EOA with nonce 101 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e does not appear in the code.
- Ruled out: a key that is unset or already a contract: signAddress() returns 0x0c665a549c2484fa922b603311513a3572b382b0, which has no code at the block.
- Ruled out: a path closed for good: paused() is false and updatePool does not revert after endBlock, so deposits are still accepted; the owner is a live EOA.
- Ruled out: a rated issue under EIP-8151 alone: the recovery forwards all gas (GAS STATICCALL), and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
