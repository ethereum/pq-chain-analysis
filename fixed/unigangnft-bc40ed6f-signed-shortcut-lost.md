---
id: unigangnft-bc40ed6f-signed-shortcut-lost
format: 2
title: UniGang NFT relay rejects a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  name: UniGangNFT
  code: verified
  code_url: https://etherscan.io/address/0xbc40ed6fedb9cf97ee8b071c19c69469070cd144#code
  copies: 1
  upgradeable: 'no'
  admin: '0x255eb083b54f672dccea55c674682e73760f82ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call this contract directly if your account takes real code; the relay alone stops.
evidence_level: source
checks:
- id: relay-verify
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 2190
  - 2193
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay requires the signature to match the user the call names
  for:
  - what
- id: relay-ecrecover
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 2240
  - 2248
  has: signer == ecrecover(
  says: 'that check is a plain ecrecover against the named user: an account with real code recovers nothing and
    fails it'
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 2204
  - 2208
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the relay calls this contract with the signed function and the user's address appended
  for:
  - what
- id: sender-parse
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 1832
  - 1844
  has: if (msg.sender == address(this))
  says: under the relay functions read the appended address as the sender; on a direct call they read the caller
  for:
  - action
  - justification
  - what
- id: owner-gate
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 1721
  - 1723
  has: owner() == _msgSender()
  says: the owner-only functions compare that sender with the stored owner
  for:
  - action
  - what
- id: mint-gate
  source: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  file: UniGangNFT.sol
  lines:
  - 2302
  - 2312
  has: require(tx.origin == msg.sender
  says: mint is gated by a caller check requiring the caller to be the transaction's own origin, which the relay's
    inner call can never satisfy
  for:
  - what
- id: owner-is
  call: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  fn: owner()(address)
  is: '0x255eb083b54f672dccea55c674682e73760f82ab'
  says: the stored owner at the block, the key the relay serves
  for:
  - evidence-2
- id: owner-code
  code: '0x255eb083b54f672dccea55c674682e73760f82ab'
  is: empty
  says: the owner account holds no code today
  for:
  - evidence-2
- id: relay-unused
  call: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  fn: getNonce(address)(uint256)
  args:
  - '0x255eb083b54f672dccea55c674682e73760f82ab'
  is: 0
  says: 'the owner''s relay nonce is 0: it has never sent a relayed call'
  for:
  - evidence-2
- id: mint-open
  call: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  fn: mintActive()(bool)
  is: true
  says: the public mint is open at the block
  for:
  - evidence-2
- id: supply
  call: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  fn: totalSupply()(uint256)
  is: 286
  says: 286 tokens of the collection exist, so the address is in use
  for:
  - evidence-2
- id: erc1271-absent
  bytecode: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 signature-check selector appears nowhere in the runtime code
  for:
  - evidence-1
- id: all-gas
  bytecode: '0xbc40ed6fedb9cf97ee8b071c19c69469070cd144'
  has: '0x5afa'
  says: 'the code''s static calls take GAS (all remaining gas): the recovery has no fixed gas amount'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc40ed6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UniGangNFT relay (executeMetaTransaction) verifies each relayed call with plain ecrecover and no
    ERC-1271 path, so a signer whose account takes real code loses the relay while every direct call keeps working.
    INFORMATIONAL PQ-19 migration notice (nothing breaks unless a signer migrates; fix: call directly or keep an
    EIP-7702 delegation). The relay only serves the owner''s functions and relayed minting never worked (mint requires
    tx.origin == msg.sender, which the inner call cannot satisfy); the owner is an EOA whose relay nonce is 0 and
    the public mint is open with 286 tokens. No project or label names who holds the owner key, so the action addresses
    the key holder generically. No corrections: the refuter read the source, re-read owner, nonce, mintActive, supply
    and the EIP-712 domain at the block, and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the relay verifies each signature with plain ecrecover (no ERC-1271 path), the owner is an EOA whose relay nonce is 0, mint is gated by tx.origin == msg.sender so relayed minting never worked, both static-call sites forward all gas, and the direct path stays open. INFORMATIONAL is the category rule's rating for a notice that breaks only when a signer migrates its own account to code."
  claims: "6423f783f9c5323e3b4edff8374b00e80a03922f46ec0971dd8f4fd08cf5798f"
related: []
---

## What happens

A relayer can run signed calls here: the contract checks the signer's ECDSA signature, then runs it as that signer. Its mint entry refuses relayed calls, so the signed acts it can carry are the owner's functions. A signer whose account takes real code fails that check; direct calls still work.

## Evidence

- The [verified source](https://etherscan.io/address/0xbc40ed6fedb9cf97ee8b071c19c69469070cd144#code) checks each relayed signature with plain ecrecover; an EIP-7702 delegation still recovers.
- The [owner](https://etherscan.io/address/0x255eb083b54f672dccea55c674682e73760f82ab) is an EOA whose relay nonce is 0; the public mint is open and 286 tokens exist.

## Reviewer notes

### Mechanism

executeMetaTransaction takes a user address, a function and an ECDSA signature (v, r, s), hashes a MetaTransaction struct (nonce, user, function) under the contract's EIP-712 domain and requires the signature to recover, by plain ecrecover, to that user. It then calls the contract itself with the signed calldata plus 20 bytes of the user's address, and ContextMixin reads those bytes as _msgSender for the inner call. So the owner-only functions (mint settings, gift, withdraw) accept the owner's relayed call while its account can sign, and accept the owner's direct call whatever its account holds (the direct branch returns msg.sender). The mint function is gated by callerIsUser (tx.origin == msg.sender), which the relay's inner call never satisfies, so a relayed mint always reverts; the ERC-721 functions see the contract itself as the sender under the relay. Under EIP-8151, ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so the relay rejects that signer's signatures while every direct call keeps working. State at block 26,438,999: owner 0x255Eb083b54F672DccEa55C674682E73760f82AB is an EOA whose relay nonce is 0 (it has never used the relay), mintActive is true, 286 tokens exist, and the contract is not a proxy. I disassembled the runtime code: both STATICCALL sites take GAS as their gas operand, so the recovery has no fixed gas amount and nothing fails for an unmigrated signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the only signature check is the raw ecrecover in verify, and the ERC-1271 selector appears nowhere in the runtime code.
- Ruled out: A fixed-gas recovery call (a failure for everyone under the change): both STATICCALL sites in the runtime code take GAS as their gas operand, so nothing fails for an unmigrated signer.
- Ruled out: A signature another party holds and the contract checks later: the relay verifies and consumes the signature in the same call, so nobody holds it beforehand.
- Ruled out: Unused or dead code: the address is not a proxy or an implementation, the public mint is open and 286 tokens exist, so it is in use.
- Ruled out: A rotation need: the owner functions accept the owner's direct call whatever code its account holds, so no key rotation is needed to keep control of the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
