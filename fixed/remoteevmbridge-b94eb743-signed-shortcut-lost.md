---
id: remoteevmbridge-b94eb743-signed-shortcut-lost
format: 2
title: Bridge users whose accounts take real code lose relayed deposits
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed deposit, and only by moving its account to real code; the direct deposit
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  name: RemoteEVMBridge
  code: verified
  code_url: https://etherscan.io/address/0x700f4bae6f498bd6ddcf0d91409075b322ec2f64#code
  proxy_of: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  copies: 2
  family: 40fccdcf0a44e4b88043e3afc480e5d2
  upgradeable: 'yes'
  admin: '0xd5e2b3d455e3ab1f3856d405a399c15b676f5ee8'
value:
  usd: 533
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Tell depositors that relayed deposits stop once their account takes real code; depositUSDC after an approve
  keeps working.
evidence_level: source
checks:
- id: for-fn
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  line: 404
  has: function depositUSDCFor(
  says: the relayed deposit function
  for:
  - evidence-1
  - what
- id: auth-recover
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  line: 424
  has: ECDSA.tryRecover(digest, authorization);
  says: the user's deposit authorization is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: auth-match
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  lines:
  - 425
  - 427
  has: signer != user
  says: the deposit reverts unless the recovered address is the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  lines:
  - 380
  - 382
  has: a relayer
  says: a relayer submits the signed deposit and pays the gas
  for:
  - what
- id: direct-fn
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  line: 336
  has: function depositUSDC(
  says: the direct deposit function
  for:
  - action
  - evidence-2
  - what
- id: direct-body
  source: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  file: contracts/RemoteEVMBridge.sol
  line: 342
  has: return _deposit(msg.sender, receiver, usdcAmount, deadline, nonce);
  says: the direct deposit takes the caller's own USDC with no signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x700f4bae6f498bd6ddcf0d91409075b322ec2f64'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: usdc
  call: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  fn: USDC_TOKEN()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the bridge's token is USDC
  for:
  - what
- id: tx-relayed
  tx: '0x384abad73f87bd82292b9864b51edadb2f3cfb933342c8b10bd1f31efa0db321'
  to: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  ok: true
  says: a relayed deposit to this address succeeded
  for:
  - evidence-3
- id: user-nonce
  call: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  fn: depositNonces(address)(uint256)
  args:
  - '0x7232761db4d751d6c9af8fb290c64279e6317a91'
  is: 1
  says: the user of that relayed deposit has made one deposit here
  for:
  - evidence-3
- id: vault
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  is: 532959178
  says: the bridge holds 532.959178 USDC
  for:
  - notes
- id: outstanding
  call: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  fn: outstanding()(uint256)
  is: 0
  says: recorded user withdrawals exceed user deposits
  for:
  - notes
- id: validator
  call: '0xb94eb74361285c281fe84a18fd1d1c9f287c6e37'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xd830dda42bfcabfe1d2d1f63b25bcdef54ecf7ac'
  is: true
  says: the validator recovered in fulfillWithdrawal holds VALIDATOR_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b94eb743, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RemoteEVMBridge: depositUSDCFor lets a relayer submit a user''s EIP-712 deposit authorisation,
    recovered with ECDSA against the named user and no ERC-1271 path; depositUSDC does the same deposit by a direct
    call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. The refuter agreed. The validator-quorum fulfillWithdrawal
    path (1-of-1, admin-replaceable) is a separate issue, not this card. A second address runs this code (copies
    2); the dossier does not name it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositUSDCFor reverts unless ECDSA.tryRecover gives user (RemoteEVMBridge.sol:424-427), no 1271 in bytecode; depositUSDC:342 keeps the direct path; cited tx calls depositUSDCFor"
  claims: "8a1481d1f80ff8908216325f9f3a568d27d3be62d22628780b79301e9507a9ec"
related: []
---

## What happens

This USDC bridge takes deposits by a direct call, or by a deposit the user signs and a relayer submits; that signature is checked with ECDSA. A user whose account takes real code loses the signed deposit; an EIP-7702 delegation keeps working.

## Evidence

- [depositUSDCFor](https://etherscan.io/address/0x700f4bae6f498bd6ddcf0d91409075b322ec2f64#code) recovers the user's signature with ECDSA and reverts unless it is the user; it never asks the user's account.
- [depositUSDC](https://etherscan.io/address/0x700f4bae6f498bd6ddcf0d91409075b322ec2f64#code) deposits the caller's own USDC with no signature.
- [A relayed deposit](https://etherscan.io/tx/0x384abad73f87bd82292b9864b51edadb2f3cfb933342c8b10bd1f31efa0db321) shows the signed path in use.

## Reviewer notes

### Mechanism

depositUSDCFor (contracts/RemoteEVMBridge.sol, line 404) hashes the user's DepositAuthorization with EIP-712, recovers it with ECDSA.tryRecover (line 424) and reverts unless the recovered address equals the named user (line 425); it then pulls the user's USDC through a USDC permit and calls _deposit(user, ...) (line 443). depositUSDC (line 336) calls _deposit(msg.sender, ...) (line 342), so a user deposits its own USDC by a direct call after an approve. Under EIP-8151 the recovery returns no address for an account with real code, so depositUSDCFor reverts for that user; a delegated account still recovers. The source comment (lines 388-391) says the backend also signs for custodial user EOAs whose keys it holds; those keys take real code only if the team gives them code. The contract is not paused at the block, and two relayed deposits are in the latest traced window (blocks 26,377,903 and 26,378,973, both sent by 0x2da1ad6c2a6c243123790b5f241884f01ca0e5d5).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for users with code: neither isValidSignature selector is in the implementation's code, and depositUSDCFor uses tryRecover only (lines 424-427).
- Ruled out: a rated issue on this path: the user's authorization is checked in the same call that uses it, so nobody acted on it earlier; OpenZeppelin's tryRecover forwards all gas to the precompile, with no fixed amount.
- Ruled out: the validator quorum of fulfillWithdrawal (lines 601-628) is a separate issue, not folded here: one validator (0xd830dda42bfcabfe1d2d1f63b25bcdef54ecf7ac holds VALIDATOR_ROLE, quorumThreshold 1 of validatorCount 1) that the admin can replace with addValidator and removeValidator. The dossier's replay 0x97c96720e1e32bae45707612a521ac767783f15ca03307104d375f7933aef536 calls fulfillWithdrawal (selector 0xeb7ed781), succeeds under EIP-8151 alone and fails only with code at that validator; it says nothing about depositUSDCFor.
- Ruled out: a closed path: paused() is false at the block, and the per-transaction and daily caps are 500,000 and 10,000,000 USDC.
- Ruled out: an unused address: the proxy holds 532.959178 USDC and recorded user deposits of 4,113.967735 USDC; the dossier lists no other address with this code by name.
- Ruled out: whose: outstanding() is 0 (recorded user withdrawals exceed user deposits, and treasury deposits fund the vault), so the card does not say whose the USDC is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
