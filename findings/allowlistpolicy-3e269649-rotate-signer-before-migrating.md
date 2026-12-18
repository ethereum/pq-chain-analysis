---
id: allowlistpolicy-3e269649-rotate-signer-before-migrating
format: 2
title: Allowlisted subdomain mints stop when a domain owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a domain owner's account takes real code; it is a notice for those owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  name: AllowlistPolicy
  code: verified
  code_url: https://etherscan.io/address/0x3e26964932f183204ffad6fba3b7d0e022c8c6a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: rec
  source: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  file: contracts/Policy/AllowlistPolicy.sol
  lines:
  - 36
  - 41
  has: _verify(_hash(_node, msg.sender), signature) ==
  says: registerSubdomain requires the recovered signer to equal the domain owner the controller returns
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  file: contracts/Policy/AllowlistPolicy.sol
  line: 39
  has: cnsController.getOwner(_node)
  says: the signer is compared with the controller's stored owner of the domain
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  file: contracts/Policy/AllowlistPolicy.sol
  line: 94
  has: return ECDSA.recover(digest, signature);
  says: the allowlist signature is recovered with ECDSA and no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  file: contracts/Policy/AllowlistPolicy.sol
  lines:
  - 42
  - 48
  has: cnsController.registerSubdomain(
  says: after the check the controller creates the subdomain for the caller
  for:
  - what
- id: regsrc
  source: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  file: contracts/Policy/Policy.sol
  line: 31
  has: cnsController.registerDomain(_name, _node, _tokenId, msg.sender);
  says: registerDomain records its caller with the domain
  for:
  - notes
- id: ctrl
  call: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  fn: cnsController()(address)
  args: []
  is: '0xf336568d463a30c679a7a98d25ea15aea31a8943'
  says: this contract's controller at the block
  for:
  - evidence-1
- id: regtx
  tx: '0xceb8f4ed526f38fbbe42fa9b7ca91e7d9e6b301c2409b36282c9b66321c795f1'
  to: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  ok: true
  says: cnsdomain.eth was registered with this contract through registerDomain
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf336568d463a30c679a7a98d25ea15aea31a8943'
  fn: getOwner(bytes32)(address)
  args:
  - '0x3a60087cefb51d350dc32537b11537a8544b1c6b2eb73241897014cfd38f2fcf'
  is: '0x88889ff977de383be15eff2b653afd3000201fcc'
  says: the controller's stored owner of cnsdomain.eth, the key that must sign
  for:
  - what
- id: eoa
  code: '0x88889ff977de383be15eff2b653afd3000201fcc'
  is: empty
  says: that owner is an account without code at the block
  for:
  - notes
- id: ensown
  storage: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  slot: '0x3b6f05794649f551c10979753f778ea78d1e0048bd012b00bce8d3d265d46b0d'
  is: '0x000000000000000000000000da021a2c1c2f99574d861ef8c6fa745851beb7f6'
  says: the ENS registry owner of cnsdomain.eth is another contract, not the controller
  for:
  - evidence-2
  - what
- id: dormant
  call: '0xf336568d463a30c679a7a98d25ea15aea31a8943'
  data: '0x8ece037d00000000000000000000000000000000000000000000000000000000000000803a60087cefb51d350dc32537b11537a8544b1c6b2eb73241897014cfd38f2fcfe2a106f7791f815a7ffddfdf14fce374c9b817452b1b8216abfe606f12e30fda000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000047465737400000000000000000000000000000000000000000000000000000000'
  from: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  reverts: true
  says: the controller's subdomain step for cnsdomain.eth, sent by this contract, reverts at the block
  for:
  - evidence-2
  - what
- id: restored
  call: '0xf336568d463a30c679a7a98d25ea15aea31a8943'
  data: '0x8ece037d00000000000000000000000000000000000000000000000000000000000000803a60087cefb51d350dc32537b11537a8544b1c6b2eb73241897014cfd38f2fcfe2a106f7791f815a7ffddfdf14fce374c9b817452b1b8216abfe606f12e30fda000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000047465737400000000000000000000000000000000000000000000000000000000'
  from: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  override:
    '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e':
      stateDiff:
        '0x3b6f05794649f551c10979753f778ea78d1e0048bd012b00bce8d3d265d46b0d': '0x000000000000000000000000f336568d463a30c679a7a98d25ea15aea31a8943'
  is: 0x
  says: with ENS ownership given back to the controller the same step succeeds, so the moved name is what stops
    it
  for:
  - evidence-2
  - what
- id: open
  call: '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  data: '0xc6679a640000000000000000000000000000000000000000000000000000000000000060ee6c4522aab0003e8d14cd40a6af439055fd2577951148c14b6cea9a53475835af2caa1c2ca1d027f1ac823b529d0a67cd144264b2789fa2ea4d63a67c7103cc000000000000000000000000000000000000000000000000000000000000000b766974616c696b2e657468000000000000000000000000000000000000000000'
  from: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  is: 0x
  says: the holder of another .eth name can register it with this contract at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e26964932f183204ffad6fba3b7d0e022c8c6a2'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3e2696491, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AllowlistPolicy: moved from signed-shortcut-lost to rotate-signer-before-migrating (PQ-17), INFORMATIONAL,
    a candidate with open questions: registerSubdomain needs an ECDSA-only signature from the domain owner the controller
    stores, with no other way to approve a mint. Its one known domain can no longer mint, but any .eth holder can
    register a new one, so the path is dormant. Refuter agreed; it noted cnsdomain.eth is held for good by ENS''s
    Graveyard, which the card understates. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerSubdomain requires ECDSA.recover == cnsController.getOwner(node) (AllowlistPolicy.sol:37-41, 94); cnsdomain.eth path dormant (reverts, succeeds with ENS owner restored), registerDomain open"
  claims: "1b2091676293bf40e11c0ca145424cd4f0a6937d9e98d4e590bc4127277e2cb9"
related: []
---

## What happens

A user mints a subdomain here by sending an allowlist signature from the domain's owner, recovered with ECDSA. If that owner's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. Its one known domain cannot mint now: its ENS name has moved.

## Evidence

- [registerSubdomain](https://etherscan.io/address/0x3e26964932f183204ffad6fba3b7d0e022c8c6a2#code) requires the ECDSA signer to be the domain owner stored by its controller.
- [cnsdomain.eth was registered here](https://etherscan.io/tx/0xceb8f4ed526f38fbbe42fa9b7ca91e7d9e6b301c2409b36282c9b66321c795f1); its ENS name now sits with another contract, so subdomain mints revert.

## Reviewer notes

### Mechanism

registerSubdomain (AllowlistPolicy lines 30-49) hashes an EIP-712 Allowlist(node, caller) message, recovers it with OpenZeppelin ECDSA (line 94) and requires the result to equal cnsController.getOwner(node), then has the controller create the subdomain for the caller. The owner stored is the account that called registerDomain (Policy line 31). The controller 0xf336...8943 is unverified; its behaviour here is read by calls. For cnsdomain.eth, registered by 0x8888...1fcc in tx 0xceb8...95f1, the stored owner is that account, which has no code. At the block the ENS registry owner of the name is 0xda02...b7f6, so the controller's subdomain step reverts; with the ENS owner slot set back to the controller the same call succeeds. A holder of any .eth name can still register it with this contract (simulated for vitalik.eth's registrant), so the path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a domain owner with code: the recovery is ECDSA only (line 94).
- Ruled out: a direct path for the same act: the four functions (registerDomain, unRegisterDomain, registerSubdomain, unRegisterSubdomain) offer no way to mint a subdomain for a user without the owner's signature.
- Ruled out: a proxy or copies: the dossier lists no copies and no proxies; copies_at_block and runs show nothing else running this code.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls the precompile with all gas, and nothing fails with nobody migrating.
- Ruled out: the team later registered cnsdomain.eth with a new controller 0x1417...cf32 and another policy 0xe069...d7f3; those are other contracts, not this card.

### Questions

- Which domains besides cnsdomain.eth are registered with this contract? Logs of the controller 0xf336568d463a30c679a7a98d25ea15aea31a8943, topic 0x660ac14babf2cbb220c137929af0df8e38e5c8f61e5721c36ff62272a1889af4, blocks 15844944 to 26438999, whose data names this address; and does the controller still own their ENS names?
- Can the unverified contract 0xda021a2c1c2f99574d861ef8c6fa745851beb7f6, which holds cnsdomain.eth, hand ENS ownership back to the controller and reopen the path?
- Does the controller accept registerDomain again after unRegisterDomain, so a domain's signer can be replaced by registering from another key? Until this is shown the card gives no action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
