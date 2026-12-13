---
id: contract-63d20790-signed-shortcut-lost
format: 2
title: Permit-based gasless swaps stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses the permit-based gasless swap; nothing is held
  here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  code: bytecode
  code_url: https://etherscan.io/address/0x63d20790087845ffa370a1df10e2ca832f93059c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Warn users that the permit-based gasless swap rejects them once their accounts take real code, or add an
  ERC-1271 check.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 4c42534761736c657373
  says: the code holds the EIP-712 domain name LBSGasless
  for:
  - what
- id: sel
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 6384e156f5
  says: the permit-based relayer swap 0x84e156f5 is in the dispatcher
  for:
  - what
- id: recover
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 6001600160a01b03166001600160a01b0390911603610d2a57
  says: the recovered address is compared with the user and a mismatch jumps to the InvalidSwapSignature revert
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa
  bytecode: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  has: 6371f70b0760e11b
  says: the code builds a transferWithAuthorization call (0x71f70b07<<1 = 0xe3ee160e) for the second swap
  for:
  - notes
- id: relayers
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 2
  says: two accounts hold the relayer role
  for:
  - what
- id: paused
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63d20790087845ffa370a1df10e2ca832f93059c'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
  - what
- id: tx
  tx: '0x0063023cb12c666b177e85214e4d42fb00f8075cf3c99f9a62fde44663a8b8c4'
  to: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  ok: true
  says: a relayed swap signed by its user was sent to this contract and succeeded
  for:
  - evidence-2
  - what
  - whose
- id: bad-sig
  call: '0x63d20790087845ffa370a1df10e2ca832f93059c'
  from: '0xe528637bcc501a587a1bec2beebc8f92942fc028'
  data: '0x84e156f50000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006afb4fba000000000000000000000000000000000000000000000000000000000000001ccaf283a2fa9b0a4156ad0c1d5f61c0ce3930a3f80ee4150e381eb2b2a7ca2f60780fb886ab617667d482baa273ef3915ea762e5df94ab827565e4f2d7a81b58c000000000000000000000000000000000000000000000000000000000000001b97e4cc3e8775206c5db84ada344158c1575f5d98b1b1817df4e17819c9f6be5549af305f421fe37368d236dfdf73245ace3a497c22a10eff9c14fe7561bbb430000000000000000000000000f6cf0fdf91de0121aff7fa9827bed7846541e16d0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000005c34dc139676707a3979fdbca0c7f711aa67e14f00000000000000000000000000000000000000000000000be197dcd56acb10005c7f0e4d512892b53e362eb9e4c157e343b179dab95abae7a72d4a6879073fc0000000000000000000000000000000000000000000000000000000000000017100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000efd766ccb38eaf1dfd701853bfce31359239f305000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145c34dc139676707a3979fdbca0c7f711aa67e14f000000000000000000000000'
  reverts_with: '0x06a0cf4a'
  says: the same swap with one signed field changed reverts InvalidSwapSignature
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63d20790-ss, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LBSGasless copy (unverified, judged from bytecode): the permit-based swap 0x84e156f5 recovers
    the user''s signer with ECDSA only, no ERC-1271, and reverts on a mismatch; the user can still swap directly
    through the router. The second swap passes the signature to the token''s transferWithAuthorization and is out
    of this card. LOW to INFORMATIONAL, PQ-19 migration notice, candidate. Not upgradeable: a fix is a new deployment.
    Refuter agrees.'
- who: "reader-56"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: recover, cmp and no1271 settle that the permit swap recovers the named user via ecrecover with no ERC-1271 path; tx and bad-sig confirm the live signed path; not paused, no ETH"
  claims: "15b7751b9bf6c629d90b07a886283a1f47fae256860cddb206323b0f1f1e796c"
related: []
---

## What happens

LBSGasless lets two relayers swap a user's tokens when the user signs the swap; its permit-based swap recovers the signer with ECDSA and reverts unless it is the user named. A user whose account takes real code loses that swap; an EIP-7702 delegation keeps it. It is not paused and holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x63d20790087845ffa370a1df10e2ca832f93059c#code) recovers the permit-based swap's signer with ECDSA and rejects anyone but the user named; it has no ERC-1271 check.
- A [relayed swap](https://etherscan.io/tx/0x0063023cb12c666b177e85214e4d42fb00f8075cf3c99f9a62fde44663a8b8c4) signed by its user succeeded; the same call with one signed field changed reverts InvalidSwapSignature.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode (disassembly). Function 0x84e156f5 (relayer-only) builds an EIP-712 digest (domain LBSGasless) and reaches the only ecrecover call (PUSH1 1, GAS, STATICCALL, all remaining gas); the result is compared with the user address in the swap struct and a mismatch jumps to the InvalidSwapSignature revert (0x06a0cf4a). It then calls the token's permit, transferFrom and the router. The relayed swap 0x0063023c (DAI, user 0x5c34...e14f) succeeded. eth_call at the block of that calldata from relayer 0xe528...c028 with one signed word changed reverts InvalidSwapSignature. The second relayer swap 0x27a13a06 never jumps to the digest and ecrecover routine (0x1890/0x1efb); it passes the user's signature to the token's transferWithAuthorization (selector built as 0x71f70b07<<1), so the token decides there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in this contract: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a stored signer key: the recovered address is compared with the user named in each call; the relayer role only gates who submits.
- Ruled out: the second swap 0x27a13a06: it does not recover the user's signature here but hands it to the token's transferWithAuthorization, so this notice covers only the permit-based swap.
- Ruled out: not in use: a relayed swap to this address succeeded at block 26,429,180 (tx 0x0063023c), and the contract is not paused.
- Ruled out: a rated issue folded in: the tight sender gas limit of tx 0x0063023c is its own card (contract-63d20790-sender-gas-limits); the copy 0x1b99964e has its own notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
