---
id: contract-64c41b09-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this unverified logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x64c41b097989fab34ddb240cc86005d482e50043"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x108fc03d51cd0b85ada676a914b83834bf77edb4#code
  proxy_of:
  copies: 1
  family: '0x84c54c2a59dd68a0bd9feed940a3014fe6f11ad64a672247905c573a6e16d266'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0x64c41b097989fab34ddb240cc86005d482e50043'
  is: 'delegation'
  target: '0x108fc03d51cd0b85ada676a914b83834bf77edb4'
  says: 'the account''s code is an EIP-7702 delegation to 0x108fc03d51cd0b85ada676a914b83834bf77edb4'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x64c41b097989fab34ddb240cc86005d482e50043'
  is: 22
  says: 'the account''s nonce is 22'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x64c41b097989fab34ddb240cc86005d482e50043']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x23ccacad7ded726677097ceadde584251af4a4b665f2997aec0ebeb0702aff00'
  to: '0x64c41b097989fab34ddb240cc86005d482e50043'
  ok: true
  says: 'a relayer''s call of the signed path 0xb41f55f5 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x108fc03d51cd0b85ada676a914b83834bf77edb4'
  has: 'b41f55f5'
  says: 'the delegate dispatches the signed path 0xb41f55f5'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0x108fc03d51cd0b85ada676a914b83834bf77edb4'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly confirms the single 0xb41f55f5 entry with a personal-sign digest, masked recover equal to ADDRESS (NotAuthorized), self-call bypass, and no SLOAD or SSTORE; the replayed tx ran it as stated."
  claims: "1d78da0e37e57348e395543cc0639a10c2c7dc5b127957c6bf02bf9c743a040b"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed path only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x23ccacad7ded726677097ceadde584251af4a4b665f2997aec0ebeb0702aff00) of the signed path succeeded; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0x108fc03d51cd0b85ada676a914b83834bf77edb4#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x64c41b097989fab34ddb240cc86005d482e50043) delegates to this code, has nonce 22 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x108fc03d. Its only entry, 0xb41f55f5, takes a request and a 65-byte signature over a personal-sign digest that binds a constant typehash; the masked recover must equal ADDRESS (revert NotAuthorized) — the replayed call's ecrecover returned 0x64c41b09, the account, and the request executed — unless the caller is the account itself, which skips the check. It then runs the request's calls (targets from the request) and sweeps native ETH (revert NativeSweepFailed). The code keeps no storage at all, so the request carries no replay guard and the same request can be resubmitted. No ERC-1271 selector, no stored signer and no fixed caller were found; unknown selectors do nothing. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x108fc03d51cd0b85ada676a914b83834bf77edb4)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x23ccacad7ded726677097ceadde584251af4a4b665f2997aec0ebeb0702aff00 with cast run -t --quick: its ecrecover returned 0x64c41b097989fab34ddb240cc86005d482e50043, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: the dispatcher has one selector, 0xb41f55f5 (any other call does nothing); it hashes the request into a personal-sign digest, recovers with ecrecover, masks the result and requires it to equal ADDRESS (revert NotAuthorized), unless CALLER is the account itself; then it runs the request's calls (targets from the request) and sweeps native ETH (revert NativeSweepFailed). There is no SLOAD or SSTORE anywhere
- State of the signed path at block 26,590,000: live. The replayed transaction ran it; its only guard is the own-key signature (or a self-call), and the code keeps no storage, so no flag, cap or setter can close or reopen the path and the same request can be resubmitted
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): disassembled the runtime (one selector, 0xb41f55f5; personal-sign digest; masked recover must equal ADDRESS else NotAuthorized; self-call bypass; no SLOAD or SSTORE; targets from the request), replay already on the card.
