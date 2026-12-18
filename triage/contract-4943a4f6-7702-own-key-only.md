---
id: contract-4943a4f6-7702-own-key-only
format: 2
title: Agent account loses its signed registration if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf"
  name: RegistrationDelegate
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8#code
  proxy_of:
  copies: 9
  family: '0xe4e9eeaf46b757c39052adb74517cf00819d6423572b1aa9bb80023970a69fff'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf'
  is: delegation
  target: '0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8'
  says: the account's code is an EIP-7702 delegation to RegistrationDelegate
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8'
  file: contracts/RegistrationDelegate.sol
  line: 22
  has: contract RegistrationDelegate is IERC721Receiver {
  says: the verified logic is RegistrationDelegate
  for:
  - name
  - what
- id: agent
  source: '0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8'
  file: contracts/RegistrationDelegate.sol
  line: 80
  has: address agent = address(this);
  says: the expected signer is the account itself
  for:
  - evidence-1
  - what
- id: own
  source: '0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8'
  file: contracts/RegistrationDelegate.sol
  lines:
  - 100
  - 101
  has: require(signer == agent, "Invalid signature");
  says: a signed registration runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reg
  source: '0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8'
  file: contracts/RegistrationDelegate.sol
  line: 108
  has: agentId = registry.register(agentURI);
  says: the signed path calls the registry to register the account
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: "not affected: the signed path (RegistrationDelegate.sol:100-101) only registers the account and moves no value, and executeSimpleRegistration (:122-130) lets any caller make the same registration without a signature, so the account loses nothing it could not get another way"
related: []
---

## What happens

This account runs RegistrationDelegate, which registers it as an agent through an EIP-7702 delegation, which keeps working. A sponsored registration needs a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8#code) accepts a signed registration only when the signature recovers the account itself.
- The [same code](https://etherscan.io/address/0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8#code) has no other signed path; it only registers the account in an agent registry.
- The [account](https://etherscan.io/address/0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to RegistrationDelegate 0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8 (verified on Etherscan). executeRegistration(agentURI, deadline, signature) checks the deadline, sets agent to address(this) (line 80), hashes an EIP-712 struct with the agent's nonce, recovers the signer and requires it to equal agent (lines 100-101), bumps the nonce and registers the account in the immutable registry (line 108). executeSimpleRegistration (line 122) registers with no signature. Nothing moves value; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 9 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8)
- the delegate 0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x4943a4f6093a7b30db4c3c76e34eb8f2b34dcebf: not verified
- Sourcify/Blockscout/Routescan for 0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8: verified, name RegistrationDelegate
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: verified as RegistrationDelegate (solc 0.8.33), contracts/RegistrationDelegate.sol.
- Ruled out: a funds path: the logic's functions are the two registrations, getNonce, getRegistrationDigest and onERC721Received.
- Copies: 9 accounts delegate to 0x77fb3d2ff6db9dcbf1b7e0693b3c746b30499ee8 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The signed path only registers an agent and moves no value; whether this still counts as a migration notice under the pattern was not settled with the lead.
