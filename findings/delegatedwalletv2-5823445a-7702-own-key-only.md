---
id: delegatedwalletv2-5823445a-7702-own-key-only
format: 2
title: DelegatedWalletV2 account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  name: DelegatedWalletV2
  code: verified
  code_url: https://etherscan.io/address/0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38#code
  copies: 4
  family: '0x067aa5bad728e8146dafb676ce3c68d6cc49df1e515ca5f0b966e411823e54d4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  is: delegation
  target: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  says: the account's code is an EIP-7702 delegation to the verified DelegatedWalletV2 logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  is: 1
  says: 'the account''s transaction count is 1 at the block: an EOA'
  for:
  - whose
- id: nonce90
  nonce: '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  is: 1
  at: 25791000
  says: the account's transaction count was already 1 at block 25,791,000
  for:
  - notes
- id: wnonce
  call: '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  fn: nonce()(uint256)
  is: '0'
  says: 'the logic''s bundle counter at this account is 0: no bundle has run'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5823445afeb5046bf5ab377f0ed26c088ba4988f'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: name
  source: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  file: src/DelegatedWalletV2.sol
  line: 8
  has: contract DelegatedWalletV2 {
  says: the verified logic is DelegatedWalletV2
  for:
  - name
  - what
- id: storage
  source: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  file: src/DelegatedWalletV2.sol
  line: 24
  has: uint256 public nonce;
  says: the logic's only storage is a nonce
  for:
  - evidence-1
- id: hash
  source: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  file: src/DelegatedWalletV2.sol
  lines:
  - 50
  - 63
  has: address(this), // the EOA
  says: execute hashes the account, the calls, the nonce, the sponsor and the fee terms
  for:
  - evidence-1
  - what
- id: own
  source: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  file: src/DelegatedWalletV2.sol
  line: 65
  has: if (opHash.recover(userSig) != address(this)) revert BadSignature();
  says: execute runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  source: '0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all gas
  for:
  - notes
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-5823445a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA delegated by EIP-7702 to the verified DelegatedWalletV2, whose signed execute runs a bundle
    only when ECDSA recovers the account''s own address; no ERC-1271 path and no other key. Dormant: account nonce
    1 and bundle counter 0 at the block. Re-rated LOW to INFORMATIONAL (PQ-20, liveness: it holds no ETH or priced
    token): the delegation keeps working under EIP-8151, and only an account that took this logic as real code would
    lose its signed bundles and its own transactions. Fix: keep the delegation or move to logic with another key
    first. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute reverts unless ECDSA recovers address(this) (DelegatedWalletV2.sol:65), only a nonce is stored (line 24), and the node shows the 7702 delegation, logic nonce 0 and 0 ETH"
  claims: "734435cd53588795738fc47fcec07908a7132f75969fca4f341ee57e6db8b0ea"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "3ae26747722801788f25240335634c3d45742e9baad6ea55d7ae5e71ee8b9832"
related: []
---

## What happens

This account runs DelegatedWalletV2 through an EIP-7702 delegation, which keeps working. A sponsored bundle of calls runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38#code) runs a bundle only when ECDSA recovers the account's own address; it keeps no other key.
- The [account](https://etherscan.io/address/0x5823445afeb5046bf5ab377f0ed26c088ba4988f) delegates to this logic, has never run a bundle through it and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to DelegatedWalletV2 0x5be8343c4e0ca42ff6dc7649b402d2a868a45c38 (verified). execute(calls, feeToken, feeAmount, tokenPerEth, userSig) hashes address(this), the calls, the logic's nonce, the sponsor (msg.sender), the chain id and the fee terms (lines 50-63) and reverts unless ECDSA.recover of the hash equals address(this) (line 65). It then runs the calls with all gas and pays the sponsor in the fee token. The logic stores only a nonce (line 24): no owner, stored key, self-call path or ERC-1271 path stands beside the own key. OpenZeppelin's ECDSA calls ecrecover with all gas (ECDSA.sol line 148). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending. It holds 0 ETH and no priced token at the block; its logic nonce is 0, so no bundle has run here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: another key, owner or ERC-1271 path: the logic keeps only a nonce (line 24) and compares the recovered address with address(this) only (line 65).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls the ecrecover builtin with all gas (ECDSA.sol line 148); no fixed gas.
- Ruled out: unused-implementation: the address is a delegating EOA (nonce 1), not the logic contract; the logic 0x5be8343c... and the other accounts that delegate to it are their own rows.
- Ruled out: activity: the account's nonce is 1 both at block 25,791,000 and at the block, and it already held this delegation at 25,791,000, so it sent no transaction in the 90 days; its logic nonce is 0. Dormant, but the holder's key is presumed live, so the notice stands.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 6 -> 4, every account on the delegate at block 26,438,999 (#3670).
