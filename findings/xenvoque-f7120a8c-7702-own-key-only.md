---
id: xenvoque-f7120a8c-7702-own-key-only
format: 2
title: Account logic accepts only its own key, so real code locks its funds
status: confirmed
severity: INFORMATIONAL
justification: Its logic accepts only its own signature; with real code it can neither approve nor send, so its
  funds are locked.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  name: Xenvoque
  code: bytecode
  code_url: https://etherscan.io/address/0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d#code
  copies: 4
  family: f3a82dc33fe7572ddfd5952826bf1244
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Move the tokens and ether out before replacing this delegation with real code, or keep the delegation.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  is: delegation
  target: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  bytes: 23
  says: the account's 23-byte code is a delegation to the rescue logic at 0xd133…
  for:
  - action
  - evidence-1
  - what
- id: rescue-sel
  selector: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  fn: rescue(address,address,address[],address,bytes,uint256,bytes)
  says: the delegate's code carries the rescue function
  for:
  - evidence-1
  - what
- id: sel
  selector: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate's code carries an ERC-1271 signature check
  for:
  - evidence-2
  - what
- id: cmp
  bytecode: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  has: '0x306106a68585856119a7565b6001600160a01b0316036106c257'
  says: the check pushes the account's own address, recovers, and keeps the answer only when it equals that address
  for:
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the recovery calls the precompile at 0x01 with all gas, not a fixed amount
  for:
  - notes
- id: foreign
  call: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  is: '0xffffffff'
  says: a valid signature by another key is refused
  for:
  - justification
  - what
- id: caller
  call: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0xffffffff'
  says: called from the signer's own address the answer is the same, so the caller is not what it checks
  for:
  - what
- id: impl
  call: '0xd133878286c6aacd14be8c8b22ba4b2cddced698'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  reverts_with: '0x82b42900'
  says: called at the implementation address itself it refuses to run, so the check only runs at an account
  for:
  - what
- id: name
  call: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  fn: NAME()(string)
  is: Xenvoque
  says: the code running at the account names itself Xenvoque
  for:
  - name
- id: supports
  call: '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x1626ba7e'
  is: true
  says: the account advertises the signature-check interface
  for:
  - what
- id: bal
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  is: 873638869907198000
  says: the account holds 0.87 1INCH at the block
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d'
  is: 56712382131126
  says: the account holds 0.000057 ether at the block
  for:
  - action
  - evidence-3
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7120a8c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-20, INFORMATIONAL, a candidate from unverified code: this account delegates to 0xd133878286c6aacd14be8c8b22ba4b2cddced698,
    whose isValidSignature approves a hash only when the signature recovers to the account itself (ADDRESS pushed
    at bytecode 0x69b; a valid signature by 0x7099... is refused even when that account is the caller, so the comparison
    is neither the caller nor a stored key). As a 7702 delegation the path keeps working (the dossier''s replay
    is ok today, ok under EIP-8151 and ok with a delegation at the signer), and an account that takes this logic
    as real code can neither approve nor send, so its funds are locked: the account holds 0.87 1INCH and 0.000057
    ETH, 13 calls in 90 days. Nothing can be rescued around it: rescue and moveERC20 at 0xd133 run only for a 23-byte
    delegation and their own caller, and executeRescue/executeMoveERC20 revert Unauthorized otherwise. The refuter
    agreed with no objection. The two family replays in the dossier are not this code (they call 0x6d945549...,
    code hash 0x6f656c4f..., not the family''s 0x97046a12...), so none is cited. The card states only name Xenvoque
    (a NAME() read) beyond the tool''s facts and leaves admin and upgradeable empty. The address''s other row, entry-by-own-signature-only,
    has no register or enter signature check to stand on and is settled separately.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 23-byte delegation runs delegate code that pushes ADDRESS and returns approval only for a recovery to the account itself (cmp, foreign, caller), and the account holds 0.87 1INCH plus ether."
  claims: "f705442a012a94581a8df71b8a02ccc494fd16c5257ff7736a20be9e9bf134ef"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account's code is 23 bytes: 0xef0100 followed by 0xd133878286c6aacd14be8c8b22ba4b2cddced698, a delegation to the rescue logic. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "a7b7c4e7c2a4bf9caca15f3d5e83769d74caefe4ac811dcb9a846a101711e41d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "82326c28bf1281b01e249766165ae45485567489aa49bfc5d439a7a1c5832b02"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies changed, 200 to 4: the accounts on the delegate at the card's block by XATU's code changes, each read on the node."
  claims: "33ceb1f2342931801d52d3eb71eed0a2ed62e50384b22f2b11b55f851020da01"
related: []
---

## What happens

Its code delegates to rescue logic at 0xd133…, so that logic runs at the account. It approves a hash only when the signature recovers to the account's own address. That works while it is a delegation; once the account has real code it can neither approve nor send, so its funds are locked.

## Evidence

- [The account's code](https://etherscan.io/address/0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d#code) is 23 bytes: 0xef0100 followed by 0xd133878286c6aacd14be8c8b22ba4b2cddced698, a delegation to the rescue logic.
- [The delegate's code](https://etherscan.io/address/0xd133878286c6aacd14be8c8b22ba4b2cddced698#code) pushes the account's own address before the recovery and returns the approval value only when the recovered address is that one.
- [The account](https://etherscan.io/token/0x111111111117dc0aa78b770fa6a738034120c302?a=0xf7120a8c9ef8437dfa0b6fa0988e35b6b5cf401d) holds 0.87 1INCH and 0.000057 ether.

## Reviewer notes

### Mechanism

The account's code is a 23-byte delegation to 0xd133…, so a call to the account runs the delegate's runtime code with the account as address(this). At the account the only function that acts is isValidSignature(bytes32,bytes) at offset 0x651: it requires address(this) != 0xd133…, pushes ADDRESS, recovers with the ecrecover precompile (all gas forwarded), masks the result and subtracts it from ADDRESS; equal returns 0x1626ba7e, otherwise 0xffffffff. supportsInterface and the token receiver hooks also run there. The token-moving functions (rescue, moveERC20, executeRescue, executeMoveERC20) require address(this) or the caller to be 0xd133…, so they never run at the account; the rescue instead reads the account's code, needs it to be a 23-byte 0xef0100 delegation, and checks the signature against the account named in the call. With the delegate's runtime code placed at a test address by state override, a signature by that address's key returns 0x1626ba7e and any other key 0xffffffff.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: The dossier's replays are not this code: both transactions call 0x6d94554900937c5b3efb52ed21c09a4953b7c451, whose runtime code hashes to 0x6f656c4f4becb874b7eb2aaf0656a9ff808102bac8da7a9b1cb3ac868bc1f015, not this family's 0x97046a1204d09b8dc4ae11ce67f4ca132656ed21d088ea36aa6b0a49c1c641d0; no replay is cited.
- Ruled out: A fixed gas amount (PQ-14): the recovery forwards all gas to 0x01, so the higher price under the change does not make it run out of gas.
- Ruled out: Not an implementation used only by proxies: this address holds tokens and ether and was called 13 times in the 90 days to the block.
- Ruled out: The other row on this address (entry by own signature only) does not fit: the code has no register or enter function; what it requires of an account is a 23-byte 0xef0100 delegation, a code shape, not a signature.
- Ruled out: A second key: the account's own storage holds no owner (owner() is zero) and the code has no other signer; the ERC-1271 check accepts the same single key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 200 -> 4, every account on the delegate at block 26,438,999 (#3670); no list, because this account and one more stand in the list of the delegate they moved to.
