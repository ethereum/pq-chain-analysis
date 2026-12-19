---
id: contract-1b52aa3d-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks only once all three signers take real code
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
  address: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x1b52aa3d1adf142eec20e022d6e3629ae23472af#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move any funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  has: 630dcd7a6c81146101175780632079fb9a146101935780632da03409146101c757806339125215146101ee5780637df73e27146102a2578063a0b7967b146102d7578063a68a76cc146102fe578063abe3219c14610313578063fc0f392d1461032857
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - action
  - justification
  - what
- id: callergate
  bytecode: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  has: 60008061054d336107b6565b151561055857
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: callergate2
  bytecode: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  has: 600080610349336107b6565b151561035457
  says: sendMultiSigToken passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - what
- id: verify
  bytecode: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  has: 610936816107b6565b151561094157600080fd5b600160a060020a03811633141561095757
  says: the recovered address must pass isSigner and differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  has: 60019360a0808501949193601f19840193928390039091019190865af115
  says: the signature is recovered by a call to precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xecaaa74d23827f6207b9a997f01a5bd6b991ebac'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x808e24fef36b1b5427b3fca9694111da8ea23f8b'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x818708b34f2a09a5308c16acda326c6624d0f7b4'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - justification
  - what
- id: c0
  code: '0xecaaa74d23827f6207b9a997f01a5bd6b991ebac'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0x808e24fef36b1b5427b3fca9694111da8ea23f8b'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x818708b34f2a09a5308c16acda326c6624d0f7b4'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: seq
  call: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  fn: getNextSequenceId()(uint256)
  is: '1'
  says: no sequence id was ever used, so the wallet never paid out
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: nonce
  nonce: '0x1b52aa3d1adf142eec20e022d6e3629ae23472af'
  is: 1
  says: the wallet never created a forwarder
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
- who: r-1b52aa3d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2017 BitGo WalletSimple-style wallet (bytecode): three fixed signers, no setter or
    upgrade (the DELEGATECALL bytes are in the embedded forwarder''s metadata), the caller must be a signer and
    a different signer approves by ECDSA recovered with all gas, no ERC-1271. Locks only once all three signers
    have real code: migration notice PQ-17 INFORMATIONAL, re-rated from HIGH. No ETH, never paid out, no forwarder.
    Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: caller signer plus different ECDSA co-signer recovered with all gas, fixed signers, no setter or upgrade"
  claims: "53acdde19cd5f8599429594f8d2eef5d1eb07e4ab82e5fa0ee4b726fa3ede549"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the header changed since the last accepted check: name WalletSimple and code verified, both now read by the tool from Blockscout's verified source. Every check passes on the node: the caller must be a signer, a second different signer is recovered with ecrecover, no signer setter, upgrade or ERC-1271 path, three signers without code. The claims stand as a migration notice."
  claims: "c11b6bb1ce3601de49b28f5e3f241a3ce514599566ffafe5964c91c8816a9946"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

It pays out when one of its three fixed signers calls and another signer's ECDSA signature approves. A signer with real code can still call but its signature stops recovering; an EIP-7702 delegation keeps working. It holds no ETH and never paid out; funds lock when all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1b52aa3d1adf142eec20e022d6e3629ae23472af#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

WalletSimple code (its source was verified on Blockscout after this reading) in the 2017 BitGo layout (signers array at slot 0, safeMode at slot 1, ten recent sequence ids at slots 2 to 11), read from the disassembly. sendMultiSigToken (0x0dcd7a6c) and sendMultiSig (0x39125215) first pass msg.sender to the isSigner routine (0x07b6) and revert otherwise, then call verifyMultiSig (0x08e5): it recovers the 65-byte signature by a CALL to precompile 1 forwarding all remaining gas, enforces safe mode and expiry, inserts the sequence id, requires the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses; signers(3) reverts. The only SSTOREs write safeMode (activateSafeMode) and the sequence ids; the dispatcher has no function that writes the signers array, no upgrade and no delegatecall (the DELEGATECALL bytes sit in the metadata of the embedded forwarder code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no signer setter in the dispatcher; the only SSTOREs write safe mode and sequence ids.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; the ETH payout call also forwards all gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.
- Ruled out: forwarders holding funds for it: the wallet's nonce is 1, so it never created a forwarder.
- Ruled out: whose money: the wallet holds nothing at the block and the signers' holders are not known, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: name and code updated: the source is now verified; the reading from the disassembly stands.
