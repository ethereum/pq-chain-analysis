---
id: contract-cd425cd9-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose this relayed USDC bridge intent
status: candidate
severity: INFORMATIONAL
justification: It holds no USDC and users can still bridge directly, so moving to real code only ends this signed
  shortcut.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  code: decompiled
  code_url: code/0xcef72bc1643c5e5cef9ceeaf95954b91ab78d375da6ac221133de92a8b4ab69e.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x2de915366834fff7bd482ce28b908841979d335e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Bridge USDC by calling the token messenger directly once your account takes real code; signed intents here
  stop counting.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x60015afa156107b8575f516001600160a01b0316801561082c5787036107e757'
  says: one static call to the recovery precompile with all remaining gas; a zero result or a result unequal to
    the named user reverts
  for:
  - action
  - evidence-1
  - what
- id: intent-string
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x496e76616c696420696e74656e74207369676e6174757265'
  says: the code carries the revert reason 'Invalid intent signature'
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 interface to ask a user whose account has code
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x20c13b0b'
  absent: true
  says: no legacy ERC-1271 selector either
  for:
  - what
- id: permit
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x63d505accf60e01b'
  says: the code calls permit on USDC for the user
  for:
  - what
  - whose
- id: pull
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x6323b872dd60e01b'
  says: the code pulls the user's USDC with transferFrom
  for:
  - what
  - whose
- id: burn
  bytecode: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  has: '0x634701287760e11b'
  says: the code calls depositForBurn (0x8e0250ee, built as 0x47012877 shifted left by one bit) on the token messenger
  for:
  - what
- id: tm-call
  call: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  fn: tokenMessenger()(address)
  is: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  says: the token messenger this contract bridges through
  for:
  - evidence-3
  - what
- id: tm-impl
  storage: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000555e272506c06e7e559d57418563742afe363ec8'
  says: the token messenger runs the TokenMessengerV2 implementation at 0x555e2725
  for:
  - action
  - evidence-3
  - justification
- id: tm-direct
  source: '0x555e272506c06e7e559d57418563742afe363ec8'
  file: src/v2/TokenMessengerV2.sol
  line: 316
  has: _depositAndBurn(_burnToken, msg.sender, _amount);
  says: a direct depositForBurn burns the caller's own tokens, with no signature
  for:
  - action
  - evidence-3
  - justification
- id: bridge-tx
  tx: '0xfcafae3079d3cc891b23440edaa82fb80a0bb43527a98cbff0245a886a19be86'
  to: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  ok: true
  says: a relayed bridge through this contract succeeded in November 2026
  for:
  - evidence-2
  - what
- id: user-nonce
  nonce: '0xc64e2b862ca204708f7c207ee55b72b1eb214860'
  is: 0
  says: the user named in that bridge has never sent a transaction itself, so a relayer sent it
  for:
  - evidence-2
  - what
- id: user-code
  code: '0xc64e2b862ca204708f7c207ee55b72b1eb214860'
  is: empty
  says: that user's account has no code at the block
  for:
  - evidence-2
- id: user-nonces
  call: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  fn: nonces(address)(uint256)
  args:
  - '0xc64e2b862ca204708f7c207ee55b72b1eb214860'
  is: 13
  says: the contract keeps an intent nonce per user, and this user's stands at 13
  for:
  - what
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  is: 0
  says: the contract holds no USDC at the block
  for:
  - justification
  - whose
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - justification
- id: owner
  call: '0xcd425cd9d60c569699ec6d7943fbf4589ba23a21'
  fn: owner()(address)
  is: '0x2de915366834fff7bd482ce28b908841979d335e'
  says: the account that can change the fee recipient and destination caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd425cd9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified relayed USDC bridge: it recovers the user''s ECDSA signature, uses the user''s USDC permit,
    pulls the USDC and calls depositForBurn; it holds nothing. The user can bridge directly through the token messenger,
    so this is a lost signed shortcut, not entry by own signature only: moved to PQ-19, INFORMATIONAL (from the
    study''s LOW). Refuter agreed. Candidate on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "74a241a88d94fb38a68c0f7899f22d4995c6e7106beebfe750ec5e9ef678c090"
related: []
---

## What happens

A relayer submits a user's signed intent and USDC permit; the contract pulls the USDC and burns it to bridge it. The intent counts only if its ECDSA signature recovers to the user named in the call, so a user whose account takes real code loses this path.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xcd425cd9d60c569699ec6d7943fbf4589ba23a21#code) recovers the intent's signer in one all-gas call and reverts with "Invalid intent signature" on a mismatch.
- [A November 2026 bridge](https://etherscan.io/tx/0xfcafae3079d3cc891b23440edaa82fb80a0bb43527a98cbff0245a886a19be86) was sent by a relayer for a user whose own account has never sent a transaction.
- The [token messenger](https://etherscan.io/address/0x28b5a0e9c621a5badaa536219b3a228c8168cf5d#code) it calls burns the caller's own USDC when called directly.

## Reviewer notes

### Mechanism

Read from the disassembly of the unverified 3,596-byte runtime, with the decompilation as a lead. The relayed function (selector 0xb1f5b084) takes a user, a permit amount, a bridge amount, a destination domain, a mint recipient, a fee, a deadline, permit (v, r, s), a nonce and a 65-byte intent signature. It checks the amounts, the fee cap, the deadline and the stored nonce of the user, builds an EIP-712 hash, and static-calls the recovery precompile with all remaining gas. A zero result reverts 'Invalid signature'; a result other than the user reverts 'Invalid intent signature'; then the user's nonce (nonces(address), slot 3) is raised. It then calls USDC permit for the user, transferFrom from the user, approves the token messenger, and calls its depositForBurn (0x8e0250ee) with the owner-set destination caller, then sends the fee to the stored fee recipient. The caller is not checked, so any relayer can submit. Under EIP-8151 the precompile returns nothing for a user whose account has real code, so the intent fails. The token messenger's depositForBurn burns msg.sender's own tokens, so such a user can still bridge directly. The owner (an account without code) can only change the fee recipient and the destination caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a user with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: A fixed gas amount on the recovery: the static call forwards all remaining gas (GAS before STATICCALL), and the dossier's replay under EIP-8151 alone passes.
- Ruled out: Funds locked for a user: the contract holds no USDC and no ETH at the block; it moves USDC from the user's wallet in the same call.
- Ruled out: An entry or registration (the row's old claim): the signature authorises a one-off bridge of the user's own USDC, not joining anything; the same act is open by a direct call to the token messenger, so this is a lost signed shortcut.
- Ruled out: Citing the replay with code at the signer: the same transaction also checks the user's USDC permit signature, so a revert there cannot be tied to this contract's check alone; evidence stays at bytecode.

### Questions

- The dossier's replay with an EIP-7702 delegation at the signer also reverts; whether this comes from USDC's permit check or from this contract's own path is not settled, so the card says nothing about delegated accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
