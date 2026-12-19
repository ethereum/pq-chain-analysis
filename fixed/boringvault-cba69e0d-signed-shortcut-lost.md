---
id: boringvault-cba69e0d-signed-shortcut-lost
format: 2
title: SOV vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0xcba69e0d7499acfb6e5c4c9cdaa175334725b206#code
  copies: 41
  family: f9a8003e45dd3a95242006e5b02551d2
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SOV holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  fn: name()(string)
  is: Scheduled Order Vault
  says: the share token's name is Scheduled Order Vault
  for:
  - what
- id: symbol
  call: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  fn: symbol()(string)
  is: SOV
  says: the share token's symbol is SOV
  for:
  - what
- id: supply
  call: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  is: '49914615386955443'
  says: the vault holds 0.0499 ETH
  for:
  - whose
- id: manage
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: src/base/BoringVault.sol
  lines:
  - 64
  - 73
  has: result = target.functionCallWithValue(data, value);
  says: an authorised caller moves the vault's assets with manage
  for:
  - whose
- id: permit-body
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the non-zero holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: enter
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: src/base/BoringVault.sol
  lines:
  - 103
  - 117
  has: _mint(to, shareAmount);
  says: enter mints shares, for an authorised caller only
  for:
  - what
- id: auth
  source: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  file: lib/solmate/src/auth/Auth.sol
  line: 35
  has: '|| user == owner;'
  says: the owner is always authorised
  for:
  - what
- id: owner
  call: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  fn: owner()(address)
  is: '0x0000000000417626Ef34D62C4DC189b021603f2F'
  says: the vault's owner is 0x00000000004176
  for:
  - what
- id: owner-safe
  call: '0x0000000000417626ef34d62c4dc189b021603f2f'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - what
- id: safe-threshold
  call: '0x0000000000417626ef34d62c4dc189b021603f2f'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs three signatures
  for:
  - what
- id: safe-nonce
  call: '0x0000000000417626ef34d62c4dc189b021603f2f'
  fn: nonce()(uint256)
  is: '1065'
  says: 'the owner Safe has nonce 1065: it is in use'
  for:
  - what
- id: hook
  call: '0xcba69e0d7499acfb6e5c4c9cdaa175334725b206'
  fn: hook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no before-transfer hook is set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cba69e0d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoringVault ''Scheduled Order Vault'' (SOV), solmate share token: permit requires the recovered
    signer == the named holder, no ERC-1271 selector, no fallback hook; approve does the same act. Re-rated LOW
    -> INFORMATIONAL PQ-19 notice, impact liveness, matching the filed BoringVault cards. Dormant, not closed: totalSupply
    0, no calls in 90 days, 0.0499 ETH held (the operator''s, moved only by authorised manage); the owner, a live
    3-of-n Safe 1.3.0 0x0000...3f2F (nonce 1065), can mint shares through enter; the card states this. The old card
    used the family''s value and a label (Paxos PAXGy) that does not match this token. Copy in use 0x6c64...700e
    (~$1.41M) is left to review.rows copies. Refuter agreed with no objection.'
related: []
---

## What happens

The Scheduled Order Vault (SOV) share token lets a holder approve a spender by ECDSA-signed permit or by approve. No shares exist at the block; its owner, a Safe multisig, can mint. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xcba69e0d7499acfb6e5c4c9cdaa175334725b206#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xcba69e0d7499acfb6e5c4c9cdaa175334725b206#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, lines 116-160) checks the deadline, builds the EIP-712 Permit digest with the owner's nonce, recovers the signer with ecrecover (line 130) and requires a non-zero recovered address equal to the owner named in the call (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance with no signature, so the same act stays open by a direct call. BoringVault (src/base/BoringVault.sol) does not override permit or approve; its before-transfer hook applies only to transfer and transferFrom, and is unset at the block. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. The signature is checked in the same call that sets the allowance, so no other party relies on it first. State at the block: totalSupply is 0, so no holder exists today; the vault holds 0.0499 ETH. enter (lines 103-120) mints shares to anyone the owner or the authority allows (requiresAuth, Auth.sol line 35); the owner is a Safe 1.3.0 with threshold 3 and Safe nonce 1065, so the vault can be restarted.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity 0.8's ecrecover forwards all gas.
- Ruled out: a path closed for good: no shares exist at the block, but the owner Safe (threshold 3, Safe nonce 1065) can mint through enter, so the path can reopen.
- Ruled out: an unused copy: the vault holds 0.0499 ETH and its owner is live; the dossier counts no transaction to it in the 90 days to the block.
- Ruled out: the family replay 0x92760a8efa1c1b7e8531e79e0bad2854c04024b59201dc853b71ee29b1443411: it calls another copy, 0x6c6494fd9962eb98b94ffa48f6679058f820700e, not this address, so it is not cited.
- Ruled out: conflict with the filed card boringvault-cba69e0d: it rated this LOW with the family's value and activity, and an explorer label of another product; this address's own token is SOV with no supply, and a holder that must migrate first is an INFORMATIONAL notice, as on the other filed BoringVault cards (e.g. boringvault-42f98100).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
