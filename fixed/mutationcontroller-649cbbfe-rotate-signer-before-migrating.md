---
id: mutationcontroller-649cbbfe-rotate-signer-before-migrating
format: 2
title: Mutation sale controller refuses buyers if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the key first. Sales here now
  revert.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  name: MutationController
  code: verified
  code_url: https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9011eb570d1be09ea4d10f38c119dcdf29725c41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAuthorizedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: buy-verify
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: contracts/MutationController.sol
  line: 196
  has: verifySignature(_mutantName, _mutation, _signature);
  says: buy checks the signature before minting
  for:
  - what
- id: holder-verify
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: contracts/MutationController.sol
  line: 231
  has: verifySignature(_mutantName, _mutation, _signature);
  says: buyAsHolder checks the signature before minting
  for:
  - what
- id: recover
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: contracts/MutationController.sol
  line: 263
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: contracts/MutationController.sol
  lines:
  - 264
  - 267
  has: recoveredSigner == authorizedSigner
  says: the recovered address must equal the stored authorizedSigner, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: openzeppelin-solidity/contracts/cryptography/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  file: contracts/MutationController.sol
  lines:
  - 104
  - 106
  has: function updateAuthorizedSigner(address _authorizedSigner) public onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  fn: owner()(address)
  is: '0x9011eb570d1be09ea4d10f38c119dcdf29725c41'
  says: the owner is set
  for:
  - action
  - evidence-1
  - justification
- id: owner-eoa
  nonce: '0x9011eb570d1be09ea4d10f38c119dcdf29725c41'
  min: 1626
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  fn: authorizedSigner()(address)
  is: '0x023c51db075f4703ee306ddb65852904ba9568c1'
  says: the stored signer key at the block
  for:
  - what
- id: signer-eoa
  code: '0x023c51db075f4703ee306ddb65852904ba9568c1'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: token-controller
  call: '0x77661cf15fbc9635a12bd038ecec705274eae2f9'
  fn: controller()(address)
  is: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  says: the token's controller is another address
  for:
  - evidence-2
  - what
- id: mint-refused
  call: '0x77661cf15fbc9635a12bd038ecec705274eae2f9'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999999999
  from: '0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  reverts_with: 'MutationToken: You are not an admin or controller'
  says: the token refuses a mint sent by this controller
  for:
  - evidence-2
  - justification
  - what
- id: reopen
  call: '0x77661cf15fbc9635a12bd038ecec705274eae2f9'
  data: '0x06cb5b66000000000000000000000000649cbbfe821fd765dd62a2e6ede10bfc37c57a16'
  from: '0x71e2fb3f1636c8d1996004febedc85e878b1dc44'
  is: 0x
  says: the token's admin can set this address back as controller
  for:
  - what
- id: token-admin-live
  nonce: '0x71e2fb3f1636c8d1996004febedc85e878b1dc44'
  min: 87
  says: the token's admin is a key that has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-649cbbfe, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author and refuter agree: INFORMATIONAL PQ-17'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both sale paths require the recovered signer to equal authorizedSigner; the owner replaces it; the token refuses mints from here today, as the card says."
  claims: "71b6c3b1afab53928a36915e8491313e22f057c66882dc580abade420f491525"
related: []
---

## What happens

Buyers mint a Mutation here only with a signature from one stored signer key, recovered with ECDSA. The token now takes mints from another controller, so sales here revert unless its admin points back here. A signer moved to real code is refused; an EIP-7702 delegation still works.

## Evidence

- [verifySignature](https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code) requires the recovered address to equal authorizedSigner, which the owner replaces with updateAuthorizedSigner.
- The [Mutation token](https://etherscan.io/address/0x77661cf15fbc9635a12bd038ecec705274eae2f9#readContract) names another address as its controller and refuses mints from this one.

## Reviewer notes

### Mechanism

buy (lines 175-213) and buyAsHolder (lines 215-240) call verifySignature (lines 246-268), which hashes the caller and the mutation data, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 67) and requires it to equal the stored authorizedSigner. Then mint stores the mutation in the metadata contract and calls the token's mint. updateAuthorizedSigner (lines 104-106, onlyOwner) replaces the key; the owner is an account without code that has sent 1,626 transactions. At the block the contract is not paused, but the token's controller is another address, 0xe1cefd316b6a297f15324427ab647bb309c25767, and the token refuses mint from this controller, so every purchase here reverts. The token's admin, 0x71e2fb3f1636c8d1996004febedc85e878b1dc44 (no code, 87 transactions), can set the controller back to this address with updateController, which reopens sales.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (lines 246-268).
- Ruled out: a closed path: the token admin can point the token back to this controller (a simulated updateController from it succeeds at the block), so the signed path can reopen.
- Ruled out: a direct path for buyers: adminMint (lines 154-160) mints without a signature but only for the admin, 0x9011eb570d1be09ea4d10f38c119dcdf29725c41.
- Ruled out: the token's current controller 0xe1cefd316b6a297f15324427ab647bb309c25767 runs other code (43,638 bytes) and trusts the same signer 0x023c51db075f4703ee306ddb65852904ba9568c1; it is a separate contract and needs its own row.
- Ruled out: funds held: the contract forwards each payment to the admin and the holder's payout wallet in the same call (lines 203-209, 236), and the tool read no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
