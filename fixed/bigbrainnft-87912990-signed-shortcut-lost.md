---
id: bigbrainnft-87912990-signed-shortcut-lost
format: 2
title: BigBrainNFT meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  name: BigBrainNFT
  code: verified
  code_url: https://etherscan.io/address/0x87912990de5dd4f63d92acc138ecb6f2c339e42d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea4a8a284aecacec2f8c377ffc40d75546ba3951'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the contract directly instead of through the relay before moving their signing account
  to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  is: contract
  bytes: 12089
  says: 'the address runs its own code: not a proxy and not a delegation'
  for:
  - notes
- id: relay-fn
  selector: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: no-1271
  selector: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - what
- id: relay-verify
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to verify for the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-match
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: signer ==
  says: verify compares the user with the recovered address
  for:
  - evidence-1
  - what
- id: relay-recover
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then calls this contract with the user appended as its sender
  for:
  - what
- id: sender
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the sender is the appended user only when the contract calls itself, else msg.sender
  for:
  - what
- id: relay-live
  call: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xea4a8a284aecacec2f8c377ffc40d75546ba3951'
  - 0x
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 27
  reverts_with: Signer and signature do not match
  says: at the block the relay is open and a wrong signature fails at the signature check
  for:
  - what
- id: direct-approve
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 111
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is open to the account itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 151
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual override {
  says: transferFrom is open to the owner or an approved account with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale
  call: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  fn: saleIsActive()(bool)
  is: 'true'
  says: the sale is active at the block
  for:
  - notes
- id: presale
  call: '0x87912990de5dd4f63d92acc138ecb6f2c339e42d'
  fn: preSaleIsActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - notes
- id: owner-eoa
  code: '0xea4a8a284aecacec2f8c377ffc40d75546ba3951'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-87912990, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BigBrainNFT: the meta-transaction relay accepts only ecrecover == user (no ERC-1271); direct
    calls stay open; 278 minted, owner live. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "da46dcae7ac749fadfd5270bc52e98fb57af1d6c47920efc4deb7d560ceb8440"
related: []
---

## What happens

BigBrainNFT runs a call for a user who signs it, and the user can also call it directly. The relay recovers the signature with ecrecover and requires the user in the call. A user whose account takes real code loses the relay; direct calls keep working, and an EIP-7702 delegation still signs.

## Evidence

- The [relay](https://etherscan.io/address/0x87912990de5dd4f63d92acc138ecb6f2c339e42d#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve and transferFrom](https://etherscan.io/address/0x87912990de5dd4f63d92acc138ecb6f2c339e42d#code) are open to the account itself, so the same acts need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the EIP-712 meta-transaction from the user's nonce and call data, requires verify(userAddress, ...) (line 47), which recovers the signer with ecrecover (line 99) and requires it to equal the user (line 98), then calls this contract with the user appended (line 61). _msgSender (ERC721Tradable.sol line 99) reads that appended address when the caller is the contract itself, so approve, setApprovalForAll and transferFrom (ERC721.sol lines 111, 134, 151) act for the signer; called directly they act for msg.sender with no signature. Guards on the signed path: none besides the signature and the nonce; a call with a wrong signature reverts with 'Signer and signature do not match' at the block, so no pause stands before it. State at the block: saleIsActive true, preSaleIsActive false; the public mint needs no signature and is open to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity (line 99), which forwards all gas.
- Ruled out: An ERC-1271 path: the code has no isValidSignature(bytes32,bytes) selector, and the relay compares the recovered address with the user argument.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call and advances the user nonce (line 52).
- Ruled out: A closed path: the relay has no pause or role check; a call with a wrong signature reaches the signature check and reverts there at the block.
- Ruled out: A proxy or another implementation: the address runs its own 12,089 bytes of code, not a delegation.
- Ruled out: The owner's functions through the relay: onlyOwner reads _msgSender, so the owner could also relay them, and the owner (an account with no code at the block) can call them directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
