---
id: daylightscoutsharvesters-567a4c74-rotate-signer-before-migrating
format: 2
title: Allowlist signing key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A key that takes real code stops matching; the owner can replace it with setAllowlistSigningAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  name: DaylightScoutsHarvesters
  code: verified
  code_url: https://etherscan.io/address/0x567a4c74f7b28d005f78016ad8e1674c6226f471#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist key with setAllowlistSigningAddress, called by the owner, before the key's account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/Harvester/DaylightScoutsHarvesters.sol
  line: 14
  has: contract DaylightScoutsHarvesters is
  says: the contract declaration names DaylightScoutsHarvesters
  for:
  - name
- id: mint-head
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/Harvester/DaylightScoutsHarvesters.sol
  line: 61
  has: function allowlistMint(
  says: allowlistMint is declared here
  for:
  - what
- id: mint-body
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/Harvester/DaylightScoutsHarvesters.sol
  lines:
  - 61
  - 68
  has: public requiresAllowlist(signature) {
  says: 'the whole of allowlistMint: the signature modifier, a one-token-per-holder require and a safe mint'
  for:
  - notes
- id: admin-mint
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/Harvester/DaylightScoutsHarvesters.sol
  line: 70
  has: function adminMint(address to) public onlyOwner {
  says: adminMint is declared with the onlyOwner modifier
  for:
  - notes
- id: mod-body
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/SignedAllowlists.sol
  lines:
  - 53
  - 73
  has: require(AllowlistSigningKey != address(0), "Allowlist not enabled");
  says: 'the whole signature modifier: a non-zero key requirement, ECDSA recovery and comparison'
  for:
  - evidence-1
  - what
- id: recover
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/SignedAllowlists.sol
  line: 69
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/SignedAllowlists.sol
  line: 71
  has: require(recoveredAddress == AllowlistSigningKey, "Invalid Signature");
  says: the recovered address is compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: set-head
  source: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  file: contracts/SignedAllowlists.sol
  lines:
  - 47
  - 51
  has: ) public onlyOwner {
  says: setAllowlistSigningAddress is declared with the onlyOwner modifier and assigns the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: owner
  call: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  fn: owner()(address)
  is: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: set-guard
  call: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  fn: setAllowlistSigningAddress(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner is refused by the setter
  for:
  - action
  - evidence-2
  - justification
- id: set-ok
  call: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  from: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  reverts: false
  says: the same call from the owner does not revert
  data: '0xbe00df4a0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - justification
- id: signer-slot
  storage: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x0000000000000000000000006dfeb9045b8fdac2e768ee2cf5419465988c0772'
  says: storage slot 7 reads this address
  for:
  - what
- id: signer-eoa
  code: '0x6dfeb9045b8fdac2e768ee2cf5419465988c0772'
  is: empty
  says: the account in slot 7 holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x6dfeb9045b8fdac2e768ee2cf5419465988c0772'
  is: 0
  says: the account in slot 7 has sent no transaction
  for:
  - what
- id: mint-ok
  call: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  data: '0x95fc164f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411d482b2da47b504de9bb43452b46c87fd868990d788a01ee037d3f192ce7f1fa563b580b6112733803a418f261141f61aab18b81ed0e018a8894c8f7d986cd0b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x567a4c74f7b28d005f78016ad8e1674c6226f471':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000052606a830eb4e4ba7a161daf5c9db034290dd390'
  reverts: false
  says: with slot 7 set to the address of a throwaway key, allowlistMint does not revert for that key's signature
    over the caller
  for:
  - what
- id: mint-bad
  call: '0x567a4c74f7b28d005f78016ad8e1674c6226f471'
  data: '0x95fc164f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411d482b2da47b504de9bb43452b46c87fd868990d788a01ee037d3f192ce7f1fa563b580b6112733803a418f261141f61aab18b81ed0e018a8894c8f7d986cd0b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid Signature
  says: 'the same call without the override reverts: the throwaway key''s signature does not match the stored key'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x567a4c74, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A key that takes real code stops matching; the owner can replace it with
    setAllowlistSigningAddress.; the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: modifier body (non-zero key, ECDSA recover, equality with stored key), slot 7 key identified by the mint-ok/mint-bad differential, key account empty with nonce 0, onlyOwner setter with non-owner refused and owner call not reverting, owner without code, no ERC-1271 selector. Path is live: key non-zero and mint-ok passes with a valid key; mint body shows no other guard besides one-per-holder."
  claims: "9054a6c2eb03b7d027a77b11098baf57c1e30e82ade576d881f48e3bf31326c6"
related: []
---

## What happens

allowlistMint mints when the signature recovers to the stored key; that account has no code and has sent no transaction. If it takes real code, no signature recovers to it and allowlistMint reverts until setAllowlistSigningAddress replaces it.

## Evidence

- [The signature modifier](https://etherscan.io/address/0x567a4c74f7b28d005f78016ad8e1674c6226f471#code) compares the ECDSA-recovered address with the stored key.
- [The setter](https://etherscan.io/address/0x567a4c74f7b28d005f78016ad8e1674c6226f471#code) is onlyOwner; the owner account holds no code and a non-owner call is refused.

## Reviewer notes

### Mechanism

mint-head and mod-body: allowlistMint carries the signature modifier, whose body recovers an address with ECDSA (recover) and compares it with the stored key (compare). signer-slot with mint-ok and mint-bad: slot 7 is that key, since a throwaway key written there makes a signed call return and the same call without it reverts. set-head with set-guard and set-ok: the owner replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no-1271 reads the selector absent from the runtime code and mod-body shows the whole modifier.
- Ruled out: A pause: mod-body shows the whole modifier and mint-body the whole function; the key slot reads a non-zero address (signer-slot). The owner also has admin-mint (admin-mint), which mints without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
