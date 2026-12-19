---
id: contract-3b4d9b25-signed-shortcut-lost
format: 2
title: TUTUR token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; holders still approve by a direct call, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b4d9b255bcbac08742769ccd5c02c22fa560df0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, approve spenders with a direct approve call instead of a permit signature.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  has: 5b5f6001888888886040515f8152602001604052604051611deb9493929190612bf3565b6020604051602081039080840390855afa
  says: the code staticcalls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c830fbd532d37179ff2241eb22b52b995c6bd1ba30267e901c29cbc7a94c6a43d4bcf44b53dc42e83bd9aad9404f93a21f844b5ed8a1130a69a779063c1792877'
  is: 0x
  says: 'a permit for 0x7e5f…5bdf signed by its own key succeeds at the block: the recovered address is accepted
    when it equals the holder'
  for:
  - justification
  - what
- id: permit-wrong-signer
  call: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000002d6953347aae970a6061f24b7637f1d0730adc0b0000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose recovered signer is not the holder reverts with ERC2612InvalidSigner(recovered, holder)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder approves a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-zero
  call: '0x3b4d9b255bcbac08742769ccd5c02c22fa560df0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b4d9b25, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TUTUR (TTR) token: permit recovers the holder with ecrecover, forwarding all gas,
    with no ERC-1271 path; approve by a direct call stays open; owner is zero. A migration notice (PQ-19, INFORMATIONAL,
    was LOW); a candidate on bytecode evidence. The author''s first submit failed on a null storage answer from
    the node, fixed by reading empty slots as zero. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit-wrong-signer shows the recovered address must equal the holder and approve-direct shows the direct call still works; all checks ok at block 26438999"
  claims: "876e721dfb9b4d7c2595833f134c957d66e3202b8c684dc62d817733b5be526d"
related: []
---

## What happens

The TUTUR (TTR) token lets a holder approve a spender with a signed permit, recovered with ECDSA and compared with the holder's address. A holder whose account takes real code loses permit; a direct approve still works, and an EIP-7702 delegation keeps permit working. Its owner is the zero address.

## Evidence

- The [token's code](https://etherscan.io/address/0x3b4d9b255bcbac08742769ccd5c02c22fa560df0#code) recovers the permit signer with the ECDSA precompile and reverts when it is not the holder.
- The [token's code](https://etherscan.io/address/0x3b4d9b255bcbac08742769ccd5c02c22fa560df0#code) has a direct approve that a holder calls without a signature.

## Reviewer notes

### Mechanism

Unverified code matching OpenZeppelin v5 ERC20Permit: permit (0xd505accf) checks the deadline (reverts ERC2612ExpiredSignature 0x62791302), builds the EIP-712 digest with the holder's nonce, and calls ECDSA.tryRecover, which staticcalls precompile 0x01 with all remaining gas (GAS before STATICCALL at pc 7676). If the recovered address differs from the owner argument it reverts ERC2612InvalidSigner(recovered, owner) (0x4b800e46). A test permit signed by a known key (whose address holds an EIP-7702 delegation at the block) succeeds by eth_call at the block; the same call with an unrelated signature reverts with that error. approve(address,uint256) returns true for any caller. There is no ERC-1271 path (0x1626ba7e absent). owner() and pendingOwner() are zero, so the owner-only functions (recoverTokens, recoverETH) cannot be called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e does not occur in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards GAS, so EIP-8151 pricing alone breaks nothing.
- Ruled out: a rechecked signature: a permit is used once by its spender at submission; nobody holds a permit the holder must honour later.
- Ruled out: activity: the study's 90-day read counts no transactions calling the address; no recoveries by it are recorded. The supply is 199,999,999 TTR; who holds it was not read (needs logs).
- Ruled out: value: the address holds about 2 USDT (the tool's read); with the owner at zero, recoverTokens cannot release it. It is not tied to permit and whose money it is was not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
