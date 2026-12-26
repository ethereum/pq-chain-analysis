---
id: stealthseller-4521981f-7702-own-key-only
format: 2
title: StealthSeller account's signed sales and sends stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4521981f05692849d6cebe2a5820bd6e47260ecf"
  name: "StealthSeller"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6182584102f62aa16de80ba7af3755784989891#code
  proxy_of:
  copies: 3
  family: '0xe621751c734c1f7592a98400d98b54f60d521af35301e609ec0bff6542d7b42a'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x4521981f05692849d6cebe2a5820bd6e47260ecf'
  is: delegation
  target: '0xf6182584102f62aa16de80ba7af3755784989891'
  says: the account's code is an EIP-7702 delegation to 0xf6182584
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x4521981f05692849d6cebe2a5820bd6e47260ecf'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4521981f05692849d6cebe2a5820bd6e47260ecf'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0xf6182584102f62aa16de80ba7af3755784989891'
  file: StealthSeller.sol
  line: 21
  has: 'contract StealthSeller is ReentrancyGuardTransient {'
  says: the verified logic is StealthSeller
  for:
  - name
  - what

- id: own1
  source: '0xf6182584102f62aa16de80ba7af3755784989891'
  file: StealthSeller.sol
  line: 118
  has: 'if (err != ECDSA.RecoverError.NoError || signer != address(this)) revert BadSignature();'
  says: sell and send run only on a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action

- id: own2
  source: '0xf6182584102f62aa16de80ba7af3755784989891'
  file: StealthSeller.sol
  line: 57
  has: 'return err == ECDSA.RecoverError.NoError && signer == address(this) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: its ERC-1271 answer is yes only for the account's own key
  for:
  - what
  - evidence-1

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the own checks show every signed path of the verified logic compares the recovered signer with the account itself; no stored key"
  claims: "36b39ed7ac72c1a672b31ab7f065a02b1fd5bc907530d6c6017df4c1d8536323"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sell and send run _check (signer == address(this)); isValidSignature answers yes only for address(this); no owner or stored signer"
  claims: "f36d88207af505013b3cab98b1effd7ff5315486da3f4fd7f8c68eef95570dae"
related: []
---

## What happens

This account runs StealthSeller through an EIP-7702 delegation, which keeps working. Its relayed sales and sends, and its ERC-1271 answer, need a signature by the account's own key. As real code that key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xf6182584102f62aa16de80ba7af3755784989891#code) sells or sends only on a signature that recovers to the account itself.
- It keeps no other key: its [ERC-1271 answer](https://etherscan.io/address/0xf6182584102f62aa16de80ba7af3755784989891#code) is yes only for the account's own signature.
- The [account](https://etherscan.io/address/0x4521981f05692849d6cebe2a5820bd6e47260ecf) delegates to this logic, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to StealthSeller (verified, immutable relayer, Permit2 and WETH addresses). sell and send are open to any caller, who is paid a gas fee, but both run _check, which recovers the EIP-712 digest and requires the account itself (line 118). isValidSignature answers yes only for the same key (57). No owner or stored signer exists. As real code the account's key would recover nothing, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xf6182584102f62aa16de80ba7af3755784989891)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x4521981f05692849d6cebe2a5820bd6e47260ecf: not verified
- Sourcify/Blockscout for 0xf6182584102f62aa16de80ba7af3755784989891: verified, name StealthSeller
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 3 accounts delegated to 0xf6182584 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,590,000 (#3670).
