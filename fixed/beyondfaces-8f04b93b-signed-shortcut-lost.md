---
id: beyondfaces-8f04b93b-signed-shortcut-lost
format: 2
title: BeyondFaces meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  name: BeyondFaces
  code: verified
  code_url: https://etherscan.io/address/0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e42898c2828a5b3288d321877202981f144e4ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call the contract directly instead of through the relay before moving the signing account
  to real code.
evidence_level: source
checks:
- id: relay-fn
  selector: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  file: Users/leedium/WebstormProjects/beyondfaces-erc712/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  file: Users/leedium/WebstormProjects/beyondfaces-erc712/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify compares the user with the address the ecrecover precompile returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  file: Users/leedium/WebstormProjects/beyondfaces-erc712/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user appended as its sender
  for:
  - what
- id: direct-approve
  source: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 111
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is open to the holder's own call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0e42898c2828a5b3288d321877202981f144e4ca'
  is: 0x
  says: token 0's holder can approve it by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: foreign-sig
  call: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x0e42898c2828a5b3288d321877202981f144e4ca'
  - 0x
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 27
  reverts_with: Signer and signature do not match
  says: a signature that does not recover to the named user is refused
  for:
  - what
- id: supply
  call: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  fn: totalSupply()(uint256)
  is: 25
  says: 25 tokens exist at the block
  for:
  - what
- id: max
  call: '0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e'
  fn: mintTo(address)
  args:
  - '0x0e42898c2828a5b3288d321877202981f144e4ca'
  from: '0x0e42898c2828a5b3288d321877202981f144e4ca'
  reverts_with: 'ERC721: maximum tokens minted'
  says: 'minting is closed: even the owner cannot mint more'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8f04b93b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BeyondFaces NFT: the meta-transaction relay accepts only ecrecover == user (no ERC-1271, no fixed
    gas); direct approve, transferFrom and setApprovalForAll stay open. 25 of 25 minted. LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "ef57e3fe69566d0efc79baec446bcc24e160cc1b56707d2d9c55ce64eed0856d"
related: []
---

## What happens

BeyondFaces, a fully minted 25-token NFT, runs a call for a holder who signs it; the holder can also call it directly. The relay requires the signature to recover to the user named in the call. A holder whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0x8f04b93bc4902bbbfe4981704d6007c32fc7f86e#code) is open to the token's holder itself, so the same act needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) builds the EIP-712 meta-transaction from the user's nonce and the call data, requires verify(userAddress, ...) (line 47), which requires a non-zero signer and recovers with ecrecover (line 99) and compares it with the user argument, then calls this contract with the user appended (line 61); ContextMixin.msgSender reads that appended address when the caller is the contract itself, and ERC721Tradable._msgSender uses it. No pause, deadline or role check sits on the path; only the nonce. approve, setApprovalForAll and transferFrom (ERC721.sol lines 111, 134, 151) act for the direct caller without a signature. Minting is closed: totalSupply is 25, equal to TOTAL_FACES, and mintTo reverts with 'maximum tokens minted' even for the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: verify compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and checks later: the relay spends the signature in the same call and advances the user's nonce.
- Ruled out: A path closed for good: the relay has no pause or deadline; a wrong signature for token 0's holder reverts with 'Signer and signature do not match', so the check is live at the block.
- Ruled out: Value: the address holds 0 ETH; whose is left empty because nothing held here was measured beyond that.
- Ruled out: The owner's mint through the relay: all 25 tokens are minted, so mintTo reverts for everyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
