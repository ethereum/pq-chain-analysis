---
id: contract-b6a64ea5-rotate-signer-before-migrating
format: 2
title: Bridge verifier keys must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a verifier key moves to real code; a role holder named by the issuer contract can
  replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6a64ea53b835015ef2c64ce58857ee25be93827#code
  proxy_of: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbf596606c601156d6bc2b20d142bb0bf3744a7db'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a verifier key with removeVerifiers and addVerifiers before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  has: 039060015afa156106d0
  says: the verify path calls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed message is hashed with the Ethereum Signed Message prefix before recovery
  for:
  - notes
- id: quorum-call
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  data: '0x8394786f424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b543602ebd522ddd9cd644fbc01f5330ccd8c859263ca06af60ea3b29d49334d38b430487d64d428f022f313c4fc67161b51d1d88411754033b8c87ec05c2e0c1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Quorum not reach
  says: verify refuses fewer signatures than the minimum quorum
  for:
  - what
- id: quorum
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  fn: minQuorum()(uint256)
  is: 9
  says: at least 9 signatures are required
  for:
  - what
- id: set
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  fn: getVerifiers()(address[])
  is:
  - '0xfed486081560df002f640d8f061a9cd15e91805b'
  - '0xdcd9d49eca97d4eeb37f09a25ffea505f586c525'
  - '0x6cc0e44246dd6132ca01f0a136ddf328373d2821'
  - '0x9f9b4b4687eb6d58923f3ab57922a12f07ade447'
  - '0x6dbd323fd0fc542261de426055b0393d2ab187a8'
  - '0x8ff9798131bf3e5c5c4c0675cf77444a3873c5ec'
  - '0x5eacb33c392e391e6c9f0f19baf11d4cb02d9ba8'
  - '0x879a9651345f0a28f5752e0c287cfd54da12e9c3'
  - '0xce4277b14cc4ab9341637d6b33a0f4a51e7ce1a5'
  - '0x381f23f9317cf1441251e51fac83ba7d9d107615'
  - '0x3b1260ba8b41170b146ac801e427c2144c9fbe1b'
  - '0x9a1e83dfad71d5531f39ee2a2a71a276a8360aa3'
  - '0x64b59fb6f83ac980408eb697c4e0c31e4fa35c4f'
  - '0x7db5b9ad2124e0bfe691b6a198a7c92d31a6cb7b'
  - '0x547363d66a0319ae9d5813e48a12cf5e34be325f'
  says: the stored verifier set holds 15 keys
  for:
  - what
- id: key-1
  code: '0xfed486081560df002f640d8f061a9cd15e91805b'
  is: empty
  says: the first verifier key has no code at the block
  for:
  - notes
- id: key-15
  code: '0x547363d66a0319ae9d5813e48a12cf5e34be325f'
  is: empty
  says: the last verifier key has no code at the block
  for:
  - notes
- id: no1271
  selector: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a verifier with code
  for:
  - what
- id: add
  selector: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  fn: addVerifiers(address[],uint256[])
  says: the code has addVerifiers
  for:
  - action
- id: remove
  selector: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  fn: removeVerifiers(address[])
  says: the code has removeVerifiers
  for:
  - action
- id: roles
  bytecode: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  has: 6302972b0f60e41b815233600482015264010000000060248201
  says: changing the verifier set asks the issuer contract isAuthorized(caller, 1<<32) (and 1<<33 for removal)
  for:
  - action
  - justification
- id: unauth
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  data: '0x86ae47f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6f48603da175056d1384339a68b0c78a7489db89'
  reverts_with: 'Verifiers: unauthorized'
  says: removeVerifiers refuses a caller without a role from the issuer contract, here the owner account
  for:
  - notes
- id: issuer
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  fn: SECURITY_TOKEN_ISSUER()(address)
  is: '0xd784d2d872466af564422253d7b8a6ba4cb10792'
  says: the issuer contract that grants roles
  for:
  - notes
