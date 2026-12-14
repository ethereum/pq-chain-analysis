---
id: loottoken-904644fd-signed-shortcut-lost
format: 2
title: LOOTToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  name: LOOTToken
  code: verified
  code_url: https://etherscan.io/address/0x904644fd066c3a1fda5df33efa19293023e9465e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc3b58b4056bc9bb590d6751308cd48365c4c4ea'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, since their permit signatures stop
  working.
evidence_level: source
checks:
- id: code
  code: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  is: contract
  bytes: 11961
  says: the address holds 11,961 bytes of its own runtime code
  for:
  - notes
- id: impl-slot
  storage: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: name
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: name()(string)
  is: LOOT
  says: the token answers name() as LOOT
  for:
  - what
- id: symbol
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: symbol()(string)
  is: LOOT
  says: the token's ticker is LOOT
  for:
  - evidence-3
  - what
- id: supply
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 100 billion LOOT tokens exist at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdC3b58b4056bC9Bb590d6751308CD48365C4C4EA'
  is: '67331731000000000000000000000'
  says: the owner holds 67,331,731,000 LOOT at the block
  for:
  - evidence-3
- id: transfer-ok
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xdC3b58b4056bC9Bb590d6751308CD48365C4C4EA'
  is: true
  says: a transfer from the owner succeeds at the block
  for:
  - notes
- id: permit-sel
  selector: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: approve(address,uint256)
  says: the code has a direct approve entry
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - what
- id: zero-check
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error, not a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: throws
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: that error reverts the call that used the signature
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-body
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: LOOT v5.sol
  line: 24
  has: contract LOOTToken is ERC20, ERC20Burnable, ERC20Permit, Ownable2Step, Pausable {
  says: the token is an ERC-20 with the permit extension, pausable and owned
  for:
  - notes
- id: pause-fn
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: LOOT v5.sol
  line: 47
  has: function pause() external onlyOwner {
  says: the owner can pause transfers
  for:
  - notes
- id: blacklist-fn
  source: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  file: LOOT v5.sol
  line: 58
  has: function setBlacklisted(address account, bool value) external onlyOwner {
  says: the owner can blacklist accounts from sending or receiving
  for:
  - notes
- id: no-1271
  selector: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry
  for:
  - what
- id: no-1271-legacy
  selector: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature entry
  for:
  - what
- id: permit-ok
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x72d4E370306cBb209242b915a6c6B984f36153D0'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0x23d9c80a2fc43536a87e78a30e1befb2bef690323399840b20fb80acae3a3839'
  - '0x66baa1ebeda2673b007d42820d7e30ea17bed92e935aa73e848f1e52e025c7b6'
  from: '0x72d4E370306cBb209242b915a6c6B984f36153D0'
  is: 0x
  says: a permit signed by an account with no code is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x904644fd066c3a1fda5df33efa19293023e9465e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0x23d9c80a2fc43536a87e78a30e1befb2bef690323399840b20fb80acae3a3839'
  - '0x66baa1ebeda2673b007d42820d7e30ea17bed92e935aa73e848f1e52e025c7b6'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner is refused as a mismatched signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LOOTToken is an OpenZeppelin ERC20Permit token whose permit recovers the signer with ECDSA and requires
    it to equal the owner, with neither ERC-1271 selector in the code, while approve sets the caller''s allowance
    directly. A holder whose account takes real code loses the signed approval and an EIP-7702 delegation keeps
    it: a migration notice, INFORMATIONAL under PQ-19. The owner can pause transfers and blacklist accounts, but
    neither check closes permit or approve, and the card says so. Its verified source is keyed by CDN paths, so
    the card cites the files by basename. The refuter agreed on every part and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit is ECDSA-only (no ERC-1271 selector in the code), a valid EOA permit is accepted at the block, approve sets the allowance directly, and the supply and owner balance read as stated."
  claims: "a999c299a1f3d40019f71adc4bfb522b0acec51b8d09cd91f89057a7b52a5134"
related: []
---

## What happens

100 billion LOOT tokens exist at the block and transfers are not paused. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x904644fd066c3a1fda5df33efa19293023e9465e#code) recovers the signer with ECDSA, treats a recovery that returns no address as an error, and requires the recovered address to be the holder named in the call.
- [approve](https://etherscan.io/address/0x904644fd066c3a1fda5df33efa19293023e9465e#code) sets the caller's own allowance with no signature, and a permit signed by an account with no code is accepted at the block.
- [The token](https://etherscan.io/address/0x904644fd066c3a1fda5df33efa19293023e9465e#code) reports 100 billion LOOT in supply and is not paused at the block; its owner holds most of the supply.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 42-65) builds the EIP-2612 digest from the owner, spender, value, the owner's nonce and the deadline, recovers the signer with ECDSA.recover (line 59) and reverts ERC2612InvalidSigner unless the recovered address equals the owner argument (line 60), then sets the allowance (line 64). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 148) and returns InvalidSignature when the result is the zero address (lines 149-150), which _throwError turns into a revert (line 173): a recovery that returns nothing fails the permit instead of matching anyone. The permit path never asks the holder's account: neither isValidSignature selector is in the runtime code. approve (ERC20.sol line 120) sets the caller's own allowance. LOOTToken is ERC20Permit with Pausable, Ownable2Step and a blacklist (LOOT v5.sol line 24): the owner can pause transfers (line 47) and blacklist accounts (line 58), and neither touches permit, which writes the allowance and the owner's nonce. Transfers are not paused at the block and a transfer from the owner succeeds; the owner holds 67,331,731,000 LOOT. No other function of the contract recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code, so a holder whose account takes real code is never asked another way.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that uses it, so this is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a permit signed by an account with no code is accepted at the block, permit reads no pause flag, and the token is not paused at the block.
- Ruled out: A fixed gas amount: the recovery is the ECDSA library's own ecrecover builtin, not a low-level call given a constant amount of gas, and the study's replay record holds no run of this address.
- Ruled out: A proxy or an unused implementation: the address holds 11,961 bytes of its own code, the EIP-1967 implementation slot is empty, and the owner holds 67,331,731,000 LOOT at the block.
- Ruled out: Another signed function: the contract's own functions are pause, blacklist and rescue; the inherited ones are ERC-20 transfers, burn, ownership and permit, and permit is the one that recovers a signature.
- Ruled out: A name that is not the token's: the verified source names the contract LOOTToken and the token answers name() and symbol() as LOOT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
