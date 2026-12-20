---
id: contract-4b8e492b-wallets-fixed-signers
format: 2
title: Wallet with two fixed owners locks its ETH once both move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  code: decompiled
  code_url: code/0xdecd78eb64416e8c89e2929b7be440cc3c30e9ca99fe37fb7ba9e5d759746534.sol
  copies: 1
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before both owners take real code, have one owner sign and the executor send the ETH to an account that
  accepts a 2,300-gas transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 60806040526004361061004a5760003560e01c8063025e7c271461004c57806342cde4e814610092578063affed0e0146100b9578063c34c08e5146100ce578063f12d394f146100e3575b
  says: 'the dispatcher lists five functions: owners, threshold, nonce, executor, execute'
  for:
  - what
- id: execchk
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 6004546001600160a01b031633146102f4
  says: execute requires msg.sender to equal the stored executor (slot 4)
  for:
  - action
  - what
- id: ecrec
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 602081039080840390855afa15801561
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 6001600160a01b03811660009081526002602052604090205460ff16155b15
  says: each recovered address must be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one owner signature is needed
  for:
  - action
  - justification
  - what
- id: o2
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the owner array holds two owners
  for:
  - justification
  - what
- id: o0
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x8ab8b1fdca78692080017768e38361e8beba57e9ba1272108dbb163f6bbb178f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0ae5c01e5ef595906416038089471066667fde2b is a stored owner
  for:
  - action
  - justification
  - what
- id: o1
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x2286d9862933e535cff4b81123a141e0394c951bea9153dd8e7c0df3b2ddeecf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x4e94ea3e321a1191bcb3da144bfed9469a1fb852 is a stored owner
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x0ae5c01e5ef595906416038089471066667fde2b'
  is: empty
  says: owner 0 has no code
  for:
  - justification
- id: c1
  code: '0x4e94ea3e321a1191bcb3da144bfed9469a1fb852'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: exec
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x4'
  is: '0x000000000000000000000000e70df3d93410c662014bda80706f48fe714b76b4'
  says: the executor is 0xe70df3d93410c662014bda80706f48fe714b76b4
  for:
  - action
  - what
- id: execcode
  code: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  is: empty
  says: the executor is an account without code
  for:
  - action
- id: execnonce
  nonce: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  is: 584
  says: the executor key has sent 584 transactions
  for:
  - action
- id: nonce
  storage: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no payout has run from this wallet
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  is: '30000000000000000'
  says: the wallet holds 0.03 ETH
  for:
  - what
- id: no1271a
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: xfer2300
  bytecode: '0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8'
  has: 87156108fc02918891818181858888f1
  says: 'the payout CALL gets gas iszero(value)*2300 and no calldata: a 2,300-gas transfer to the destination the signed request names'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4b8e492b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: execute pays only via a 2,300-gas transfer (gas iszero(value)*0x8fc, no calldata); a
    Safe-style wallet cannot receive it, so the card should say to send the ETH to an account that accepts a plain
    2,300-gas transfer (an EOA or a wallet whose receive fits it), and mention the stipend (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified executor wallet (one of a family sharing two owners and a live executor): the fixed
    executor pays out with one ECDSA signature from either of two stored owners (threshold 1); no setter, no ERC-1271;
    the payout is a 2,300-gas transfer. Locks once both owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17.
    A refuter showed the action''s destination must accept a 2,300-gas transfer; the reader corrected the action
    with a bytecode check.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the signing owner names the destination and amount in the signed request (the decompiled execute pays payable(arg3) the signed arg4), so the owners direct the payout to an account that takes the stipend; the fixed executor only relays the owners'' signed request, and the signing owner''s account vouches for its signature in the same transaction once called first'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by the re-run checks plus the disassembly: the signed hash is keccak256(0x19 0x00 || address(this) || destination || value || extraData || nonce), so the signing owner names the payout destination and amount; the 2,300-gas push goes where the signers name it (rules.md PQ-17: such a payout does not lock), the loser is the signer whose account vouches, and both owners are still empty accounts, so the card is on its way to fixed/."
  claims: "43daf203e211270c3fcf029faa9ca61a792dafa6c40a0162182f4836253a776a"
related: []
---

## What happens

This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.03 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8#code) recovers each signature with ecrecover and requires a stored owner.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-like code, read from the disassembly and decompiler. Five functions: owners(uint256), threshold(), nonce(), executor(), execute (0xf12d394f). execute requires msg.sender to equal the stored executor (slot 4), the signature arrays to have threshold (slot 1, value 1) entries, then recovers each with the precompile (all remaining gas) and requires each address to exceed the previous one and be flagged in isOwner (slot 2). It then increments the nonce (slot 0, the only SSTORE) and pays. The owner array (slot 3) holds two owners, both flagged and both empty accounts; no function writes owners, threshold or executor. With threshold 1, the wallet keeps working while either owner has no real code; both must take real code before the ETH locks. Nonce 0: never used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: execute accepts only the stored executor, and it never replaces a signature.
- Ruled out: a way to replace owners, threshold or executor: five functions, and the only storage write is the nonce increment; the DELEGATECALL and SELFDESTRUCT bytes sit in the metadata after byte 1480 (0x4b8e code).
- Ruled out: owners already with code: both owners are empty accounts at the block.
- Ruled out: the other address running this code and the sibling wallet with the same owners and executor: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: moved under the owners' option-B ruling (#3455): the 2,300-gas push goes to a destination the signing owner names in the signed request, so the holders direct it to an account that accepts the stipend; the fixed executor relays but does not choose the destination.