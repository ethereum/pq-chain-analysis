---
id: contract-2e69797d-signer-key
format: 2
title: "One forged signer key signs away this contract's tokens"
status: candidate
severity: LOW
justification: "One forged key signs the contract's USDC away; its admin can revoke both signers' role."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
value:
  usd: 960329
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Revoke the signer role from both ECDSA keys, and put post-quantum signature checks in a new contract."
evidence_level: executed
checks:
- id: isvalidsel
  selector: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - what
  - evidence-1
- id: rolecheck
  bytecode: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708361184f565b61102d57506001600160e01b03199150610de59050565b50630b135d3f60e11b
  says: isValidSignature checks the recovered key against SIGNER_ROLE, returning 0xffffffff if it lacks it and 0x1626ba7e if it holds it
  for:
  - what
  - evidence-1
- id: signer-is
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x71eE594280e058006A33e9B25B31Ce3ABF91A7D0'
  says: the role member is 0x71ee594280e058006a33e9b25b31ce3abf91a7d0
  for:
  - what
- id: signer-code
  code: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: admin
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: defaultAdmin()(address)
  is: '0xc493F943a1fd910D01dcaBea86e61415ce43E787'
  says: 0xc493f943a1fd910d01dcabea86e61415ce43e787 is the default admin
  for:
  - evidence-3
  - justification
- id: signers-two
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: 2
  says: "two keys hold the signer role"
  for: [what]
- id: signer-two
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 1]
  is: "0xeddbdcd74f3e4a8c7435b380ef4866631051cd19"
  says: "the second signer"
  for: [what]
- id: signer-two-code
  code: "0xeddbdcd74f3e4a8c7435b380ef4866631051cd19"
  is: empty
  says: "the second signer is a plain key"
  for: [what]
- id: revoke-two
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  data: "0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000eddbdcd74f3e4a8c7435b380ef4866631051cd19"
  from: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
  is: "0x"
  says: "the admin can revoke the second signer too"
  for: [evidence-3, justification, action]
- id: revoke
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  data: "0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000071ee594280e058006a33e9b25b31ce3abf91a7d0"
  from: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
  is: "0x"
  says: "the admin can revoke the signer"
  for: [evidence-3, justification, action]
- id: revoke-other
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  data: "0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000071ee594280e058006a33e9b25b31ce3abf91a7d0"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x2e69797d37e888d62974a1ffa20816a5f55f898d"]
  is: 175025055787
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000002e69797d37e888d62974a1ffa20816a5f55f898d00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000028c04e682b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000414e6631cf672229b40d1ad52021f0328b7a0cf9252b7d8cbb046aa6d3ca033c7946d27ae447f9016bb11039302af1dddcff0d016b12958fd10794641825aaae1f1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x2e69797d37e888d62974a1ffa20816a5f55f898d":
      stateDiff:
        "0xab161f8c3bde1a065d5d956fd2f684241dd933801670868d80e3e69e894e365e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000000000028c04e682b"
  says: "with a test key holding the signer role, one signature moves the contract's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000002e69797d37e888d62974a1ffa20816a5f55f898d00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000028c04e682b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000414fac5352d1d6d960b44532f8f1039e5857b088b6e8b7fe323a37dc34d265c8585cbe32019faf0bc0ec3b4af587aa63af661fb3c4b83f43a227d7dfadf742f6981c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x2e69797d37e888d62974a1ffa20816a5f55f898d":
      stateDiff:
        "0xab161f8c3bde1a065d5d956fd2f684241dd933801670868d80e3e69e894e365e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000002e69797d37e888d62974a1ffa20816a5f55f898d00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000028c04e682b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000414e6631cf672229b40d1ad52021f0328b7a0cf9252b7d8cbb046aa6d3ca033c7946d27ae447f9016bb11039302af1dddcff0d016b12958fd10794641825aaae1f1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
- id: not-a-proxy
  storage: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [notes]
