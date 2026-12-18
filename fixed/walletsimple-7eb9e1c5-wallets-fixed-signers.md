---
id: walletsimple-7eb9e1c5-wallets-fixed-signers
format: 2
title: BitGo wallet locks its funds only once all three signers take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer with real code still approves by calling the wallet; funds lock only once all three signers
  have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: source
checks:
- id: init
  source: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  file: contracts/WalletSimple.sol
  lines:
  - 77
  - 86
  has: require(allowedSigners.length == 3, 'Invalid number of signers');
  says: init stores three signers once; no other function writes the signers
  for:
  - justification
  - what
- id: onlysigner
  source: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  file: contracts/WalletSimple.sol
  lines:
  - 136
  - 139
  has: require(isSigner(msg.sender), 'Non-signer in onlySigner method');
  says: the caller must be a signer
  for:
  - justification
  - what
- id: verify
  source: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  file: contracts/WalletSimple.sol
  lines:
  - 431
  - 454
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: the recovered second signer must be a signer and differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: send
  source: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  file: contracts/WalletSimple.sol
  lines:
  - 181
  - 212
  has: ) external onlySigner {
  says: sendMultiSig needs a signer caller and verifyMultiSig before it pays
  for:
  - what
- id: no1271a
  selector: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: inittx
  tx: '0x20d50da32273f9239507ab4e39ef53e1be58a0da6b6b8abf9f5b99e46c28b4f9'
  to: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  ok: true
  says: the init call that stored the three signers
  for:
  - action
  - what
- id: s0
  call: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: isSigner(address)(bool)
  args:
  - '0x8bcd49786f90181cd67e35654246b395b47a2891'
  is: true
  says: signer 0 from the init call
  for:
  - action
  - what
- id: s1
  call: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: isSigner(address)(bool)
  args:
  - '0x3cd99b9fa90caa93d754cdbedfa26de7b003b37f'
  is: true
  says: signer 1 from the init call
  for:
  - action
  - what
- id: s2
  call: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: isSigner(address)(bool)
  args:
  - '0x857c723921a799bc86437b9366602a38a44529df'
  is: true
  says: signer 2 from the init call
  for:
  - action
  - what
- id: c0
  code: '0x8bcd49786f90181cd67e35654246b395b47a2891'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0x3cd99b9fa90caa93d754cdbedfa26de7b003b37f'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x857c723921a799bc86437b9366602a38a44529df'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safe
  call: '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7eb9e1c55d39a1180083182453a1d8b102646e1a'
  is: '3000000000000000'
  says: the wallet holds 0.003 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7eb9e1c5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified WalletSimple (0.003 ETH): init (one-time) set exactly three signers, read from its transaction
    and confirmed with isSigner at the block; every payout checks a second signer''s ECDSA signature. Re-rated HIGH
    to INFORMATIONAL, PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.003 ETH locks only once all three signers have real code.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code) recovers a second signer with ecrecover and requires it to be a signer other than the caller.

## Reviewer notes

### Mechanism

WalletSimple (BitGo, verified). sendMultiSig, sendMultiSigBatch and sendMultiSigToken are onlySigner (lines 136-139) and call verifyMultiSig (431-454), which recovers the other signer with ecrecover (546), requires isSigner and otherSigner != msg.sender. init (77-86) stores exactly three nonzero signers once; transaction 0x20d50da3 from 0x8bcd4978 called init with 0x8bcd4978, 0x3cd99b9f and 0x857c7239, and isSigner returns true for each at the block. No function writes the signers mapping again and the contract is not a proxy. The flush and auto-flush functions move tokens into the wallet, not out. Safe mode is off; getNextSequenceId is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: only init writes signers, once.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
