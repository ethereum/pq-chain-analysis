---
id: contract-b592d425-signed-shortcut-lost
format: 2
title: vPawHook holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; direct approve and delegate stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  code: bytecode
  code_url: https://etherscan.io/address/0xb592d425dc86e126822d4392e8d063f8267d6a44#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Tell holders to approve and delegate by direct calls once their accounts take real code; signed permits
  stop for them.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c55fe4d40ebc01b308fe50171f6138144030a584d7f69cc29d29ad77a2d6b00901da1e0d720b0b415746a88437df481a8700f887c415e10a308cc6face15de6ea'
  is: 0x
  says: permit accepts an EIP-712 ECDSA signature of a fresh test key at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c55fe4d40ebc01b308fe50171f6138144030a584d7f69cc29d29ad77a2d6b00901da1e0d720b0b415746a88437df481a8700f887c415e10a308cc6face15de6ea'
  reverts_with: '0x4b800e46'
  says: 'the same signature over another value reverts with ERC2612InvalidSigner: the recovered signer is compared
    with the owner'
  for:
  - what
- id: permit-with-code
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c55fe4d40ebc01b308fe50171f6138144030a584d7f69cc29d29ad77a2d6b00901da1e0d720b0b415746a88437df481a8700f887c415e10a308cc6face15de6ea'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x00'
  is: 0x
  says: 'with code placed at the signer, permit still accepts the ECDSA signature today: it does not ask the signer''s
    code first'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so no signer is asked through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b42949ad6c2ce62dbdf6bbd0d25c76770057022ebebee83cd9a30fe740863b6673e84adcbd09447fe578e78654ffe79128ff5bf5f8347fef5ea8e58756ea648eb'
  is: 0x
  says: delegateBySig accepts an EIP-712 ECDSA signature of a fresh test key at the block
  for:
  - what
- id: approve-direct
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
  is: true
  says: a holder with code (the owner's Safe) approves by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
  is: 0x
  says: a holder with code (the owner's Safe) delegates its votes by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  fn: owner()(address)
  is: '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
  says: the token's owner is the Safe 0x6fd0…da13
  for:
  - evidence-2
  - whose
- id: safe-code
  code: '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
  is: contract
  says: the owner is a contract account (a Safe proxy)
  for:
  - evidence-2
- id: supply
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 VPAW (18 decimals)
  for:
  - evidence-2
  - whose
- id: owner-balance
  call: '0xb592d425dc86e126822d4392e8d063f8267d6a44'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fd070d71193a52bd1bcd3e46acda7509cc0da13'
  is: '1000000000000000000000000000'
  says: the owner's Safe holds the whole supply
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b592d425, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: vPawHook token, unverified: permit and delegateBySig accept ECDSA only, with no ERC-1271 path; approve
    and delegate still work directly. Candidate INFORMATIONAL PQ-19 from bytecode, live. whose operator: the owner
    Safe holds the whole 1,000,000,000 VPAW. The refuter agreed and found, with call overrides, that the owner flags
    in slot 0xc do not turn the signed paths off; the 0xd738ee8c budget is not read by permit only on a decompiler
    reading, so the question stays on the card.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, dbs-ok and permit-with-code show live ECDSA-only signed paths (no 1626ba7e); approve-direct and delegate-direct keep the direct act open, as PQ-19 defines"
  claims: "6cde08e192d3beb417c60147954f454ff9c3b8d2dd2bc99061a5f9e1831f6829"
related: []
---

## What happens

This token accepts ECDSA-signed approvals and vote delegations (permit, delegateBySig), both live at the block, beside direct approve and delegate calls. A holder whose account takes real code loses the signed paths only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb592d425dc86e126822d4392e8d063f8267d6a44#code) accepts a fresh ECDSA signature at the block, also with code placed at the signer; the code has no ERC-1271 call.
- [The owner's Safe](https://etherscan.io/address/0x6fd070d71193a52bd1bcd3e46acda7509cc0da13) holds the whole supply of 1,000,000,000 VPAW and can call approve and delegate directly.

## Reviewer notes

### Mechanism

The code is unverified. Its selectors and revert data match an OpenZeppelin v5 ERC20Permit and ERC20Votes token (ERC2612InvalidSigner on a wrong permit signature). permit (0xd505accf) and delegateBySig (0xc3cda520) recover the signer of an EIP-712 digest and compare it with the owner named in the call, or take it as the delegator. Simulated at the block with a fresh test key, both accept a valid signature; permit with one changed value reverts with ERC2612InvalidSigner. With code placed at the signer by a state override, permit still accepts today: the code does not ask the signer's code first, and the runtime holds no ERC-1271 selector, so there is no fallback either. Under EIP-8151 the recovery returns nothing for a signer with real code and permit reverts for it. approve (0x095ea7b3) and delegate (0x5c19a95c) called directly by the owner's Safe succeed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path, first or as a fallback: the runtime code has no 0x1626ba7e selector, and permit accepts an ECDSA signature for a signer with code placed at it.
- Ruled out: a rated issue: nothing locks; direct approve and delegate stay open to a holder with real code, and no other party holds a signature that the contract checks later.
- Ruled out: holdings of the address itself: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to it up to the block and it holds no ETH or VPAW; the card makes no claim about it.
- Ruled out: use by holders: every one of the 75 transactions to it up to the block came from its deployer 0xaeb36b3dc39f4cb96137073fc2f57d29d4dd85d9 (setup calls and ownership transfer), and the only VPAW transfer is the mint to the owner's Safe.

### Questions

- The code is unverified: can an owner setting (for example 0x568f8630, 0x71a1c4e7 or 0xd738ee8c, all unread) turn permit or delegateBySig off? The simulations show only that both are live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
