---
id: contract-5cdddbde-7702-own-key-only
format: 2
title: GasSponsorDelegate account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x5cdddbde98ba4234d16bf801382cd4caf87ab67e"
  name: GasSponsorDelegate
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x379754865268c3a11f213d93809f37c5966d0a79#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 112
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x5cdddbde98ba4234d16bf801382cd4caf87ab67e'
  is: delegation
  target: '0x379754865268c3a11f213d93809f37c5966d0a79'
  says: the account's code is an EIP-7702 delegation to GasSponsorDelegate
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x5cdddbde98ba4234d16bf801382cd4caf87ab67e'
  is: 25
  says: 'the account''s transaction nonce is 25: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5cdddbde98ba4234d16bf801382cd4caf87ab67e'
  is: '9188515850139028'
  says: the account holds 0.00919 ETH
  for:
  - evidence-3
- id: name
  source: '0x379754865268c3a11f213d93809f37c5966d0a79'
  file: src/GasSponsorDelegate.sol
  line: 9
  has: contract GasSponsorDelegate {
  says: the verified logic is GasSponsorDelegate
  for:
  - name
  - what
- id: own
  source: '0x379754865268c3a11f213d93809f37c5966d0a79'
  file: src/GasSponsorDelegate.sol
  line: 41
  has: require(signer == address(this), "unauthorized");
  says: a batch runs only when ecrecover returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x379754865268c3a11f213d93809f37c5966d0a79'
  file: src/GasSponsorDelegate.sol
  line: 40
  has: address signer = ecrecover(ethSignedHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: sponsor
  source: '0x379754865268c3a11f213d93809f37c5966d0a79'
  file: src/GasSponsorDelegate.sol
  line: 25
  has: function execute(Call[] calldata calls, bytes calldata signature) external {
  says: 'execute is external with no modifier or caller check: anyone may submit the account''s signature'
  for:
  - evidence-2
  - what
- id: state
  source: '0x379754865268c3a11f213d93809f37c5966d0a79'
  file: src/GasSponsorDelegate.sol
  line: 17
  has: uint256 public nonce;
  says: the contract's only state variable is the nonce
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
reviews: []
related: []
---

## What happens

This account runs GasSponsorDelegate through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x379754865268c3a11f213d93809f37c5966d0a79#code) runs a batch only when the signature recovers the account itself.
- Its only entry is that signed [execute](https://etherscan.io/address/0x379754865268c3a11f213d93809f37c5966d0a79#code); there is no owner, stored key or self-call path.
- The [account](https://etherscan.io/address/0x5cdddbde98ba4234d16bf801382cd4caf87ab67e) delegates to this logic, has nonce 25 and holds 0.00919 ETH and two priced tokens.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to GasSponsorDelegate 0x379754865268c3a11f213d93809f37c5966d0a79 (verified). execute(calls, signature) (lines 25-75) hashes address(this), the nonce in slot 0 and the calls, applies the eth-signed prefix, recovers with ecrecover (line 40) and requires the signer to equal address(this) (line 41). The contract has no other function besides nonce() and receive(), no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x379754865268c3a11f213d93809f37c5966d0a79)
- the delegate 0x379754865268c3a11f213d93809f37c5966d0a79 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x5cdddbde98ba4234d16bf801382cd4caf87ab67e: not verified
- Sourcify/Blockscout/Routescan for 0x379754865268c3a11f213d93809f37c5966d0a79: verified, name GasSponsorDelegate
- value at block 26,650,000: 0.01 ETH + 2 priced tokens = $112
- Read: the verified source of the delegate (one file, 76 lines).
- Ruled out: another key, owner or module: the only state is the nonce, and the only signed path compares the signer with address(this) (line 41).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity, which forwards all gas.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The two priced tokens behind the value were read by the scaffold; no check here names them or their amounts.
