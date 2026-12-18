---
id: orbgardrelay-2f895760-7702-own-key-only
format: 2
title: Accounts using OrbgardRelay lose signed batches if they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; keeping the EIP-7702 delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  name: OrbgardRelay
  code: verified
  code_url: https://etherscan.io/address/0x2f895760a5b7709a01f4050e5c43230d774d5229#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking real code.
evidence_level: source
checks:
- id: code
  code: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  is: contract
  bytes: 5351
  says: the address holds 5,351 bytes of contract code, not an EIP-7702 delegation
  for:
  - evidence-3
- id: nonce
  nonce: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  is: 1
  says: the address has nonce 1, as a deployed contract
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  is: '0'
  says: the address holds 0 ETH at the block
  for:
  - evidence-3
- id: intent
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 9
  has: the EIP-7702 delegate of Orbgard Relay
  says: the contract declares itself the EIP-7702 delegate
  for:
  - evidence-3
  - what
- id: notice
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 10
  has: Runs as the user's own account. A batch is valid only if the account's own key signed it
  says: the contract says it runs as the user's own account and accepts only the account's own key's signature
  for:
  - what
- id: execute
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 103
  has: function execute(Batch calldata b, bytes calldata sig) external returns (uint256 paid) {
  says: execute is the entry point that runs a signed batch
  for:
  - evidence-1
  - what
- id: verify
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 171
  has: function _verify(Batch calldata b, bytes calldata sig) private view {
  says: _verify checks the batch signature
  for:
  - what
- id: ecrecover
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 186
  has: address signer = ecrecover(digest, v, r, s);
  says: the batch signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - what
- id: compare
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 187
  has: if (signer == address(0) || signer != address(this)) revert BadSignature();
  says: the recovered signer must equal the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  line: 179
  has: block.chainid, address(this)
  says: the signed digest binds the account the code runs at
  for:
  - notes
- id: layout
  source: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  file: src/OrbgardRelay.sol
  lines:
  - 73
  - 77
  has: mapping(uint256 => bool) used; bool locked;
  says: the only storage is the used-nonce map and a reentrancy lock, no stored key
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  has: 6020604051602081039080840390855afa
  says: the recovery forwards all remaining gas (GAS before STATICCALL), not a fixed amount
  for:
  - notes
- id: selfcmp
  bytecode: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  has: 6001600160a01b0381163014
  says: the runtime code masks the recovered address and compares it with ADDRESS
  for:
  - notes
- id: sel-execute
  selector: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  fn: execute((address,uint256,uint256,address,uint256,uint256,uint256,(address,uint256,bytes)[]),bytes)
  says: the runtime code dispatches execute(Batch,bytes)
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-2
  - what
- id: no1271b
  selector: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature(bytes,bytes)
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x2f895760a5b7709a01f4050e5c43230d774d5229'
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner()
  for:
  - notes
- id: own
  call: '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2'
  data: '0x7cbee2a500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0feb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004146dda44d7219975d3640be69829add292b177afb7241dcb34ada3fb7b78bee5e4bccc4618515a0dbfb0919a4e2690dc1f4fdce700417625ca0fc85a482b3e1b91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2'
  override:
    '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2':
      code: '0xef01002f895760a5b7709a01f4050e5c43230d774d5229'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account given this delegation accepts a batch signed by its own key
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: other
  call: '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2'
  data: '0x7cbee2a500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0feb000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410019285a709e63a46efbd374337f70917456e9beeabc2ab2abd7ff2edd33891643455b8f49e25a4933654fdd9e6cffcbaca45a96877a87c3d11264054157a28c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2'
  override:
    '0xf3f944d749d5ee21708726e4efa5ec3f162b3ff2':
      code: '0xef01002f895760a5b7709a01f4050e5c43230d774d5229'
  reverts_with: '0x5cd5d233'
  says: the same batch signed by another key reverts BadSignature
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account with real code vouch for a signature from its own code
  for:
  - notes
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-2f895760, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OrbgardRelay 0x2f895760 is the verified 5,351-byte EIP-7702 delegate logic contract itself (nonce
    1, 0 ETH, copies 1, run_by_7702 0). Its execute accepts a signature only when ECDSA.recover equals address(this)
    (OrbgardRelay.sol lines 186-187), with no stored key, owner or ERC-1271 selector; an EIP-7702 delegation keeps
    working, and an account taking this logic as real code loses the signed call. Re-rated LOW to INFORMATIONAL
    (PQ-20 migration notice), impact liveness; only 0 ETH was read (unpriced tokens/NFTs not read). Action: keep
    the EIP-7702 delegation or move to account logic with another key before taking real code. Refuter agreed with
    no objections; reader read the sheet, no corrections.'
- who: "reader-166"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks re-run: execute recovers with ecrecover and requires address(this), has no ERC-1271 selector, and own-key vs other-key delegation calls differ at the block."
  claims: "ad9ba864716053baf554f50715053cbd6a8aba3a875258269a77ae867aa21e1d"
related: []
---

## What happens

OrbgardRelay is EIP-7702 delegate logic: its execute runs a batch of calls only when an ECDSA signature recovers to the account running the code. An EIP-7702 delegation keeps working; an account that takes this logic as real code can no longer authorise batches through it.

## Evidence

- [The execute function](https://etherscan.io/address/0x2f895760a5b7709a01f4050e5c43230d774d5229#code) recovers the signature with ECDSA and reverts unless it equals the address the code runs at.
- [The contract](https://etherscan.io/address/0x2f895760a5b7709a01f4050e5c43230d774d5229#code) has no ERC-1271 signature check; on an account given this delegation, its own key's signature is accepted and another key's reverts.
- [The contract](https://etherscan.io/address/0x2f895760a5b7709a01f4050e5c43230d774d5229#code) declares itself an EIP-7702 delegate, holds 5,351 bytes of code and 0 ETH.

## Reviewer notes

### Mechanism

OrbgardRelay (src/OrbgardRelay.sol) is EIP-7702 delegate logic: its header says it runs as the user's own account (lines 9-13). The only function that runs calls is execute(Batch,bytes) (line 103); receive() only accepts ETH (line 100). execute checks the deadline, the used-nonce mapping and the call count, then calls _verify (line 114). _verify (lines 171-188) hashes the batch as EIP-712 with verifyingContract = address(this) (line 179), parses r, s, v, rejects s > HALF_N or v not 27/28 (line 185), recovers with ecrecover(digest, v, r, s) (line 186), and reverts BadSignature unless signer is nonzero and equals address(this) (line 187). No stored key, owner, ERC-1271 path or other entry point exists; the only storage is the ERC-7201 Layout with the used-nonce map and a reentrancy lock (lines 73-80, 105-110, 152). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so an account whose real code is this logic can never recover its own signature to itself; an account holding an EIP-7702 delegation is still recovered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with real code: no isValidSignature selector exists (no1271a, no1271b), and the source defines only execute and private helpers plus receive (lines 100-195).
- Ruled out: a stored key or second signer: _verify compares the recovered address only with address(this) (line 187); the only storage is the used-nonce map and the lock (layout), and owner() reverts (owner).
- Ruled out: a fixed gas amount: the runtime code calls ecrecover with GAS before STATICCALL (ecrecover-gas), not a constant, so nothing fails with nobody migrating.
- Ruled out: a direct path that survives: execute is the only function that calls out (lines 122-141) and it calls _verify first (line 114); receive only accepts ETH (line 100).
- Ruled out: an unused implementation: no proxy, clone, copy or recorded delegating account runs this code at the block (the study's runs table records none); the card is about the delegate logic address itself, whose facts are its own: 5,351 bytes, nonce 1, 0 ETH.
- Ruled out: a break with nobody migrating: the code runs as an EIP-7702 delegation today (own and other calls on a test account with the delegation overridden); EIP-8151 still recovers a delegated account (eip).
- Ruled out: the amended EIP-8151 vouch: an account with real code can vouch for its own signature from its code; this logic writes only the nonce map and lock and never vouches (eip-amended).
- Ruled out: old rating: the old row rated it LOW; a migration notice is INFORMATIONAL.
- Ruled out: value: 0 ETH at the block (eth); unpriced tokens and NFTs were not read, so the card claims no more.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
