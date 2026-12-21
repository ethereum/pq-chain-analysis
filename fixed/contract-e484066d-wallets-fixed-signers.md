---
id: contract-e484066d-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks ETH only once all three signers take real code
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
  address: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  code: bytecode
  code_url: https://etherscan.io/address/0xe484066dea51dad28c3ac5864a3c949b73ae1d9e#code
  copies: 2
  family: 429b4ed429e1ff148f40af2d2e7f3c4f
  upgradeable: 'no'
value:
  usd: 668
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 608060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c357
  says: the dispatcher lists nine functions; none sets signers
  for:
  - action
  - what
- id: callergate
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 8061092133610ce2565b151561099557604051
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ether
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 80807f4554484552000000000000000000000000000000000000000000000000000000
  says: the gated routine hashes an ETHER operation, so it is sendMultiSig's body
  for:
  - what
- id: ecrec
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 60206040516020810390808403906000865af115801561128a57
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - evidence-1
  - what
- id: issigner
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 5b61104681610ce2565b15156110ba57
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561115c57
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: fixedsigners
  storage: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xc0d716304f1afa74eeb323b35d287ed819be1433'
  says: signer 0 at the block
  for:
  - action
- id: s1
  call: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x1d36332fbdff2392707369b85958adce383006d8'
  says: signer 1 at the block
  for:
  - action
- id: s2
  call: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x4b1593b6f97b9bda6e796a60d64e1a3990c3146a'
  says: signer 2 at the block
  for:
  - action
- id: s3
  call: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xc0d716304f1afa74eeb323b35d287ed819be1433'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
- id: c1
  code: '0x1d36332fbdff2392707369b85958adce383006d8'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
- id: c2
  code: '0x4b1593b6f97b9bda6e796a60d64e1a3990c3146a'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
- id: payout
  tx: '0x5a7b89cc1a18831df94ce7312177c7bed0cbbb666116915fa8d54c258317c0d6'
  to: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  ok: true
  says: a signed sendMultiSig on this wallet succeeded
  for:
  - evidence-2
- id: safemode
  call: '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe484066dea51dad28c3ac5864a3c949b73ae1d9e'
  is: '370355039880000000'
  says: the wallet holds 0.370 ETH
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
- who: r-e484066d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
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
  note: "fixed: the fixed signers lose; one signer sends sendMultiSig itself (CALLER passed to isSigner, card check callergate; disassembly 0x915-0x927) and the second signer's wallet vouches for its signature in that transaction (card checks ecrec, issigner, notself); the payout is a full-gas CALL to the signed toAddress (GAS CALL at 0xb10), not a 2,300-gas stipend."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.370 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe484066dea51dad28c3ac5864a3c949b73ae1d9e#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x5a7b89cc1a18831df94ce7312177c7bed0cbbb666116915fa8d54c258317c0d6) succeeded; the three signers hold no code at the block.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array in slot 0, safeMode flag in slot 1), read from the disassembly; revert reasons are short codes (E0502 and so on). The dispatcher has nine functions; none writes the signers. sendMultiSig (selector 0x39125215, body at 0x0915) first calls the isSigner routine (0x0ce2) on msg.sender and reverts otherwise, then hashes the ETHER operation and calls verifyMultiSig (0x0f1a). That routine recovers the second signature by a CALL to precompile 1 forwarding all remaining gas (0x1214-0x1279), checks safe mode and expiry, inserts the sequence id, requires the recovered address to pass isSigner (0x103e) and to differ from msg.sender (0x10bb). sendMultiSigToken (0x0dcd7a6c) has the same shape with an ERC20 operation hash. Under EIP-8151 a signer whose account takes real code no longer recovers, but it can still be the caller, with another signer's ECDSA signature as the second; only when all three signers have real code does no valid pair remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): a signer with real code can still be the caller, but every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector appears in the runtime code.
- Ruled out: a way to replace a signer or upgrade: the dispatcher's nine selectors include no signer setter; slot 0 (signers length) is 3 and signers(3) reverts; not a proxy.
- Ruled out: breaks by itself: the recovery forwards all remaining gas, no fixed amount; the dossier lists no replays for this code.
- Ruled out: signers already with code: all three signer accounts are empty at the block.
- Ruled out: the other address running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
