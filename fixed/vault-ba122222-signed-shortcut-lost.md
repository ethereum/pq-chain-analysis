---
id: vault-ba122222-signed-shortcut-lost
format: 2
title: Balancer Vault's signed relayer calls stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves its account to real code loses the signed form; its own setRelayerApproval
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  name: Vault
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0xba12222222228d8ba445958a75a0704d566bf2c8#code
  copies: 2
  family: 48bbdc1ef0b0b62784ead6a9af2120dd
  upgradeable: 'no'
value:
  usd: 5822636
  whose: users
  basis: held
activity:
  txs_90d: 340285
impact: liveness
action: Tell users whose accounts take real code to call setRelayerApproval themselves; signed relayer calls stop,
  a 7702 delegation keeps them.
evidence_level: source
checks:
- id: selfcall
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/VaultAuthorization.sol
  line: 117
  has: if (msg.sender != user) {
  says: a call from the user itself needs neither relayer permission nor a signature
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: relayer-auth
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/VaultAuthorization.sol
  line: 119
  has: _authenticateCaller();
  says: a caller acting for another user must be allowed by the Authorizer for that function
  for:
  - evidence-1
  - what
- id: stored-or-sig
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/VaultAuthorization.sol
  lines:
  - 123
  - 124
  has: _validateSignature(user, Errors.USER_DOESNT_ALLOW_RELAYER);
  says: without the user's stored relayer approval, the user's appended signature is required
  for:
  - evidence-1
  - evidence-2
  - what
- id: typehash
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/VaultAuthorization.sol
  lines:
  - 141
  - 173
  has: hash := _SET_RELAYER_TYPE_HASH
  says: only join, exit, swap, batchSwap and setRelayerApproval have a type hash; other selectors accept no signature
  for:
  - what
- id: direct
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/VaultAuthorization.sol
  lines:
  - 97
  - 104
  has: _approvedRelayers[sender][relayer] = approved;
  says: setRelayerApproval stores the user's approval of a relayer; called by the user itself it needs no signature
  for:
  - action
  - justification
  - what
- id: swap-auth
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/Swaps.sol
  line: 67
  has: authenticateFor(funds.sender)
  says: swap acts for funds.sender only through _authenticateFor
  for:
  - what
- id: join-auth
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/vault/PoolBalances.sol
  line: 113
  has: authenticateFor(sender)
  says: joins and exits act for sender only through _authenticateFor
  for:
  - what
- id: structhash
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/lib/helpers/SignaturesValidator.sol
  line: 73
  has: bytes32 structHash = keccak256(abi.encode(typeHash, keccak256(_calldata()), msg.sender, nonce, deadline));
  says: the signature covers the exact calldata, the calling relayer, the user's nonce and a deadline
  for:
  - what
- id: recover
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/lib/helpers/SignaturesValidator.sol
  line: 77
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/lib/helpers/SignaturesValidator.sol
  line: 80
  has: return recoveredAddress != address(0) && recoveredAddress == user;
  says: the recovered address must be non-zero and equal the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: paused
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - '1626633407'
  - '1629225407'
  says: the Vault is not paused; its pause window and buffer period ended in 2021
  for:
  - notes
- id: notpaused-src
  source: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  file: contracts/lib/helpers/TemporarilyPausable.sol
  line: 117
  has: return block.timestamp > _getBufferPeriodEndTime() || !_paused;
  says: after the buffer period the Vault counts as not paused for good
  for:
  - notes
- id: authorizer
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getAuthorizer()(address)
  is: '0x6048a8c631fb7e77eca533cf9c29784e482391e7'
  says: the Authorizer that decides which relayers may act
  for:
  - notes
- id: pool-addr
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPool(bytes32)(address,uint8)
  args:
  - '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56000200000000000000000014'
  is:
  - '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56'
  - '2'
  says: pool id 0x5c6ee304...0014 is a registered pool (the 80BAL-20WETH pool)
  for:
  - whose
- id: pool-tokens
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPoolTokens(bytes32)(address[],uint256[],uint256)
  args:
  - '0x5c6ee304399dbdb9c8ef030ab642b10820db8f56000200000000000000000014'
  is:
  - - '0xba100000625a3754423978a60c9317c58a424e3d'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - - '28689674056506874742135142'
    - '462216337666822492280'
  - '26438247'
  says: 'the Vault keeps that pool''s balances for its liquidity providers: 28.69M BAL and 462.2 WETH'
  for:
  - whose
- id: pre-approval
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: hasApprovedRelayer(address,address)(bool)
  args:
  - '0x356226e2f6d49749fd5f0fa5656acf86b20f3485'
  - '0x886a3ec7bcc508b8795990b60fa21f85f9db7948'
  is: false
  at: 15404290
  says: the block before that transaction, the sender had no stored approval of that relayer, so the Vault could
    only accept its signature
  for:
  - evidence-2
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba12222222228d8ba445958a75a0704d566bf2c8'
  is: '1246752680597948227048'
  says: the Vault holds 1,246.75 WETH
  for:
  - whose
- id: sig-tx
  tx: '0x4a4bfbe6fc8cb379588b0f3b6ae841e2100f97c20b84979395660c1d5a3d6351'
  to: '0x886a3ec7bcc508b8795990b60fa21f85f9db7948'
  ok: true
  says: a relayer multicall from 0x356226e2...3485 whose first call is setRelayerApproval with an authorisation,
    followed by swaps; it succeeded
  for:
  - evidence-2
- id: approval-log
  logs: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  topic: '0x46961fdb4502b646d5095fba7600486a8ac05041d55cdf0f16ed677180b5cad8'
  topics:
  - '0x000000000000000000000000886a3ec7bcc508b8795990b60fa21f85f9db7948'
  - '0x000000000000000000000000356226e2f6d49749fd5f0fa5656acf86b20f3485'
  from: 15404291
  to: 15404291
  count: 1
  says: 'in that block the Vault records RelayerApprovalChanged: relayer 0x886a3ec7... approved for 0x356226e2...,
    the transaction''s sender'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba122222, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer V2 Vault (verified): a user''s ECDSA signature lets an Authorizer-allowed relayer act
    once for that user (join, exit, swap, batchSwap, setRelayerApproval); the Vault checks it only with ecrecover
    (no ERC-1271 selector, no code branch). Re-rated LOW -> INFORMATIONAL PQ-19: the Authorizer check is on the
    relayer and runs for stored approvals too; the signature only stands in for the approval the user can store
    itself with setRelayerApproval (a direct call from the user skips every check, succeeds at the block), so the
    same act stays open without the signature; the recovery is compared with the user named in the call, not a stored
    key (not PQ-17). Holds pool balances for liquidity providers: users'' funds. Refuter agreed with no objection,
    after testing the pattern question; reader read the sheet.'
related: []
---

## What happens

The Vault lets a relayer the Authorizer allows swap, join, exit or approve a relayer for a user who signed that exact call with ECDSA. A user whose account takes real code loses this, but can still call the Vault or approve the relayer itself; an EIP-7702 delegation keeps the signature working.

## Evidence

- [_authenticateFor](https://etherscan.io/address/0xba12222222228d8ba445958a75a0704d566bf2c8#code) lets a caller act for another user only with that user's stored approval or a signature that recovers to the user.
- [A relayer multicall](https://etherscan.io/tx/0x4a4bfbe6fc8cb379588b0f3b6ae841e2100f97c20b84979395660c1d5a3d6351) where the Vault approves the relayer for the sender, who had not approved it before, from the sender's signature.

## Reviewer notes

### Mechanism

_authenticateFor (VaultAuthorization.sol lines 116-127) guards swap and batchSwap (funds.sender), joinPool and exitPool (sender) and setRelayerApproval (sender). A call from the user itself passes with no further check (line 117). Otherwise the caller must be allowed by the Authorizer for that function (line 119) and hold the user's stored relayer approval, or carry the user's signature appended to the calldata (lines 123-124). _isSignatureValid (SignaturesValidator.sol lines 57-81) hashes the calldata, the caller, the user's nonce and a deadline, recovers the signer with ecrecover (line 77) and requires it to equal the user (line 80); only the five selectors of _typeHash can carry a signature. Under EIP-8151 the recovery returns nothing for a user whose account has real code, so a relayer call resting on that user's signature reverts; a 7702 delegation still recovers. The same acts stay open without a signature: the user calls swap, joinPool or exitPool itself, or calls setRelayerApproval for itself (lines 97-104), which lets the relayer act until revoked. At the block the Vault is not paused and can no longer be paused; it holds 1,246.75 WETH, 462.2 of them the 80BAL-20WETH pool's balance. Real use: relayer multicalls set the approval from the transaction sender's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a user with code: _isSignatureValid calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a rotate-signer notice: the Authorizer check is on the relayer; the recovered address is compared with the user named in the call, whose own setRelayerApproval gives the relayer the same power with no signature.
- Ruled out: a signature another party relies on later: it is checked in the same call that uses it, with a nonce and a deadline.
- Ruled out: a pause: getPausedState shows not paused, buffer period ended 1629225407 (August 2021); _isNotPaused (TemporarilyPausable.sol line 117) is then true for good.
- Ruled out: manageUserBalance: acting for another user there needs a stored relayer approval; it has no signature path.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas and the scan found no constant; the dossier lists no replay of this family.
- Ruled out: a proxy or upgrade: none read. The dossier says 2 addresses run this code but names no other; the family's value is at this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