- id: issuer-owner
  call: '0xd784d2d872466af564422253d7b8a6ba4cb10792'
  fn: owner()(address)
  is: '0x6f48603da175056d1384339a68b0c78a7489db89'
  says: the issuer contract's owner
  for:
  - notes
- id: issue
  call: '0xd784d2d872466af564422253d7b8a6ba4cb10792'
  data: '0x95d7955f0000000000000000000000006f48603da175056d1384339a68b0c78a7489db89000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000006afe6f170000000000000000000000000000000000000000000000000000000300000000'
  from: '0x6f48603da175056d1384339a68b0c78a7489db89'
  is: 0000000000000000000000000000000000000003000000006afe6f176afe6107
  says: the issuer's owner can issue itself the verifier-management roles (bits 32 and 33), valid from one day later
  for:
  - action
  - justification
- id: issue-other
  call: '0xd784d2d872466af564422253d7b8a6ba4cb10792'
  data: '0x95d7955f0000000000000000000000006f48603da175056d1384339a68b0c78a7489db89000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000006afe6f170000000000000000000000000000000000000000000000000000000300000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: 'another caller cannot issue roles: Unauthorized() (0x82b42900)'
  for:
  - notes
- id: bridge-uses
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  fn: VERIFIER()(address)
  is: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  says: the bridge names this contract as its verifier
  for:
  - evidence-2
  - what
- id: bridge-calls
  bytecode: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  has: 638394786f60e01b
  says: the bridge's code calls verify(bytes32,bytes32,bytes[]) on its verifier
  for:
  - evidence-2
  - what
- id: len-check
  bytecode: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  has: 6042825103611b9b57
  says: the 'Invalid signature' revert follows a test that the signature is not exactly 66 (0x42) bytes long
  for:
  - evidence-1
  - what
- id: random9
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  data: '0x8394786f4242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000004a000000000000000000000000000000000000000000000000000000000000005200000000000000000000000000000000000000000000000000000000000000042015108e57d2554b97a715438e4124552356ef63637ffd73abe03fa12e4c2bb992266abc347d21332b3df792c00840a64c1c0ba680a69f0021ed6855e76d0b5cd9c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004202a93d50434354ad072b36eb3e85f4539ff944b5dec48debb5457a2d4ab4b64c2a0517d3813ee385baa415322de3582b0e11c3039bc1e15026ad7fc33f9233ce001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004203b24556c7e9900373a8ffa46b49680ea077bba77bd2d26e8380e0d39b4ad18268143efc3659d20c2f6a454542999e4e10b9267abac36bc9fdf485580d5078dac11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042040faf25ac6dafe65f297dbe3f2f585192235e1179c06a667c4823e4ffddb0394f600fa8c00e24626dd172ccd29fc106133fb71a6464bd7bd8a810229fdc4058831b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042058848bc15c878996c9f066c713e93aaf5d24c3fdf9fd7f9b757c79adcb20cae630d7d6de78c178a38be8593810d9550ecde9bd09d2f4504f5cad333c8d6b503db1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042068901827478a649000a5f2d34349393e44b223b30512b2632a7ea0f270cd1ad4579eeb42599eb0b821772dbd300e3ccccff4748943a47873124917fc1d472d2591b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004207fa7f2b0d467369e81c35925ebccfb0297c414847dfcbf43ebd977ef0c5ba3a9b15b181b3e8dcf6ebaa409c8aebd961fc092523369a895e291c13d2d20ed1a3331b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042080a72d46d64d3da18bb32b5959951efec4f4bb8e1314888a28391834d21b0780f5bc7f2b564c4e960ce2cd0f775143b0991007f7b24d953f55505632ec4dacb001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000420915df1f9c1bfc9bb6a6d6e56ed0ae1400c6e295b99ee6e634ced5c9e16b00f9421d5535b7a64fdaf21745339c7b7c1959c33dac5604803e6a0bc69472d72f25361b000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nine well-formed 66-byte signatures from nine random keys outside the set make verify return false, not
    revert
  for:
  - evidence-1
  - what
