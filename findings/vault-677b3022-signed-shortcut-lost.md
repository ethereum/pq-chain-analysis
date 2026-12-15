---
id: vault-677b3022-signed-shortcut-lost
format: 2
title: Vault users whose accounts take real code lose signed relayer calls
status: candidate
severity: INFORMATIONAL
justification: A user loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x677b3022d308d698e79c5ee4d5e0456084ba5326#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to approve relayers with setRelayerApproval from their own account before it takes real code.
evidence_level: source
checks:
- id: balancer-code
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/Vault.sol
  line: 25
  has: The `Vault` is Balancer V2's core contract
  says: the verified source is Balancer V2's Vault code
  for:
  - what
- id: recover
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: ../../node_modules/@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: ../../node_modules/@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must equal the user the call names
  for:
  - evidence-1
  - justification
  - what
- id: sig-path
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: ../../node_modules/@balancer-labs/v2-solidity-utils/contracts/helpers/ExtraCalldataEOASignaturesValidator.sol
  line: 50
  has: _ensureValidSignature(user, structHash, _signature(), deadline, errorCode);
  says: a signature appended to the calldata is checked for the user
  for:
  - evidence-1
  - what
- id: auth-for
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/VaultAuthorization.sol
  lines:
  - 115
  - 126
  has: if (msg.sender != user) {
  says: a user's own call needs nothing more; another caller needs the user's relayer approval or appended signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-caller
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/VaultAuthorization.sol
  line: 118
  has: _authenticateCaller();
  says: a caller acting for another user must be allowed by the Authorizer
  for:
  - what
- id: approve-direct
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/VaultAuthorization.sol
  lines:
  - 96
  - 103
  has: _approvedRelayers[sender][relayer] = approved;
  says: setRelayerApproval records a user's approval of a relayer, and the user can call it itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-fn
  selector: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  fn: setRelayerApproval(address,address,bool)
  says: the code has setRelayerApproval
  for:
  - action
  - evidence-2
  - what
- id: entry-hashes
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/VaultAuthorization.sol
  lines:
  - 152
  - 167
  has: case 0x52bbbe29 {
  says: joinPool, exitPool, swap, batchSwap and setRelayerApproval accept an appended signature
  for:
  - what
- id: swap-auth
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/Swaps.sol
  line: 69
  has: authenticateFor(funds.sender)
  says: swap checks the caller against the user it names
  for:
  - what
- id: join-exit-auth
  source: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  file: contracts/PoolBalances.sol
  line: 114
  has: authenticateFor(sender)
  says: joins and exits check the caller against the user they name
  for:
  - what
- id: no-1271
  bytecode: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: authorizer
  call: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  fn: getAuthorizer()(address)
  is: '0x17d8e13cebda8d010b56700005665a69881022e2'
  says: the Authorizer that decides which callers may act as relayers
  for:
  - what
- id: paused
  call: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1709585087
  - 1709585087
  says: the Vault is not paused, and its pause window and buffer period both ended at 1709585087 (2024-03-04), so
    it cannot be paused or unpaused
  for:
  - notes
- id: code-here-notes
  code: '0x677b3022d308d698e79c5ee4d5e0456084ba5326'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-677b3022, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: this Balancer V2 Vault copy (verified) lets an allowed
    relayer act on a user''s ECDSA signature with no ERC-1271 path, while setRelayerApproval and direct calls stay
    open. No project: nothing shows the team deployed this copy. Stays a candidate with its question: which relayers
    the Authorizer allows. Refuter agreed after live reads; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed relayer path checks ecrecover == user (EOASignaturesValidator.sol:88-91), no 1271 selector; direct call and setRelayerApproval stay open (VaultAuthorization.sol:96-126)"
  claims: "7b45ef55e0228356574c7e4dd064a1961baeee5d0e73efcd7ed131aaac90818e"
related: []
---

## What happens

This Vault runs Balancer V2 code: a relayer its Authorizer allows can swap, join or exit pools for a user who signed that call with ECDSA. A user whose account takes real code loses that signed way; approving the relayer itself or calling directly still works.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x677b3022d308d698e79c5ee4d5e0456084ba5326#code) recovers the appended signature with ecrecover and accepts it only if it equals the user.
- [setRelayerApproval](https://etherscan.io/address/0x677b3022d308d698e79c5ee4d5e0456084ba5326#code) lets a user approve a relayer by its own call; a user's own calls need no signature.

## Reviewer notes

### Mechanism

swap and batchSwap (Swaps.sol) and joinPool and exitPool (PoolBalances.sol, _joinOrExit) carry authenticateFor(sender); setRelayerApproval carries authenticateFor(sender) too. _authenticateFor (VaultAuthorization.sol, lines 115-126) does nothing when msg.sender is the user. Otherwise the caller must be allowed by the Authorizer for that function (_authenticateCaller, line 118), and the user must have approved it in _approvedRelayers, or a signature must be appended to the calldata (_validateExtraCalldataSignature). That builds an EIP-712 hash over the calldata, the relayer, the user's nonce and a deadline (bound to this address by the domain separator) and calls _isValidSignature (EOASignaturesValidator.sol, lines 69-92), which recovers with ecrecover and requires the result to equal the user. There is no ERC-1271 path. manageUserBalance accepts only the caller or an approved relayer, with no signature. Under EIP-8151 a user whose account has real code can no longer sign for a relayer, but can still call setRelayerApproval itself (msg.sender == sender), after which the relayer acts with no signature, or call the functions directly. getPausedState at the block: not paused; the pause window and buffer period both ended at 1709585087, so _setPaused reverts and nobody can pause the Vault. getAuthorizer returns 0x17d8e13c...22e2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b, and _isValidSignature only compares the recovered address with the user (lines 88-91).
- Ruled out: a fixed gas amount on the recovery: ecrecover is the Solidity built-in, which forwards all gas (EOASignaturesValidator.sol, line 88).
- Ruled out: a rated finding: the signature is checked in the same call that uses it, so nobody relies on it later; no replay is listed for this code (scan.families.*.replays is empty).
- Ruled out: a replay across contracts: the EIP-712 domain includes chainId and this address (EIP712.sol, line 54), and each user's nonce advances after use.
- Ruled out: other copies: the dossier lists none; this address is the only one of its code family, and it is not a proxy or an implementation.

### Questions

- Which callers does the Authorizer 0x17d8e13c...22e2 allow to act as relayers for swap, batchSwap, joinPool, exitPool or setRelayerApproval at block 26,438,999? getRoleMemberCount on it reverts, so only its RoleGranted (or equivalent) logs can say whether the signed path is open to anyone today; if no relayer is allowed, the card should say the path is dormant and that whoever administers the Authorizer could open it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
