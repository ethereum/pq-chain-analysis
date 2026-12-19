---
id: contract-3c9c20bd-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks its ETH only once all three signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still approves by calling the wallet; funds lock only once all three signers
  have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  code: decompiled
  code_url: code/0xddde5e2d440f0ee7a0db2da07563dfb2c5bdf1b92cada773a3581df2c50e445a.sol
  copies: 5
  family: 7f36c53e42a7657d78b1088367eaa32e
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  has: 3660008037611000600036600073841ef683ec4451ea52ad143a68ed1eb47326da1c5af4
  says: the wallet delegatecalls a fixed implementation
  for:
  - what
- id: dispatch
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 6080604052600436106100db576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101f9578063158ef93e146102c05780632079fb9a146102ef57806325bc42dc1461035c5780632da034091461040e57806339125215146104715780637df73e271461055e578063a0b7967b146105b9578063a68a76cc146105e4578063abe3219c1461063b578063c45a01551461066a578063d4b83992146106c1578063ed9989c114610718578063f24ccbfe14610759578063fc0f392d146107b057
  says: the implementation lists fifteen functions; none replaces a signer
  for:
  - what
- id: callergate
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 60600080610cdc3361103b565b1515610ce7
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ether
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 80807f4554484552000000000000000000000000000000000000000000000000000000
  says: the payout hashes an ETHER operation
  for:
  - what
- id: ecrec
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 60206040516020810390808403906000865af115801561183457
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 5b61172b8161103b565b1515611736
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561176f57
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x841ef683ec4451ea52ad143a68ed1eb47326da1c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: init
  call: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  fn: initialized()(bool)
  is: true
  says: init has run and cannot run again
  for:
  - action
  - what
- id: slen
  storage: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xb13689639f9f6c191700653c1bf6161325c962de'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x10b34170e8ebe2ad582ea0fafdae7ce94b88f777'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0xb13689639f9f6c191700653c1bf6161325c962de'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x10b34170e8ebe2ad582ea0fafdae7ce94b88f777'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: payout
  tx: '0x93f3c0fb53c148e1945e6b405b37a8d68838c4ef590e15b888336e7607aa5659'
  to: '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  ok: true
  says: a signed payout on this wallet succeeded
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad'
  is: '20000000000000000'
  says: the wallet holds 0.02 ETH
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
- who: r-3c9c20bd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy to a fixed BitGo-style implementation (0x841ef683; 0.02 ETH): a signer calls and a different
    signer''s ECDSA signature is recovered; init, already run and one-time, is the only writer of the signers (traced
    by the refuter in the bytecode). Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all three signers have
    real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.02 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x841ef683ec4451ea52ad143a68ed1eb47326da1c#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [A signed payout](https://etherscan.io/tx/0x93f3c0fb53c148e1945e6b405b37a8d68838c4ef590e15b888336e7607aa5659) succeeded on this wallet.

## Reviewer notes

### Mechanism

The address is a 58-byte proxy that delegatecalls the fixed implementation 0x841ef683ec4451ea52ad143a68ed1eb47326da1c; no upgrade slot or function. The implementation is unverified code in the 2017 BitGo WalletSimple layout (signers array slot 0), read from the disassembly. sendMultiSig (0x39125215, body at 0x0cce) first passes msg.sender to the isSigner routine (0x103b) and reverts otherwise, hashes an ETHER operation, then recovers the second signature by a CALL to precompile 1 with all remaining gas, requires the recovered address to pass isSigner and to differ from msg.sender. sendMultiSigToken (0x0dcd7a6c) does the same for an ERC20 operation. Signers are written by init (0x25bc42dc), which is guarded by the initialized flag, true at the block. The wallet holds three signers, all accounts without code. A signer with real code can still be the caller with another signer's signature, so payouts work until all three have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the implementation's code.
- Ruled out: a way to replace a signer or upgrade: no signer setter among the fifteen selectors; init is spent (initialized is true); the proxy's target is a constant.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.
- Ruled out: signers already with code: all three signer accounts are empty at the block.
- Ruled out: the other four addresses running this proxy code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