- id: no-upgrade-to
  selector: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [notes]
- id: no-upgrade-call
  selector: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [notes]
- id: no-delegatecall
  bytecode: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  has: "5af4"
  absent: true
  says: "it never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [notes]
- id: admin-live
  nonce: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
  min: 219
  says: "the admin has sent 219 transactions, so it is live"
  for: [action, justification, notes]
- id: admin-plain
  code: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
  is: empty
  says: "the admin is a plain account, not a contract with rules of its own"
  for: [action, justification, notes]
- id: out
  call: "0xc493f943a1fd910d01dcabea86e61415ce43e787"
  data: "0x00000000"
  override:
    "0xc493f943a1fd910d01dcabea86e61415ce43e787":
      code: "0x62000044620000dd5f395f5f620000445f5f732e69797d37e888d62974a1ffa20816a5f55f898d5af162000035573d5f5f3e3d5ffd5b62000044620001215f395f5f620000445f5f732e69797d37e888d62974a1ffa20816a5f55f898d5af16200006b573d5f5f3e3d5ffd5b62000004620001655f395f5f620000045f5f732e69797d37e888d62974a1ffa20816a5f55f898d5af1620000a1573d5f5f3e3d5ffd5b62000024620001695f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000d8573d5f5f3e3d5ffd5b60205ff3d547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000071ee594280e058006a33e9b25b31ce3abf91a7d0d547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000eddbdcd74f3e4a8c7435b380ef4866631051cd19dd19171970a08231000000000000000000000000fe669162e8c58547ee0756e04b364ca7a8be1dd1"
  is: "0x00000000000000000000000000000000000000000000000000000028c04e682b"
  says: "after both signers are revoked, the admin still sends the contract's whole USDC to the account 0xfe669162"
  for: [evidence-3, justification, action, notes]
- id: out-before
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xfe669162e8c58547ee0756e04b364ca7a8be1dd1"]
  is: 0
  says: "what 0xfe669162 held before that run"
  for: [notes]
- id: out-other
  call: "0x2e69797d37e888d62974a1ffa20816a5f55f898d"
  data: "0xdd191719"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "another account cannot send the money out"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-2e69797d-rotate-signer-before-migrating]
---

## What happens

This contract tells other contracts whether a message is signed for it. It says yes when ECDSA recovers one of its two registered signers. A quantum attacker who recovers either key signs transfers of the contract's tokens to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d#code) recovers the signer with ECDSA and accepts a holder of the signer role.
- In a simulation, one signature of a test signer moves all 175,025 USDC of [the contract](https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d) to the attacker through USDC's transfer by signature; another key is refused.
- The [admin](https://etherscan.io/address/0xc493f943a1fd910d01dcabea86e61415ce43e787) can revoke the signer role; anyone else is refused.

## Reviewer notes

### Mechanism

USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes. Any account can submit it. Markets that ask the same question, where the contract has approved them, would sell its other tokens the same way.

The admin is one account. Revoking the role from both keys stops the signatures at once, and the money stays reachable: in a run, the admin revokes both and then sends all the USDC out through 0xdd191719, to the fixed account 0xfe669162. One known operator changes a setting: LOW. The admin is a plain ECDSA account too, so it has to act, or move to post-quantum keys, before a quantum attacker recovers its key.

### Checks

- eth_getCode at block 26,732,540: 19,994 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0xc493f943a1fd910d01dcabea86e61415ce43e787
- Sourcify and Etherscan for 0x2e69797d37e888d62974a1ffa20816a5f55f898d: not verified
- value at block 26,732,540: 0.00 ETH + 16 priced tokens = $960,329
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Whose money is it? The code and the holdings look like a trading firm's, but nothing on chain shows it. The rating does not depend on it.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: checks for no upgrade and one for the party that makes the fix.
- 2026-12-30: the census's point on #6511 answered with a run: after both signers are revoked the money still leaves by the admin's own call; LOW holds (#6536).
