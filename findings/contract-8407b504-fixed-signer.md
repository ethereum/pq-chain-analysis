---
id: contract-8407b504-fixed-signer
format: 2
title: "Users' LP tokens lock if this contract's fixed signer takes real code"
status: confirmed
severity: CRITICAL
justification: "Users get their LP tokens back only with this fixed key's signature; no function replaces it or returns them otherwise."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  code: decompiled
  code_url: code/b0a9dff43da5a254bf9afdf62e07a3aa18428280fec397690cba83935a542052.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xe6c69725fd13e80e1cc51dfcbeb1a1c4a6304472'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Return users' LP tokens before the signing key's account takes real code, and move to a contract whose signer can be replaced."
evidence_level: bytecode
checks:
- id: load1
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f87018190048102820181019092528581529293506001600160a01b03909116916109059184
  says: signed function 1 loads the key from storage slot 9 before it recovers the signature
  for:
  - action
  - evidence-1
  - what
- id: cmp1
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b03161461092b5760405162461bcd60e51b8152600401610474
  says: signed function 1 reverts unless the recovered address equals that key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: load2
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f88018190048102820181019092528681529293506001600160a01b0390911691610b119184
  says: signed function 2 loads the key from storage slot 9 before it recovers the signature
  for:
  - action
  - evidence-1
  - what
- id: cmp2
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b031614610b375760405162461bcd60e51b8152600401610474
  says: signed function 2 reverts unless the recovered address equals that key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: load3
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f87018190048102820181019092528581529293506001600160a01b039091169161107d9184
  says: signed function 3 loads the key from storage slot 9 before it recovers the signature
  for:
  - action
  - evidence-1
  - what
- id: cmp3
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b0316146110a35760405162461bcd60e51b8152600401610474
  says: signed function 3 reverts unless the recovered address equals that key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: load4
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f88018190048102820181019092528681529293506001600160a01b03909116916112cb9184
  says: signed function 4 loads the key from storage slot 9 before it recovers the signature
  for:
  - action
  - evidence-1
  - what
- id: cmp4
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b0316146112f15760405162461bcd60e51b8152600401610474
  says: signed function 4 reverts unless the recovered address equals that key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: '4543445341'
  says: the code carries the ECDSA library's error texts (it recovers with ecrecover)
  for:
  - what
- id: gasfwd
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 6020604051602081039080840390855afa158015611cac57
  says: the ecrecover call forwards all remaining gas (GAS before STATICCALL), no fixed amount
  for:
  - notes
- id: key
  storage: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  slot: 9
  is: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  says: storage slot 9 holds the key 0x33fa…d320
  for:
  - action
  - evidence-1
  - what
- id: signer-empty
  code: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  is: empty
  says: the key's account has no code
  for:
  - notes
  - justification
  - what
- id: signer-nonce
  nonce: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  is: 0
  says: the key's account has sent no transaction
  for:
  - notes
  - what
- id: tx
  tx: '0xe1e2192e88824453d6556d7430cbd8913e61d7002c667efca6132654a11d987b'
  to: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  ok: true
  says: a signed call (selector 0xeb78fe00) to this contract succeeded in July 2023
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8407b5048824f2d80863857cce0ef47aa429077d'
  is: 648045
  says: the contract's USDT balance is 648,045 units, about 65 cents
  for:
  - what
- id: no1271a
  selector: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271b
  selector: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - notes
- id: "who-sends"
  tx: "0x21f759428ac28c91c390c9281fbd137fc9745200355f801c030861848841a954"
  to: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: lp-in
  tx: "0xe1e2192e88824453d6556d7430cbd8913e61d7002c667efca6132654a11d987b"
  to: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  ok: true
  says: "a user moved LP tokens into the contract"
  for:
  - evidence-2
  - what
  - whose
- id: lp-held
  call: "0x253355c3f3dd144cd614f7a59fd1c5bbfe974091"
  fn: balanceOf(address)(uint256)
  args: ["0x8407b5048824f2d80863857cce0ef47aa429077d"]
  is: 430693034090472
  says: "the contract holds 0.00043 of the pair's LP tokens"
  for: [what, evidence-2, whose, justification, notes]
- id: owner
  call: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  fn: owner()(address)
  is: "0xe6c69725fd13e80e1cc51dfcbeb1a1c4a6304472"
  says: "the contract's owner"
  for: [what, notes]
- id: sweep-runs
  call: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  data: "0x17ffc320000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xe6c69725fd13e80e1cc51dfcbeb1a1c4a6304472"
  is: "0x"
  says: "the owner can sweep a token out (reclaimToken)"
  for: [what, justification, notes]
- id: sweep-refused
  call: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  data: "0x17ffc320000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [what, justification, notes]
