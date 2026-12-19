---
id: contract-9543eff0-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks its funds only once all three signers take real code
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
  address: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  code: decompiled
  code_url: code/0xe425283a2f538b36f20c4c28c5c364adad1b6f019cd5b622f382e206f9326720.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  has: 630dcd7a6c81146101175780632079fb9a146101935780632da03409146101c757806339125215146101ee5780637df73e27146102a2578063a0b7967b146102d7578063a68a76cc146102fe578063abe3219c14610313578063fc0f392d14610328575b
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  has: 61054d336107b6565b15156105585760
  says: the payout path passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  has: 60019360a0808501949193601f19840193928390039091019190865af115
  says: the second signature is recovered by a call to precompile 1 forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  bytecode: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  has: 610936816107b6565b1515610941
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  has: 600160a060020a03811633141561095757600080fd
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xbc17029c2fdac6176ff42090914980a07a396d57'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xb79ff94b53a4dc526095b2c12d2157d4bf61f9d0'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x420493d79fb6bfc1e7d6de4654f1ad5f35063375'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xbc17029c2fdac6176ff42090914980a07a396d57'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0xb79ff94b53a4dc526095b2c12d2157d4bf61f9d0'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x420493d79fb6bfc1e7d6de4654f1ad5f35063375'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safe
  call: '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9543eff02a75b13734ac23d198c2e7f16c946016'
  is: '4717600000000000'
  says: the wallet holds 0.0047176 ETH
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
- who: r-9543eff0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2017 BitGo-style wallet (0.0047 ETH): exactly three distinct signers with no code;
    a payout needs one signer to call and a different signer''s ECDSA signature; nothing replaces a signer. Re-rated
    HIGH to INFORMATIONAL, PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0047 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x9543eff02a75b13734ac23d198c2e7f16c946016#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array at slot 0, with forwarder creation 0xa68a76cc and flushForwarderTokens 0x2da03409), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) pass msg.sender to the isSigner routine (0x07b6) and revert otherwise; the shared verify routine recovers the second signature by a CALL to precompile 1 forwarding all remaining gas, requires the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses at the block; signers(3) reverts. The SSTOREs in the runtime write the safe-mode flag, the recent sequence ids and (inside the forwarder's creation code) the forwarder's parent; none writes the signers array. Safe mode is off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no function in the dispatcher writes the signers array.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
