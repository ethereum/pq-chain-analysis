---
id: contract-2e09b768-rotate-signer-before-migrating
format: 2
title: Gas paymaster stops sponsoring if its signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; its owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4#code
  proxy_of: '0x98364c0ed08586eebc06358694d151ecaf53e9a7'
  copies: 2
  family: 1d097855d9d5563852189c0c360cc722
  upgradeable: 'yes'
  admin: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Replace the signer with setVerifyingSigner before moving the signer key's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  fn: verifyingSigner()(address)
  is: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  says: the stored signer key
  for:
  - justification
  - what
- id: signer-then
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  fn: verifyingSigner()(address)
  is: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  at: 25974282
  says: the same signer key before the sponsored operation
  for:
  - evidence-1
  - what
- id: owner
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  fn: owner()(address)
  is: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  says: the owner is the signer key
  for:
  - evidence-2
  - what
- id: treasury
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  fn: treasury()(address)
  is: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  says: fees go to the operator's key
  for:
  - whose
- id: entrypoint
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the paymaster serves EntryPoint v0.7
  for:
  - what
- id: signer-eoa
  code: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  is: empty
  says: the signer key is an account without code at the block
  for:
  - action
- id: set-owner
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b'
  is: 0x
  says: setVerifyingSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8e4a23d6'
  says: setVerifyingSigner reverts with Unauthorized for another caller
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-other
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  data: '0x5e35359e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8e4a23d6'
  says: only the owner can withdraw the tokens the paymaster holds
  for:
  - whose
- id: validate-ok
  call: '0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  data: '0x52b7512c00000000000000000000000000000000000000000000000000000000000000603881061dc139b939239bb12b97ac9affdbe62f8864dc5e0f59c699fe59ab0cdb00000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000989853777ac0d7d1bbaf4d309ee0a57edd4c2b5c00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000086470000000000000000000000000000cd14000000000000000000000000000000000000000000000000000000000000203a000000000000000000000000002faf080000000000000000000000000079bb17e00000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000008a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b00000000000000000000000000000000000000000000000000000000002cf69b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ce2e09b76865a54f4b6966c9cf854de41af2cc6ce400000000000000000000000000041eb00000000000000000000000000000ea6000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48a9059cbb00006aa7a85700006aa7a5c30000000000000000000000000000000000000000000000000000000001312d00b2fad86e7e7d7921a9614946d1758db051fdc5d2a1d270129efb3040ba5b43e124889d8f382d9c34c3e03ed350129cbab39aef628e0dbbdcc1464db22f40531f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006aa7a8586337f6951de44898766c109b48ceea72c4fc267dfc95e9307ac3fc65898d63db248c834476e9e5927edee373447d3a9f46dc30b7c12a15cdd3f0cba2eab69f73'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 25974282
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001083881061dc139b939239bb12b97ac9affdbe62f8864dc5e0f59c699fe59ab0cdba0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000979a913a00000000000000000000000000000000000000000000000000000000002721f1989853777ac0d7d1bbaf4d309ee0a57edd4c2b5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000989853777ac0d7d1bbaf4d309ee0a57edd4c2b5c00000000000000000000000000000000000000000000000000000000000050e600000000000000000000000000000000000000000000000000000000002721f1000000000000000000000000000000000000000000000000'
  says: 'the real operation''s paymaster signature validates: validation data 0'
  for:
  - evidence-1
  - what
- id: userop-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - null
  - '0x0000000000000000000000002e09b76865a54f4b6966c9cf854de41af2cc6ce4'
  from: 25974283
  to: 25974283
  min: 1
  says: the EntryPoint ran a user operation with this paymaster
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x9af5a82a336e39738c495d4e7b2b7da98fc9bf2fa48a58ec3ec49685791140e8'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the sponsored operation's bundle succeeded
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x98364c0ed08586eebc06358694d151ecaf53e9a7'
  has: 631626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e09b768, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x2e09b768 is an unverified upgradeable ERC-20 gas paymaster that sponsors
    only operations signed by its stored verifyingSigner, checked by ecrecover with all gas and no ERC-1271 call;
    if that key''s account moves to real code, sponsored operations stop. The owner can replace the signer with
    setVerifyingSigner (slot 13), and owner, signer, treasury and upgrade admin are the same code-less key 0x8a8d..504b:
    PQ-17 migration notice, INFORMATIONAL. It holds about 2.3 USDC of the operator''s. Bytecode evidence only, so
    it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate-ok returns 0 and 1 with slot 13 (verifyingSigner) overridden; signer is owner and an EOA; set-owner/set-other show the owner can rotate it; no ERC-1271 in code"
  claims: "0f8e4cf8d13423fcf84a6b96c0951062676f2121e39658984acb680b37f7f301"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored signer key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "2b0f8bdbf4149e4e18dd212706719ccbb84f15b0c0601edefaa245a4125d7906"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "e218c05292662109001f342a1ec050571fcbfcc6863e90cdaf8e14289915e1c3"
related: []
---

## What happens

This paymaster pays EntryPoint gas for user operations that carry a signature from its stored signer key. If that key's account moves to real code, the paymaster rejects them; the check runs in the bundler's transaction, so no vouch can be set. The owner, the same key, can set a new signer.

## Evidence

- The [signer key](https://etherscan.io/address/0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4#readProxyContract) approved the paymaster data of this [sponsored operation](https://etherscan.io/tx/0x9af5a82a336e39738c495d4e7b2b7da98fc9bf2fa48a58ec3ec49685791140e8), which the paymaster validated.
- [setVerifyingSigner](https://etherscan.io/address/0x2e09b76865a54f4b6966c9cf854de41af2cc6ce4#writeProxyContract) succeeds from the [owner](https://etherscan.io/address/0x8a8d1a63ef12e9899f1dc4eeeb9b6d6272db504b) and reverts with Unauthorized for any other caller.

## Reviewer notes

### Mechanism

An EIP-1967 UUPS proxy for an unverified ERC-20 gas paymaster (EntryPoint v0.7). validatePaymasterUserOp reads a 153-byte paymaster data (token, target, selector, validUntil, validAfter, max cost, 65-byte signature) and recovers the signature with the ecrecover precompile, forwarding all gas. Re-running the real operation's validation from the EntryPoint at block 25,974,282 returns validation data 0; with storage slot 13 (verifyingSigner) overridden to another address it returns 1 (signature failed), and with slot 1 (owner) overridden it still returns 0, so the recovered address is compared with verifyingSigner. setVerifyingSigner and withdrawTokens are owner-only (Unauthorized for others). Owner, verifyingSigner, treasury and the proxy's upgrade admin are one externally owned account with 227 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount: all ecrecover staticcalls forward gas(); the scan found no constant.
- Ruled out: a rechecked signature: the paymaster checks the signature only during validation of a fresh operation, so nobody holds one that is checked later.
- Ruled out: a broken owner path: the owner replaces the signer by a direct call, which still works after its account takes real code.
- Ruled out: the other copy of this code is not this card's subject.
- Covered: the owner 0x8a8d…504b replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
