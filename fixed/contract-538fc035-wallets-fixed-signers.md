---
id: contract-538fc035-wallets-fixed-signers
format: 2
title: BitGo-style wallet clone locks its ETH if all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A migrated signer still approves by calling directly; funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  code: decompiled
  code_url: code/0x36601edc19bf2bf6090c07d715a097a7526356289d4d4fabd01efc6ee0151b5d.sol
  copies: 26
  family: 70d8c7aa488ff524c8d5d3cfe32c2072
value:
  usd: 978
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have a signer move the wallet's ETH to a wallet with changeable signers before all three signer accounts
  take real code.
evidence_level: bytecode
checks:
- id: deleg
  bytecode: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  has: 366000803760206000366000739957e95eb9b421483c608c8291e34524d344201e60325a03f41560015760206000f3
  says: the proxy's entire runtime code forwards every call via delegatecall to 0x9957e95eb9b421483c608c8291e34524d344201e,
    a literal in the code
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0x9957e95eb9b421483c608c8291e34524d344201e'
  has: 606060405236156100a2576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101435780632079fb9a146101f6578063391252151461025657806345550a511461032d5780637df73e27146103d45780638a45680314610422578063a0b7967b146104a1578063a68a76cc146104c7578063abe3219c14610519578063fc0f392d14610543575b
  says: the implementation's dispatcher lists ten functions; none is a signer setter
  for:
  - action
- id: onlysigner
  bytecode: '0x9957e95eb9b421483c608c8291e34524d344201e'
  has: '6000600060006105643361'
  says: sendMultiSig jumps with the caller's address into the isSigner subroutine before anything else
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x9957e95eb9b421483c608c8291e34524d344201e'
  has: 602060405160208103908084039060008661646e5a03f11515610c3f57fe5b5050602060405103519350
  says: the second signature is recovered by a call to the ecrecover precompile (address 1)
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x9957e95eb9b421483c608c8291e34524d344201e'
  has: 610d4182610eea565b50610d4b84610c54565b1515610d575760006000fd5b3373ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff161415610d915760006000fd5b600190505b949350505050565b
  says: the recovered signer must also be a signer and must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x9957e95eb9b421483c608c8291e34524d344201e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: no1271b
  selector: '0x9957e95eb9b421483c608c8291e34524d344201e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: signers0
  call: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x21688102ad3046f2f13e7a3b7c74a5a7991858a0'
  says: the first of three fixed signers
  for:
  - action
  - justification
  - what
  - whose
- id: signers1
  call: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xa26ab4e15aec10a52478955331443f6321d2ea14'
  says: the second of three fixed signers
  for:
  - action
  - justification
  - what
- id: signers2
  call: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x6b043e9061a5cb380e589399f3e19e96fea5df18'
  says: the third of three fixed signers
  for:
  - action
  - justification
  - what
- id: signers3
  call: '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: 'there is no fourth signer: the wallet has three'
  for:
  - justification
- id: c0
  code: '0x21688102ad3046f2f13e7a3b7c74a5a7991858a0'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c1
  code: '0xa26ab4e15aec10a52478955331443f6321d2ea14'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: c2
  code: '0x6b043e9061a5cb380e589399f3e19e96fea5df18'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x538fc0351b2f522feb0ef9d7478558940a52fdd5'
  is: '542000000000000000'
  says: the wallet holds 0.542 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-538fc035, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: 'agree: The author''s dispatch check undercounts the dispatcher by one: the implementation has ten selectors,
    not nine (an unnamed 8a456803 alongside the nine listed). It does not change the finding: this extra selector
    is gated by the same onlysigner/ecrecover/notself logic as sendMultiSig and does not touch the signers array,
    so ''none is a signer setter'' still holds. (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Re-rated HIGH to INFORMATIONAL, PQ-17 (first settled as PQ-19; the reader converted it before filing
    after the PR #36 verifier rejected PQ-19 for this family twice: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 excludes). Refuter agreed with the mechanism.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three signers lose; a signer sends sendMultiSig itself (check onlysigner: the caller's address goes to isSigner, a plain comparison) after calling the second signer's wallet, which vouches for the one signature recovered (checks ecrec, notself); the forwarder (code/0x36601edc19bf2bf6090c07d715a097a7526356289d4d4fabd01efc6ee0151b5d.sol:19) delegates every call to the fixed implementation."
related: []
---

## What happens

This proxy forwards calls to a fixed BitGo-style wallet holding 0.542 ETH, paid out when one of three signers calls directly and a second signs with ECDSA. A migrated signer still calls directly; funds lock only once all three signers take real code. A 7702 delegation still works.

## Evidence

- [The proxy's code](https://etherscan.io/address/0x538fc0351b2f522feb0ef9d7478558940a52fdd5#code) delegatecalls a fixed implementation that requires isSigner(msg.sender) and recovers a second signer with ecrecover.

## Reviewer notes

### Mechanism

The 47-byte runtime at this address (unverified) delegatecalls a fixed address, 0x9957e95e..., embedded as a literal in its code (not a storage slot): a constant-delegate clone, so its own storage holds the wallet's state. That implementation's dispatcher (unverified, read from the disassembly) lists ten functions: sendMultiSigToken, signers(uint256), sendMultiSig, recoverAddressFromSignature, isSigner, a selector taking (address,address,uint256,uint256), getNextSequenceId, createForwarder, safeMode, activateSafeMode; none sets or replaces a signer. sendMultiSig and sendMultiSigToken each first jump to a shared internal routine that requires isSigner(msg.sender) (an array scan over the 3 signers written by the clone's own creation code), then recover a second signature with the ecrecover precompile, require the recovered address to also be a signer, and require it to differ from msg.sender. Under EIP-8151 a signer whose account takes real code can no longer be recovered as the second signature, but it can still call sendMultiSig itself as msg.sender (isSigner reads the caller's address, not a recovered one) paired with another unmigrated signer's signature. Only once all three signers' accounts take real code does no such pair remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: Same act by direct call alone: a transaction still needs a second signer's ECDSA signature; the recovered signer must differ from the caller.
- Ruled out: An ERC-1271 path: neither ERC-1271 selector appears in the implementation's code.
- Ruled out: A replaceable signer set: the dispatcher's ten functions include no setter; the signers are written only by the clone's own creation transaction.
- Ruled out: The other 25 addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
