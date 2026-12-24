---
id: contract-08c6a398-fixed-signer
format: 2
title: Payment claims stop if the fixed signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose their payment and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  code: decompiled
  code_url: code/0xf676f4d2b8919d039e6b003c28c35030a5907fe082aa2079b3af7c5d21b105ae.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xfedf5753070db18a33f9500ed55a9bc2457ec92d'
value:
  usd: 1673
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signing key 0x1b57…6fb2 out of real code while claims are wanted (an EIP-7702 delegation keeps working);
  no function can replace it.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  has: 63ffffffff1680632e1a7d4d1461006f57806341c0e1b51461009c5780638da5cb5b146100b3578063a90ae8871461010a578063f2fde38b14610187575b005b
  says: 'the dispatcher lists five functions: withdraw, kill, owner, the claim a90ae887 and transferOwnership'
  for:
  - action
  - what
- id: signer
  bytecode: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  has: 731b5722b86f72293b3d4baf81fcdb9f4342846fb2
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signernonce
  nonce: '0x1b5722b86f72293b3d4baf81fcdb9f4342846fb2'
  is: 81
  says: the signing key is a live account
  for:
  - action
- id: owner
  storage: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  slot: '0x0'
  is: '0x000000000000000000000000fedf5753070db18a33f9500ed55a9bc2457ec92d'
  says: the owner is 0xfedf…c92d
  for:
  - justification
  - whose
- id: ownerwd
  call: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000cdcfd5c19e3f5aa'
  from: '0xfedf5753070db18a33f9500ed55a9bc2457ec92d'
  is: 0x
  says: the owner withdraws the whole balance without a signature
  for:
  - justification
  - what
  - whose
- id: notowner
  call: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000cdcfd5c19e3f5aa'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot withdraw
  for:
  - notes
- id: kill
  call: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  data: '0x41c0e1b5'
  from: '0xfedf5753070db18a33f9500ed55a9bc2457ec92d'
  is: 0x
  says: the owner can call kill
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  is: '926894195344668074'
  says: the contract holds 0.93 ETH
  for:
  - what
  - whose
- id: no1271
  selector: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: no1271b
  selector: '0x08c6a3980dcd913aecb6963c7f93e9937fb7853d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: "who-sends"
  tx: "0x37e02a2d3fcd66f9b0bef50cbf6c75d68c6019bf1136442ced61469d54a2fa0f"
  to: "0x08c6a3980dcd913aecb6963c7f93e9937fb7853d"
  ok: true
  says: "a claimant, not the signer, sent this claim, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-08c6a398, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: claimPayment pays ETH on a constant signer''s signature; the owner
    withdraws the 0.93 ETH, or self-destructs, without a signature: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants send the key's signature and lose the payment; the key is a constant; a claimant sent the cited claim; they cannot make the key vouch"
  claims: "c48d70b6210d9e527026d1a2404a58d7a5c335728d56852127e6bf0a7f1be41b"
related: []
---

## What happens

This contract pays ETH to a caller who shows an ECDSA signature from a key fixed in its code. If that key's account takes real code, claimants lose the payment and cannot make it vouch; an EIP-7702 delegation keeps working. The owner can still withdraw the 0.93 ETH.

## Evidence

- [The contract's code](https://etherscan.io/address/0x08c6a3980dcd913aecb6963c7f93e9937fb7853d#code) compares the recovered address with the constant 0x1b57…6fb2.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and the decompiler. The dispatcher lists five functions: withdraw(uint256) 0x2e1a7d4d and kill 0x41c0e1b5 (owner only), owner(), a90ae887 (claim) and transferOwnership. The claim function checks the ETH balance and a per-sender nonce, recovers a 65-byte signature with ecrecover and requires the result to equal the constant 0x1b5722b86f72293b3d4baf81fcdb9f4342846fb2, then marks the nonce and sends the amount to the caller. The owner (slot 0, a live account with 220 transactions) withdraws any amount or calls kill without a signature. The signer constant has no setter: it is in the code. Last claims were around block 5.8M; nobody called the contract in the 90 days to the block. Amended text: claimants send the key's signature and lose their payment when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a signed voucher the claimant holds that the operator cannot take back: the owner withdraws the whole balance without a signature (call from the owner succeeds, from another address reverts), so it is a notice, not a rated finding.
- Ruled out: a direct path for the signer: the claim compares only the recovered address with the constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
