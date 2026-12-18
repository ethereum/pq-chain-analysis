---
id: bridge-cbb53f02-rotate-signer-before-migrating
format: 2
title: 'Bridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32d021f3cb2b86df799f462eec15147774e31d48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setVerifyAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 652
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: withdraw checks its signature through verify, which recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-fn
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 618
  has: require(verify(msg.sender, amount, chainId, id, signature), "invalid signature!");
  says: withdraw requires verify to accept the signature
  for:
  - evidence-1
  - what
  - notes
- id: once
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 617
  has: require(!claimedWithdrawalsByOtherChainDepositId[id], "already withdrawn!");
  says: withdraw is refused only for a withdrawal id already claimed
  for:
  - notes
- id: limit
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 619
  has: require(canWithdraw(msg.sender, amount), "cannot withdraw, limit reached for current duration!");
  says: withdraw is also limited by a daily amount per account
  for:
  - notes
- id: sweep-off
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 637
  has: // function transferAnyERC20Token
  says: the owner's token sweep transferAnyERC20Token is commented out, so it is not in the code
  for:
  - notes
- id: no-1271
  bytecode: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  file: Bridge.sol
  line: 600
  has: function setVerifyAddress
  says: setVerifyAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4'
  fn: verifyAddress()(address)
  is: '0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94'
  says: The signer it keeps in storage is 0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Bridge.sol:615-618) pays only if ecrecover (line 662) equals stored verifyAddress; no 1271 selector, no owner exit (sweep commented out, line 637), no pause; setVerifyAddress (line 600) rotates it."
  claims: "d0c0b3c0fed8b67ab7117f24a130d987fa69c1737dbabc6d82d98aaca57d7313"
related: []
---

## What happens

Bridge pays a withdrawal only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifyAddress changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code) accepts a signature only if ECDSA recovery gives the signer it keeps in storage; the code never asks that account.
- [setVerifyAddress](https://etherscan.io/address/0xcbb53f02d29ec2ae25e378a94dc701442b1f2aa4#code) changes the signer; only the owner can call it.
- The signer at the block is [0x072b…1e94](https://etherscan.io/address/0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94), an account without code.

## Reviewer notes

### Mechanism

withdraw (Bridge.sol, line 615) requires verify (line 618), which recovers a signer on line 652 and tests it on line 652 against the signer it keeps in storage (verifyAddress() returns 0x072bc8750a0852c0eac038be3e7f2e7c7dab1e94). Neither isValidSignature selector is in the code, so that account is never asked. The owner's transferAnyERC20Token (line 637) is commented out, so withdraw is the live signed path. setVerifyAddress (Bridge.sol, line 600) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- State of the signed path: live. withdraw has no pause or end flag; its guards are one claim per id (line 617) and a daily limit per account (line 619). It last recovered a signature on record on 2026-02-25, recovering 0x072b…1e94; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
