---
id: contract-508f25d4-7702-own-key-only
format: 2
title: 'Sponsored account''s own-key batches stop if it takes this logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x051032b179be32d2028f0a70cf36a8a5e5f0d19e#code
  proxy_of:
  copies: 1
  family: '0x504681888766b987f872e66dee7fb3ffbce59d46d0dce6e2278d3ac2b950c51b'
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
  code: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  is: 'delegation'
  target: '0x051032b179be32d2028f0a70cf36a8a5e5f0d19e'
  says: 'the account''s code is an EIP-7702 delegation to 0x051032b179be32d2028f0a70cf36a8a5e5f0d19e'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  is: 8
  says: 'the account''s nonce is 8'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6']
  is: '9618437900000'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x70f28e6c284c680cb6c3b084ea5fa82d2bcf0d892e50a08245718ea7991a8465'
  to: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  ok: true
  says: 'the sponsor''s call of the signed path 0x6171d1c9 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x051032b179be32d2028f0a70cf36a8a5e5f0d19e'
  has: '6171d1c9'
  says: 'the delegate dispatches the signed path 0x6171d1c9'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0x051032b179be32d2028f0a70cf36a8a5e5f0d19e'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'sponsor'
  call: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Invalid sponsor'
  says: 'a signed batch from a caller other than the fixed sponsor reverts'
  for:
  - what
- id: 'selfno'
  call: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Invalid authority'
  says: 'the unsigned batch reverts for any caller but the account'
  for:
  - what
- id: 'selfok'
  call: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6'
  is: '0x'
  says: 'the unsigned batch succeeds when the account calls itself'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Disassembly matches the card: sponsor-constant caller check, digest bound to the slot-0 nonce, masked recover compared to ADDRESS (revert Invalid signature), nonce spent as the only SSTORE; the revert checks re-ran as stated."
  claims: "b8c999b1a5c7df09304fe83a374fbf3b8fd56f5e0bda03eb973042538f09b081"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its sponsor may submit a batch only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The sponsor's [call](https://etherscan.io/tx/0x70f28e6c284c680cb6c3b084ea5fa82d2bcf0d892e50a08245718ea7991a8465) of the signed batch succeeded; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0x051032b179be32d2028f0a70cf36a8a5e5f0d19e#code) answers any other sender with Invalid sponsor and any non-account caller of its unsigned batch with Invalid authority.
- The [account](https://etherscan.io/address/0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6) delegates to this code, has nonce 8 and holds 9618437900000 wei of ETH (about 0.00001).

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x051032b1. 0x6171d1c9 takes a batch and a 65-byte signature; the caller must be the fixed sponsor 0x9002f562 (else Invalid sponsor), the digest binds the batch and the nonce read from storage, and the signature must recover to the account (else Invalid signature; the replayed call's ecrecover returned 0x508f25d4). It then spends the nonce and runs the batch. 0x3f707e6b runs a batch only when the caller is the account (else Invalid authority). 0x1d073a7a returns the sponsor and 0xaffed0e0 the nonce. The nonce (slot 0) is the code's only storage write. No ERC-1271 selector exists. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x051032b179be32d2028f0a70cf36a8a5e5f0d19e)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x70f28e6c284c680cb6c3b084ea5fa82d2bcf0d892e50a08245718ea7991a8465 with cast run -t --quick: its ecrecover returned 0x508f25d4da15d718f79bf10a3a1789dc06c7d7b6, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: 0x6171d1c9 requires CALLER to be the 0x9002f562 constant (revert Invalid sponsor), hashes the batch with the nonce from slot 0, recovers with ecrecover and masks the result, requires it to equal ADDRESS (revert Invalid signature), then increments the nonce and runs the batch; 0x3f707e6b's only guard is CALLER == ADDRESS (revert Invalid authority); 0x1d073a7a returns the 0x9002f562 constant and 0xaffed0e0 returns slot 0. The nonce increment is the only SSTORE
- State of the signed path at block 26,590,000: live. The replayed transaction ran it; its guards (the fixed sponsor caller, the own-key signature and the nonce, spent after use) block replay but not new signatures, and nothing in the code can close or reopen them (no flag, cap or other setter)
- Ruled out: an ERC-1271 function (selector absent) and a stored signer; the fixed sponsor can only submit a batch the account itself signed

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): disassembled the runtime (0x6171d1c9 checks the 0x9002f562 sponsor, binds the digest to the batch and the slot-0 nonce, requires the masked recover to equal ADDRESS, spends the nonce; 0x3f707e6b CALLER == ADDRESS; the nonce is the only SSTORE), restated the balance in wei.