- id: sweep-target
  bytecode: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  has: "73f41ff093bef6188a0e4d74c039f05b81ab62dbdd"
  says: "the code holds the one address that the owner's sweeps pay, 0xf41f…dbdd"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8407b504, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the contract holds about 60% of DINO/USDT UNI-V2 LP (roughly $13) besides 0.65 USDT;
    card says $1 and not established; action empty: the key is not rotatable (no writer of slot 9); the owner can
    reclaim LP, a new deployment replaces the key; no statement that the contract is dormant (0 txs in 90 days,
    last signed call July 2023)'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified signed-call contract: recovers with ecrecover and compares with the key in slot 9; all
    ten SSTORE sites were read and none writes slot 9, so the key looks fixed at deployment (read from disassembly;
    the card keeps this as an open question): moved from rotate-signer-before-migrating to fixed-signer, INFORMATIONAL
    PQ-17, candidate (unverified, bytecode). Last signed call July 2023; header shows 0 transactions in 90 days.
    Refuter disagreed on three points, none a false sentence: (1) value: besides 0.65 USDT the contract holds about
    60% of a DINO/USDT LP token (about 13 USD by the refuter; an unpriced token, so the tool''s 1 USD does not count
    it): not added to the card; owner: the tool''s value ignores unpriced tokens; (2) action empty: nothing shows
    who holds the key, so the rule leaves it empty (a fixed key can only be replaced by a new deployment); (3) dormancy
    not stated beyond the header (same call as ccdea297). whose null.'
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and bytecode checks confirm four signed selectors load the key from slot 9 and compare ecrecover, the contract holds 0.00043 LP, and the owner can sweep only to a fixed address."
  claims: "b225866a0140f23049e156f3ea920018dd9abe690d50c0062ee4aefa0588001e"
related: []
---

## What happens

Users put Uniswap LP tokens into this contract and take them out only with a signature by one stored key, which no function replaces. If that key's account takes real code, the LP tokens lock for good; users can't make it vouch. The owner can sweep tokens, but only to one fixed address.

## Evidence

- In the [code](code/b0a9dff43da5a254bf9afdf62e07a3aa18428280fec397690cba83935a542052.sol), WithdrawLp sends LP tokens to the caller only when the recovered address equals the stored key.
- It holds 0.00043 LP tokens of one Uniswap pair. A user [put LP tokens in](https://etherscan.io/tx/0xe1e2192e88824453d6556d7430cbd8913e61d7002c667efca6132654a11d987b) through the function 0xeb78fe00.

## Reviewer notes

### Mechanism

Unverified code; read from a disassembly and a heimdall decompile of the runtime code. Four functions (selectors 0x60a0f837, 0x6548b7ae, 0xd77e89dc, 0xeb78fe00) load storage slot 9, mask it to an address, recover the signature over a message built from the call (OpenZeppelin ECDSA, 65- or 64-byte signatures, ecrecover with all gas forwarded) and revert unless the recovered address equals slot 9. Slot 9 = 0x33fa981c…d320, an account with no code and nonce 0; the same address was recovered in 3 calls in July 2023 (dossier scan). All ten SSTORE sites of the runtime code were listed: they write slots 0 (reentrancy guard), 1 (owner), 2 (an address the owner can set, 0x98e268…, a contract the code calls), 3 and 4 (counters) and mappings in slots 5 to 7; none writes slot 9, and there is no DELEGATECALL, CALLCODE or SELFDESTRUCT. So the key was set once, at deployment. Amended text: users lose their LP tokens when the signature is refused and can't make the key vouch; nothing replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL: users' deposits lock for good with no update path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector (either form) in the code, and no code-size branch on the recovered address.
- Ruled out: Fixed gas: the ecrecover call forwards all gas (GAS before STATICCALL), so nothing fails under the new price by itself; no replay of this contract is in the dossier.
- Ruled out: Direct path / replaceable key: the owner (0xe6c69725…, an account with no code) can sweep tokens and ETH to a fixed address, hand over ownership or set the slot 2 address; none of these changes the signing key.
- Ruled out: Dormant: no call in the 90 days to the block; the contract's own balance counter (slot 3, decompiled reading) is 0 and the only token held is under one dollar, so little is at stake today; it also holds 0.00043 LP tokens.
- Way out: of the functions that send tokens, 0x60a0f837 (WithdrawLp) and 0x6548b7ae (Claim) check the key; withdraw() pays only referral balances kept in the data contract; reclaimToken and reclaimEther are the owner's and pay only 0xf41ff093, a constant.
- No write to slot 9 was found among the ten SSTORE sites.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: decompiled; users' LP tokens come back only on the signature.
- 2026-12-29: the action now names the checks that back it (#6034).
- 2026-12-29: the LP tokens it holds and the owner's sweep are now checks (batch 27, #6034).
