---
id: fearnft-c3b92420-signed-shortcut-lost
format: 2
title: FearNft signed relay stops for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to real code, and the direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  name: FearNft
  code: verified
  code_url: https://etherscan.io/address/0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea#code
  copies: 2
  family: da40625b70eaa6018585c6d58bf17fb5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that the relayed call stops once their account takes real code; a direct call to the token keeps
  working.
evidence_level: source
checks:
- id: relay-entry
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1234
  - 1241
  has: function executeMetaTransaction( address userAddress, bytes memory functionSignature, bytes32 sigR, bytes32
    sigS, uint8 sigV ) public payable returns (bytes memory) { MetaTransaction memory metaTx = MetaTransaction({
  says: the relay's entry takes any user, function and signature, public and payable
  for:
  - notes
- id: relay-verify
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1247
  - 1250
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
  says: the relayed call reverts unless the signature verifies for the user the call names
  for:
  - evidence-1
  - what
- id: relay-recover
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1297
  - 1305
  has: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: verify recovers the signer with the ecrecover precompile and requires it to equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-exec
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1262
  - 1264
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
    );
  says: the relay runs the named function on the token with the named user appended for its sender context
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1315
  - 1327
  has: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length;
  says: when the token calls itself, the appended address stands in as the sender
  for:
  - notes
- id: roles-init
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 1810
  - 1814
  has: _setupRole(DEFAULT_ADMIN_ROLE, _msgSender()); _setupRole(MINTER_ROLE, _msgSender()); _setupRole(PAUSER_ROLE,
    _msgSender()); _initializeEIP712(uri_);
  says: the constructor gave the deployer the three roles and built the EIP-712 domain from the metadata URI
  for:
  - notes
- id: direct-approve
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 665
  - 667
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 693
  - 695
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a transfer acts for the caller itself or an operator it approved, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-burn
  source: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  file: contracts/FearNft.sol
  lines:
  - 965
  - 968
  has: account == _msgSender() || isApprovedForAll(account, _msgSender())
  says: a burn acts for the caller itself or an approved operator, with no signature
  for:
  - evidence-2
  - what
- id: token-code
  code: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  is: contract
  bytes: 20886
  says: the token's runtime code is deployed as the tool read it, 20,886 bytes
  for:
  - notes
- id: sel-relay
  selector: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed call is in the deployed code
  for:
  - what
- id: sel-transfer
  selector: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  says: the direct transfer is in the deployed code
  for:
  - notes
- id: sel-approve
  selector: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: setApprovalForAll(address,bool)
  says: the direct approval is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: uri
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: uri(uint256)(string)
  args:
  - '1'
  is: https://nft.fearnft.games/json/{id}.json
  says: the token's metadata URI points to nft.fearnft.games, the name its EIP-712 domain is built from
  for:
  - notes
- id: not-paused
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: role-admin-count
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds the admin role
  for:
  - notes
- id: role-admin-member
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x922821666ae5689bb58dcc96f0ffdb666e730045'
  says: the admin role sits on one plain address
  for:
  - what
- id: role-minter-count
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 2
  says: two addresses hold the minter role
  for:
  - notes
- id: role-minter-0
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0x922821666ae5689bb58dcc96f0ffdb666e730045'
  says: one minter seat sits on the same plain address as the admin role
  for:
  - what
- id: role-minter-1
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '1'
  is: '0x2d641867411650cd05db93b59964536b1ed5b1b7'
  says: the second minter seat sits on a contract
  for:
  - notes
- id: role-pauser-count
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  is: 1
  says: one address holds the pauser role
  for:
  - notes
- id: role-pauser-member
  call: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0'
  is: '0x922821666ae5689bb58dcc96f0ffdb666e730045'
  says: the pauser role sits on the same plain address as the admin role
  for:
  - what
- id: admin-plain
  code: '0x922821666ae5689bb58dcc96f0ffdb666e730045'
  is: empty
  says: the role holder is a plain address, with no code, at the block
  for:
  - what
- id: minter-2-code
  code: '0x2d641867411650cd05db93b59964536b1ed5b1b7'
  is: contract
  says: the second minter is a contract at the block
  for:
  - notes
- id: minter-2-matic
  bytecode: '0x2d641867411650cd05db93b59964536b1ed5b1b7'
  has: 6d617469632e6e6574776f726b2e70726f78792e696d706c656d656e746174696f6e
  says: that contract carries the Matic-network proxy storage keys
  for:
  - notes
- id: grant-log
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0000000000000000000000002d641867411650cd05db93b59964536b1ed5b1b7'
  - '0x000000000000000000000000922821666ae5689bb58dcc96f0ffdb666e730045'
  from: 12823756
  to: 12825755
  count: 1
  says: the token logged the minter role granted to the proxy by the plain address in its first 2,000 blocks
  for:
  - notes
- id: mint-none-first
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 12823756
  to: 12825755
  count: 0
  says: no token transfer event in the token's first 2,000 blocks
  for:
  - notes
- id: mint-none-recent
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26436999
  to: 26438999
  count: 0
  says: no token transfer event in the 2,000 blocks before the finding's block
  for:
  - notes
- id: relay-none-first
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 12823756
  to: 12825755
  count: 0
  says: no relayed-call event in the token's first 2,000 blocks
  for:
  - notes
- id: relay-none-recent
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26436999
  to: 26438999
  count: 0
  says: no relayed-call event in the 2,000 blocks before the finding's block
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s spec: recovery returns the address only for empty code or a 7702 delegation indicator'
  for:
  - action
  - justification
  - what
- id: role-grants-deploy
  logs: '0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 12823756
  to: 12824206
  count: 4
  says: the token's deployment window holds exactly the constructor's four RoleGranted logs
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
- who: r-c3b92420, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FearNft (ERC-1155 token, two code copies at the block, holds nothing): a user relays transfer, approve
    and burn through executeMetaTransaction, which recovers the user''s ECDSA signature with the ecrecover precompile
    (verify, line 1300, the code''s only ecrecover) and requires it to match the user the call names; every act
    the relay carries is also a direct call checking msg.sender. Kept as a PQ-19 migration notice, INFORMATIONAL:
    a user whose account takes real code loses only the relayed path, direct calls keep working and an EIP-7702
    delegation still recovers; the token never minted. Fix: tell users the relayed call stops once their account
    takes real code. Corrections: I dropped the author''s second question (which address runs this code besides
    this one) to a copy-hunt lead for the lane task, and closed the first (whether the token ever minted or served
    a relayed call): the study''s log index (XATU canonical_execution_logs, all of mainnet, from the owner) names
    4 logs for the token''s whole history, all RoleGranted in blocks 12,823,756-12,824,206, and none of the mint,
    transfer-batch or relay topics after block 12,824,206; the card now backs dormancy with a role-grants check
    over that deployment window plus the windowed mint and relay none-checks, cites the index as a lead in the reviewer
    notes, and is confirmed. The refuter re-ran 17 checks at the block and agreed.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 33 checks re-ran ok (the eip8151 ref is a written record, skip); the deployment-window check returns exactly the 4 RoleGranted logs, matching the XATU index lead; one ecrecover in verify (line 1300), named-user require (1247-1250), direct calls gate on msg.sender, ERC-1271 selectors absent"
  claims: "02512ab22a1c3802b8d55a9426f468d32425f614d49c8761cbc2660b1f45bc7f"
related: []
---

## What happens

This ERC-1155 token lets a user act by an ECDSA-signed relayed call or by a direct call. A user whose account takes real code loses the relayed call; direct calls and an EIP-7702 delegation still work. The token is unpaused; its admin and pauser roles and a minter seat sit on one plain address.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea#code) requires the signature to recover to the account the call names, then runs the named function for it.
- [Transfers, approvals and burns](https://etherscan.io/address/0xc3b92420b3f762ffcaf3686358d98bdca6bf49ea#code) act on the caller itself or an operator it approved, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1234-1268) hashes the named user's nonce, address and function signature over the EIP-712 domain the constructor builds from the token's metadata URI (line 1814), recovers the signature with the ecrecover precompile (verify, lines 1297-1305) and requires it to equal the user the call names (lines 1247-1250), then calls the token itself with the function signature and the user address appended (lines 1262-1264). ContextMixin.msgSender (lines 1315-1327) reads that appended address when the caller is the token, so the named user stands in as sender for every function the inner call reaches. Under EIP-8151 the precompile returns nothing when the recovered account holds real code, so verify returns false and the require reverts: the relayed path stops for a user whose account takes real code, and a 7702 delegation still recovers. Every act the relay carries is also a direct call: safeTransferFrom acts for the caller or an approved operator (lines 693-695), setApprovalForAll sets the caller's own approval (lines 665-667), burn likewise (lines 965-968), and the role holders' direct calls work the same way (the second minter seat is a Matic-network proxy contract). The verified source has exactly one ecrecover call, in verify.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an account with code: the relay's verify calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all remaining gas; this is not a fixed-gas case.
- Ruled out: a pause or role switch closing the relay: executeMetaTransaction carries no guard beside the signature check, and paused() is false at the block.
- Ruled out: a proxy or upgrade behind the address: the tool's facts read no proxy and not upgradeable; the roles and domain sit in its own storage.
- Ruled out: the address being implementation code that nothing uses: it is a standalone token with its own roles, domain and metadata URI, deployed by the address that still holds its roles.
- Ruled out: a second recovery or signed path: the verified source has exactly one ecrecover call, in verify (line 1300).
- Ruled out: a replay to cite: the dossier's replay record holds no transaction of this token, and the relay's failure needs a user to migrate first.
- Ruled out: the token ever minting or relaying between the checked windows: the study's log index (XATU canonical_execution_logs, all of mainnet) names 4 logs for the token's whole history, all RoleGranted in the deployment window, and none of the mint, transfer-batch or relay topics after block 12,824,206 — an index lead, not re-runnable here

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
