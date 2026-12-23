---
id: contract-b5e9efc2-wallets-fixed-signers
format: 2
title: Three-signer wallet locks its ETH only once all its signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still approves by calling; funds lock only once all three signers have real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the ETH to a wallet with replaceable signers before the last signer account takes
  real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 630dcd7a6c81146100e25780632079fb9a146101025780632da0340914610138578063687be797146101585780637df73e2714610178578063a0b7967b146101a5578063a68a76cc146101c7578063abe3219c146101dc578063fc0f392d146101f157
  says: the wallet's full list of nine functions; none replaces a signer or upgrades the code
  for:
  - action
  - what
- id: callergate
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 5b606060008061041833610652565b151561042357600080fd
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: tokengate
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 5b60008061021233610652565b151561021d57600080fd
  says: sendMultiSigToken makes the same caller check
  for:
  - what
- id: precomp
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 5b600186828585604051600081526020016040526040516108a6
  says: the recovery call goes to precompile 1 (ecrecover), with a zeroed output slot
  for:
  - what
- id: ecrec
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 60206040516020810390808403906000865af1
  says: the signature is recovered by a call that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 5b61080f81610652565b151561081a57600080fd
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  has: 5b600160a060020a03811633141561083057600080fd
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: zero
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: isSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: an empty recovery, read as address 0, is not a signer
  for:
  - what
- id: no1271a
  selector: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x6b69d2ddeadda93c52741f18ace2ace5f5c65871'
  says: signer 0
  for:
  - action
- id: s1
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x468b0407f6a24e7806fe4cf1d5d486f844bf0663'
  says: signer 1
  for:
  - action
- id: s2
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xc0960cc8f3afe440ee9a6cadf7d283d8b6e0f106'
  says: signer 2
  for:
  - action
- id: s3
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - justification
  - what
- id: c0
  code: '0x6b69d2ddeadda93c52741f18ace2ace5f5c65871'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0x468b0407f6a24e7806fe4cf1d5d486f844bf0663'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0xc0960cc8f3afe440ee9a6cadf7d283d8b6e0f106'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: seq
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: getNextSequenceId()(uint256)
  is: 1
  says: no sequence id was ever used, so no signed send has succeeded
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  is: 100000000000000
  says: the wallet holds 0.0001 ETH
  for:
  - what
- id: nonce
  nonce: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  is: 1
  says: the wallet has created no forwarder contract
  for:
  - notes
- id: safe
  call: '0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-b5e9efc2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A BitGo WalletSimple-style wallet (unverified): sendMultiSig needs a signer as the caller and
    a different signer''s ECDSA signature, with no ERC-1271 path, and no function replaces the three signers set
    at deployment. PQ-17 migration notice, INFORMATIONAL (was HIGH): a signer with real code can still call the
    wallet, so its 0.0001 ETH locks only once all three signers'' accounts have real code. At block 26,438,999 all
    three have no code, safe mode is off and no send has ever succeeded. The refuter agreed with every part. Stays
    a candidate: bytecode evidence only.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: sendMultiSig/sendMultiSigToken gate caller via isSigner, verifyMultiSig needs a 2nd signer's ecrecover (0x8b9, zeroed output); runtime never writes slot 0; 3 codeless signers"
  claims: "5c87993fd982a92005e471714e338a88eab0759065b7b93151698f1bacf247df"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a different signer's ECDSA signature recovers. A signer with real code can still call but no longer sign; an EIP-7702 delegation keeps working. Never used to pay, it holds 0.0001 ETH, locked once all three have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xb5e9efc2d4bb08c0d45a0506a0b7093981caa526#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. The dispatcher has nine functions: sendMultiSig(address,uint256,bytes,uint256,uint256,bytes[]), sendMultiSigToken, signers, isSigner, getNextSequenceId, createForwarder, flushForwarderTokens, safeMode, activateSafeMode; the fallback only logs deposits. Both send functions first require isSigner(msg.sender) (a loop over the signers array in slot 0), then call verifyMultiSig: it recovers the 65-byte signature through a CALL to precompile 1 that forwards all remaining gas, reads the output from a slot zeroed beforehand (so an empty answer under EIP-8151 reads as address 0), requires the recovered address to be a signer and to differ from msg.sender, checks the expiry and safe mode, and stores the sequence id. Only then does it send ETH (call with value) or tokens (transfer). Slot 0 holds three signers, all accounts with no code; storage writes in the runtime go only to slot 1 (safe mode) and the sequence-id window, so nothing replaces a signer, and the code has no delegatecall. A signer with real code still passes the caller check, but its signature recovers to nothing; as long as one signer keeps a key that recovers, two signers can still pay out. getNextSequenceId is 1, so no signed send has ever succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 forwards GAS, so nothing breaks under the change with nobody migrating.
- Ruled out: a function that replaces signers or upgrades the code: the dispatcher lists nine functions and none does; the tool read no proxy slots and no delegatecall.
- Ruled out: forwarders holding funds for this wallet: the wallet's nonce is 1, so it has created no contract.
- Ruled out: implementation code used only by proxies: this address keeps its own three signers in storage and holds its own ETH; it is a wallet used at its own address.
- Ruled out: safe mode: it is off, so payments may go to any address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