- id: committee
  call: '0xb6a64ea53b835015ef2c64ce58857ee25be93827'
  data: '0x6c6a6e9042424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242'
  is: '0x000000000000000000000000000000000000000000000000000000000000fd7e'
  says: generateCommittee picks a per-message bitmap of 13 of the 15 verifier indexes
  for:
  - notes
- id: zero-skip
  bytecode: '0x1449e8663a09c58d7865c502ac498f16e1c14bd8'
  has: 8051936001600160a01b03851615611b6d57
  says: a zero recovered address skips the member lookup
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6a64ea5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: ''Invalid signature'' is the 66-byte length check, not a membership failure; a non-member''s
    well-formed signature makes verify return false; what-1: rests on that wrong check and ignores that each message
    draws a committee of 13 of the 15 keys (generateCommittee); the card should describe the 66-byte indexed signatures
    and the per-message committee, or rule it out; cold read: the card does not say whose money depends on the verifier
    (the bridge''s users) (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The bridge verifier proxy
    needs at least 9 ECDSA signatures from its 15 stored keys, with no ERC-1271 path; keys change through addVerifiers
    and removeVerifiers, gated by a role the issuer''s owner (live) can grant. Corrections by the reader: the refuter
    showed the ''Invalid signature'' revert is a 66-byte length test, so What happens and the first Evidence bullet
    say outside signatures make verify return false (random9, len-check); the card check then found the notes still
    said outside recoveries revert and that 0x6f48603d owns the verifier and its proxy admin, which no check backs,
    so both sentences were corrected or removed (row reopened for it). Open: whether verify enforces the per-message
    committee, and who holds the rotation role.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover against the 15 stored keys with quorum 9 (ecdsa, set, quorum, random9), bridge VERIFIER link, and role-gated add/removeVerifiers the issuer owner can grant all pass on the node"
  claims: "108b74f6c92e602364b4788a5026d3a6ea71b94ec6bff864d7731bf69cec8298"
related: []
---

## What happens

This contract checks a token bridge's messages: each 66-byte signature must recover with ECDSA to one of its 15 stored keys, and at least 9 must, else verify returns false. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x1449e8663a09c58d7865c502ac498f16e1c14bd8#code) recovers each 66-byte signature with ecrecover; nine from keys outside the set make verify return false.
- The [bridge](https://etherscan.io/address/0x8094816e435b8ca77f2dfe240820c6c6ac784900#readProxyContract) names this contract as its VERIFIER and calls its verify function.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy. verify(hash, seed, sigs) in the implementation requires at least minQuorum (9) signatures (else 'Quorum not reach'), derives a committee from the stored verifier list, applies the Ethereum Signed Message prefix to the hash, and recovers every signature through the ecrecover precompile with all remaining gas. A zero recovery skips the member lookup and an outside address is not counted; a used slot is tracked in a bitmask; verify returns whether the count reaches the quorum. The bridge 0x8094816e stores this address as VERIFIER and calls verify. The set is changed by addVerifiers and updateVerifiers (caller must hold bit 32 in the issuer contract's isAuthorized) and removeVerifiers (bit 33), which keeps a minimum committee size. The issuer contract's owner, the account 0x6f48603d, can issue such a role (simulated issueToken succeeds from it with a start one day ahead, and reverts Unauthorized for another caller). The 15 verifier keys have no code at the block. The 'Invalid signature' revert is a 66-byte length test; nine well-formed signatures from keys outside the set make verify return false. generateCommittee picks 13 of 15 keys per message; whether verify enforces it is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the implementation has no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: an unused implementation: the bridge 0x8094816e names this proxy as its VERIFIER at the block.
- Ruled out: the owner account rotating keys directly: removeVerifiers from it reverts 'Verifiers: unauthorized'; it needs a role from the issuer contract first.

### Questions

- Which accounts hold the verifier-management roles (bits 32 and 33) in the issuer contract 0xd784d2d8 at the block? Only its issueToken logs show it.
- Does verify require the signers to be in the per-message committee that generateCommittee picks (13 of 15), or only in the stored set? Not confirmed from the unverified bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
