---
id: contract-f738a52a-wallets-fixed-signers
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
  address: '0xf738a52a5835caa35351996d45046354271c0eb6'
  code: bytecode
  code_url: https://etherscan.io/address/0xf738a52a5835caa35351996d45046354271c0eb6#code
  copies: 163
  family: df387e1450d9b2be8b7dbd4df4f7f081
  upgradeable: 'no'
value:
  usd: 48
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 606060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101e95780632da034091461024c57806339125215146102a45780637df73e271461037e578063a0b7967b146103cf578063a68a76cc146103f8578063abe3219c1461044d578063fc0f392d1461047a57
  says: the dispatcher lists nine functions; none sets signers
  for:
  - action
  - what
- id: callergate
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 60008061077f33610a72565b151561078a57600080fd
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ether
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 80807f4554484552000000000000000000000000000000000000000000000000000000
  says: the gated routine hashes an ETHER operation, so it is sendMultiSig's body
  for:
  - what
- id: ecrec
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 2060405160208103908084039060008661646e5a03f11515610ffe57600080fd
  says: the second signature is recovered by a call forwarding all gas but a fixed reserve
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - evidence-1
  - what
- id: issigner
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 610eee81610a72565b1515610ef957600080fd5b
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xf738a52a5835caa35351996d45046354271c0eb6'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610f3257
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: fixedsigners
  storage: '0xf738a52a5835caa35351996d45046354271c0eb6'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  says: signer 0 at the block
  for:
  - action
- id: s1
  call: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xca5268c4336e9cce8389bba785698a48db564256'
  says: signer 1 at the block
  for:
  - action
- id: s2
  call: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xfe22566eaee332edf9f1de7592ad80fb90788694'
  says: signer 2 at the block
  for:
  - action
- id: s3
  call: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0xca5268c4336e9cce8389bba785698a48db564256'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0xfe22566eaee332edf9f1de7592ad80fb90788694'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safemode
  call: '0xf738a52a5835caa35351996d45046354271c0eb6'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf738a52a5835caa35351996d45046354271c0eb6'
  is: '26400000000000000'
  says: the wallet holds 0.0264 ETH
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
- who: r-f738a52a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2017 BitGo-style wallet (0.0264 ETH): a signer calls and a different signer''s ECDSA
    signature is recovered; three fixed signers, none with code. Re-rated HIGH to INFORMATIONAL, PQ-17: locks only
    once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0264 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xf738a52a5835caa35351996d45046354271c0eb6#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array in slot 0, safeMode in slot 1), read from the disassembly. The dispatcher has nine functions; none writes the signers. sendMultiSig (0x39125215, body at 0x0774) first passes msg.sender to the isSigner routine (0x0a72) and reverts otherwise, then hashes the ETHER operation and verifies the second signature: it recovers it by a CALL to precompile 1 forwarding all gas but 0x646e (0x0fef-0x0ff4), requires the recovered address to pass isSigner (0x0ee6) and to differ from msg.sender (0x0efa). sendMultiSigToken (0x0dcd7a6c) has the same shape. Three signers, all accounts without code at the block; signers(3) reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 163 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector appears in the runtime code.
- Ruled out: a way to replace a signer or upgrade: the dispatcher's nine selectors include no signer setter; slot 0 (signers length) is 3 and signers(3) reverts; not a proxy.
- Ruled out: breaks by itself: the recovery forwards all remaining gas less 0x646e, no fixed amount; the dossier lists no replays for this code.
- Ruled out: signers already with code: all three signer accounts are empty at the block.
- Ruled out: no successful payout cited: the dossier's example transaction 0xea0493d7… to this wallet failed; the wallet has no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
